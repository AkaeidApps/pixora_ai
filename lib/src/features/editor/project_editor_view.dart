import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/pixora_theme.dart';
import '../../core/widgets/network_photo.dart';
import '../projects/pixora_project.dart';
import '../projects/project_controller.dart';

class ProjectEditorView extends StatelessWidget {
  const ProjectEditorView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProjectController>();
    return Obx(() {
      final project = controller.activeProject.value;
      if (project == null) return const _EmptyEditor();
      return _EditorWorkspace(key: ValueKey(project.id), project: project);
    });
  }
}

class _EmptyEditor extends StatelessWidget {
  const _EmptyEditor();
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final wide = bounds.maxWidth > 760;
      return SingleChildScrollView(
        padding: EdgeInsets.all(wide ? 38 : 20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Create something new',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 7),
                const Text(
                  'Pick a photo from your device to start editing. Your work stays in your private local projects.',
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: wide ? 330 : 250,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const NetworkPhoto(
                          url: 'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1400&q=85',
                        ),
                        ColoredBox(color: Color(0xB81D183B)),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: .16),
                                borderRadius: BorderRadius.circular(19),
                              ),
                              child: const Icon(
                                Icons.add_photo_alternate_outlined,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                            const SizedBox(height: 15),
                            const Text(
                              'Your photo. Your canvas.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 7),
                            const Text(
                              'JPEG, PNG, and WebP · up to 20 MB',
                              style: TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 19),
                            ElevatedButton.icon(
                              onPressed: () =>
                                  Get.find<ProjectController>().importImage(),
                              icon: const Icon(Icons.upload_rounded),
                              label: const Text('Choose a photo'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: PixoraColors.purpleDark,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'Start with a format',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 9,
                  runSpacing: 9,
                  children: const [
                    _FormatPick(label: 'Original', ratio: null),
                    _FormatPick(label: 'Square · 1:1', ratio: 1),
                    _FormatPick(label: 'Portrait · 4:5', ratio: .8),
                    _FormatPick(label: 'Story · 9:16', ratio: 9 / 16),
                    _FormatPick(label: 'Landscape · 16:9', ratio: 16 / 9),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _FormatPick extends StatelessWidget {
  const _FormatPick({required this.label, required this.ratio});
  final String label;
  final double? ratio;
  @override
  Widget build(BuildContext context) => ActionChip(
    avatar: const Icon(
      Icons.crop_rounded,
      size: 16,
      color: PixoraColors.purple,
    ),
    label: Text(label),
    onPressed: () =>
        Get.find<ProjectController>().importImage(aspectRatio: ratio),
  );
}

class _EditorWorkspace extends StatefulWidget {
  const _EditorWorkspace({super.key, required this.project});
  final PixoraProject project;
  @override
  State<_EditorWorkspace> createState() => _EditorWorkspaceState();
}

class _EditorWorkspaceState extends State<_EditorWorkspace> {
  late double _brightness = widget.project.brightness;
  late double _contrast = widget.project.contrast;
  late double _saturation = widget.project.saturation;
  bool _showOriginal = false;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final wide = bounds.maxWidth > 900;
      final canvas = _canvas(context, wide);
      final controls = _controls(context);
      return Padding(
        padding: EdgeInsets.fromLTRB(wide ? 34 : 16, 18, wide ? 34 : 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _toolbar(context),
            const SizedBox(height: 14),
            Expanded(
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(flex: 7, child: canvas),
                        const SizedBox(width: 17),
                        SizedBox(
                          width: 310,
                          child: SingleChildScrollView(child: controls),
                        ),
                      ],
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: bounds.maxHeight * .43,
                            child: canvas,
                          ),
                          const SizedBox(height: 14),
                          controls,
                        ],
                      ),
                    ),
            ),
          ],
        ),
      );
    },
  );

  Widget _toolbar(BuildContext context) => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.project.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 3),
            Text(
              Get.find<ProjectController>().isPersistent
                  ? 'Saved on this device'
                  : 'Saved for this session',
              style: const TextStyle(color: PixoraColors.muted, fontSize: 11),
            ),
          ],
        ),
      ),
      IconButton.filledTonal(
        onPressed: () => Get.find<ProjectController>().importImage(),
        tooltip: 'New photo',
        icon: const Icon(Icons.add_photo_alternate_outlined),
      ),
      const SizedBox(width: 7),
      Obx(
        () => FilledButton.icon(
          onPressed: Get.find<ProjectController>().isProcessing.value
              ? null
              : () => Get.find<ProjectController>().exportCurrent(),
          icon: const Icon(Icons.download_rounded, size: 18),
          label: const Text('Export'),
        ),
      ),
    ],
  );

  Widget _canvas(BuildContext context, bool wide) => Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: const Color(0xFFEDECF2),
      borderRadius: BorderRadius.circular(22),
    ),
    child: Stack(
      children: [
        Center(
          child: InteractiveViewer(
            minScale: .7,
            maxScale: 4,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: wide ? 680 : 520,
                maxHeight: wide ? 610 : 430,
              ),
              child: Image.memory(
                _showOriginal
                    ? widget.project.originalBytes
                    : widget.project.previewBytes,
                fit: BoxFit.contain,
                gaplessPlayback: true,
              ),
            ),
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .95),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextButton.icon(
              onPressed: () => setState(() => _showOriginal = !_showOriginal),
              icon: Icon(
                _showOriginal
                    ? Icons.visibility_off_outlined
                    : Icons.compare_outlined,
                size: 17,
              ),
              label: Text(_showOriginal ? 'Edited' : 'Before / after'),
            ),
          ),
        ),
        Obx(
          () => Get.find<ProjectController>().isProcessing.value
              ? const Positioned.fill(
                  child: ColoredBox(
                    color: Color(0x33000000),
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    ),
  );

  Widget _controls(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _Panel(
        title: 'Adjustments',
        child: Column(
          children: [
            _AdjustmentSlider(
              label: 'Brightness',
              value: _brightness,
              min: -.5,
              max: .5,
              onChanged: (value) => setState(() => _brightness = value),
            ),
            _AdjustmentSlider(
              label: 'Contrast',
              value: _contrast,
              min: .5,
              max: 1.5,
              onChanged: (value) => setState(() => _contrast = value),
            ),
            _AdjustmentSlider(
              label: 'Saturation',
              value: _saturation,
              min: 0,
              max: 2,
              onChanged: (value) => setState(() => _saturation = value),
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    _brightness = 0;
                    _contrast = 1;
                    _saturation = 1;
                  });
                  Get.find<ProjectController>().reset();
                },
                icon: const Icon(Icons.restart_alt_rounded, size: 18),
                label: const Text('Reset adjustments'),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _Panel(
        title: 'Crop and transform',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 5,
              runSpacing: 4,
              children: [
                _RatioButton(
                  label: 'Original',
                  ratio: null,
                  selected: widget.project.aspectRatio == null,
                ),
                _RatioButton(
                  label: '1:1',
                  ratio: 1,
                  selected: widget.project.aspectRatio == 1,
                ),
                _RatioButton(
                  label: '4:5',
                  ratio: .8,
                  selected: widget.project.aspectRatio == .8,
                ),
                _RatioButton(
                  label: '9:16',
                  ratio: 9 / 16,
                  selected: widget.project.aspectRatio == 9 / 16,
                ),
                _RatioButton(
                  label: '16:9',
                  ratio: 16 / 9,
                  selected: widget.project.aspectRatio == 16 / 9,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Get.find<ProjectController>().rotate(),
                    icon: const Icon(Icons.rotate_right_rounded),
                    label: const Text('Rotate'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Get.find<ProjectController>().flip(),
                    icon: const Icon(Icons.flip_rounded),
                    label: const Text('Flip'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      const _Panel(
        title: 'Project saved automatically',
        child: Text(
          'Your original photo stays unchanged. Adjustments are stored as editable settings on this device.',
          style: TextStyle(
            color: PixoraColors.muted,
            fontSize: 12,
            height: 1.45,
          ),
        ),
      ),
    ],
  );
}

class _RatioButton extends StatelessWidget {
  const _RatioButton({
    required this.label,
    required this.ratio,
    required this.selected,
  });
  final String label;
  final double? ratio;
  final bool selected;
  @override
  Widget build(BuildContext context) => ChoiceChip(
    label: Text(label),
    selected: selected,
    onSelected: (_) => Get.find<ProjectController>().setAspectRatio(ratio),
    visualDensity: VisualDensity.compact,
  );
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: PixoraColors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: PixoraColors.ink,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 13),
        child,
      ],
    ),
  );
}

class _AdjustmentSlider extends StatelessWidget {
  const _AdjustmentSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });
  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: PixoraColors.muted),
            ),
          ),
          Text(
            value.toStringAsFixed(2),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: PixoraColors.ink,
            ),
          ),
        ],
      ),
      Slider(
        value: value.clamp(min, max),
        min: min,
        max: max,
        onChanged: onChanged,
        onChangeEnd: (_) {
          final controller = Get.find<ProjectController>();
          controller.adjust(
            brightness: label == 'Brightness'
                ? value
                : controller.activeProject.value?.brightness,
            contrast: label == 'Contrast'
                ? value
                : controller.activeProject.value?.contrast,
            saturation: label == 'Saturation'
                ? value
                : controller.activeProject.value?.saturation,
          );
        },
      ),
    ],
  );
}
