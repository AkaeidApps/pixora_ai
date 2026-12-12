import 'package:hive_flutter/hive_flutter.dart';

import 'pixora_project.dart';

class ProjectStore {
  ProjectStore._(this._box);

  static const boxName = 'pixora_projects';
  final Box? _box;
  final Map<String, PixoraProject> _memory = {};
  bool get isPersistent => _box != null;

  factory ProjectStore.inMemory() => ProjectStore._(null);

  static Future<ProjectStore> open() async {
    await Hive.initFlutter();
    return ProjectStore._(await Hive.openBox(boxName));
  }

  List<PixoraProject> all() {
    final items = _box == null
        ? _memory.values.toList()
        : _box.values.whereType<Map>().map(PixoraProject.fromMap).toList();
    items.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return items;
  }

  Future<void> save(PixoraProject project) async {
    if (_box == null) {
      _memory[project.id] = project;
    } else {
      await _box.put(project.id, project.toMap());
    }
  }

  Future<void> delete(String id) async {
    if (_box == null) {
      _memory.remove(id);
    } else {
      await _box.delete(id);
    }
  }
}
