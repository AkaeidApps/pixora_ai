import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../navigation/app_controller.dart';
import 'image_edit_service.dart';
import 'pixora_project.dart';
import 'project_store.dart';

class ProjectController extends GetxController {
  ProjectController(this._store);

  final ProjectStore _store;
  final projects = <PixoraProject>[].obs;
  final activeProject = Rxn<PixoraProject>();
  final isProcessing = false.obs;
  int _renderRevision = 0;
  bool get isPersistent => _store.isPersistent;

  void load() => projects.assignAll(_store.all());

  Future<void> importImage({double? aspectRatio}) async {
    try {
      final picked = await FilePicker.pickFiles(
        type: FileType.image,
        dialogTitle: 'Choose a photo to edit',
      );
      if (picked.isEmpty) return;
      final file = picked.first;
      final fileLength = await file.length();
      if (fileLength != null && fileLength > 20 * 1024 * 1024) {
        _message('Image is too large', 'Choose an image smaller than 20 MB.');
        return;
      }
      final bytes = await file.readAsBytes();
      if (bytes.length > 20 * 1024 * 1024) {
        _message('Image is too large', 'Choose an image smaller than 20 MB.');
        return;
      }
      if (!await isSupportedImage(bytes)) {
        _message(
          'Unsupported image',
          'Choose a valid JPEG, PNG, or WebP image under 20 megapixels.',
        );
        return;
      }
      final project = PixoraProject(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: _withoutExtension(file.name),
        sourceName: file.name,
        originalBytes: bytes,
        previewBytes: bytes,
        updatedAt: DateTime.now(),
        aspectRatio: aspectRatio,
      );
      await _store.save(project);
      projects.insert(0, project);
      activeProject.value = project;
      Get.find<AppController>().selectTab(1);
    } catch (error) {
      _message('Could not open photo', 'Check the file and try again.');
      debugPrint('Image import failed: $error');
    }
  }

  Future<void> adjust({
    double? brightness,
    double? contrast,
    double? saturation,
  }) async {
    final project = activeProject.value;
    if (project == null) return;
    await _process(
      project.copyWith(
        brightness: brightness,
        contrast: contrast,
        saturation: saturation,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<void> rotate() async {
    final project = activeProject.value;
    if (project == null) return;
    await _process(
      project.copyWith(
        rotation: (project.rotation + 90) % 360,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<void> flip() async {
    final project = activeProject.value;
    if (project == null) return;
    await _process(
      project.copyWith(flipped: !project.flipped, updatedAt: DateTime.now()),
    );
  }

  Future<void> reset() async {
    final project = activeProject.value;
    if (project == null) return;
    await _process(
      project.copyWith(
        brightness: 0,
        contrast: 1,
        saturation: 1,
        rotation: 0,
        flipped: false,
        clearAspectRatio: true,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<void> setAspectRatio(double? aspectRatio) async {
    final project = activeProject.value;
    if (project == null) return;
    await _process(
      project.copyWith(
        aspectRatio: aspectRatio,
        clearAspectRatio: aspectRatio == null,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<void> open(PixoraProject project) async {
    activeProject.value = project;
    Get.find<AppController>().selectTab(1);
  }

  Future<void> rename(PixoraProject project, String name) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty) return;
    await _persist(
      project.copyWith(name: cleanName, updatedAt: DateTime.now()),
    );
  }

  Future<void> duplicate(PixoraProject project) async {
    final copy = PixoraProject(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: '${project.name} copy',
      sourceName: project.sourceName,
      originalBytes: project.originalBytes,
      previewBytes: project.previewBytes,
      updatedAt: DateTime.now(),
      brightness: project.brightness,
      contrast: project.contrast,
      saturation: project.saturation,
      rotation: project.rotation,
      flipped: project.flipped,
      favorite: project.favorite,
      aspectRatio: project.aspectRatio,
    );
    await _store.save(copy);
    projects.insert(0, copy);
  }

  Future<void> toggleFavorite(PixoraProject project) async =>
      _persist(project.copyWith(favorite: !project.favorite));

  Future<void> delete(PixoraProject project) async {
    await _store.delete(project.id);
    projects.removeWhere((item) => item.id == project.id);
    if (activeProject.value?.id == project.id) activeProject.value = null;
  }

  Future<bool> exportCurrent() async {
    final project = activeProject.value;
    if (project == null) return false;
    try {
      final uri = await FilePicker.saveFile(
        fileName: '${project.name}.png',
        bytes: project.previewBytes,
        mimeType: 'image/png',
        dialogTitle: 'Export your photo',
      );
      if (uri == null) return false;
      _message(
        kIsWeb ? 'Download started' : 'Export complete',
        kIsWeb
            ? 'Your browser started the PNG download. Check your downloads folder.'
            : 'Your PNG was saved successfully.',
      );
      return true;
    } catch (error) {
      debugPrint('Image export failed: $error');
      _message('Export failed', 'Could not save the PNG. Please try again.');
      return false;
    }
  }

  Future<void> _process(PixoraProject draft) async {
    final revision = ++_renderRevision;
    isProcessing.value = true;
    try {
      await _persist(draft);
      if (revision != _renderRevision) return;
      final rendered = await renderImage(
        ImageEditRequest(
          bytes: draft.originalBytes,
          brightness: draft.brightness,
          contrast: draft.contrast,
          saturation: draft.saturation,
          rotation: draft.rotation,
          flipped: draft.flipped,
          aspectRatio: draft.aspectRatio,
        ),
      );
      if (revision != _renderRevision) return;
      await _persist(draft.copyWith(previewBytes: rendered));
    } catch (error) {
      debugPrint('Image edit failed: $error');
      _message(
        'Could not apply edit',
        'This image format could not be processed.',
      );
    } finally {
      if (revision == _renderRevision) isProcessing.value = false;
    }
  }

  Future<void> _persist(PixoraProject project) async {
    await _store.save(project);
    final index = projects.indexWhere((item) => item.id == project.id);
    if (index < 0) {
      projects.insert(0, project);
    } else {
      projects[index] = project;
    }
    projects.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    if (activeProject.value?.id == project.id) activeProject.value = project;
  }

  String _withoutExtension(String name) {
    final dot = name.lastIndexOf('.');
    return dot > 0 ? name.substring(0, dot) : name;
  }

  void _message(String title, String message) => Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.BOTTOM,
    margin: const EdgeInsets.all(16),
    backgroundColor: const Color(0xFF191927),
    colorText: const Color(0xFFFFFFFF),
  );
}
