import 'dart:typed_data';

class PixoraProject {
  const PixoraProject({
    required this.id,
    required this.name,
    required this.sourceName,
    required this.originalBytes,
    required this.previewBytes,
    required this.updatedAt,
    this.brightness = 0,
    this.contrast = 1,
    this.saturation = 1,
    this.rotation = 0,
    this.flipped = false,
    this.favorite = false,
    this.aspectRatio,
  });

  final String id;
  final String name;
  final String sourceName;
  final Uint8List originalBytes;
  final Uint8List previewBytes;
  final DateTime updatedAt;
  final double brightness;
  final double contrast;
  final double saturation;
  final int rotation;
  final bool flipped;
  final bool favorite;
  final double? aspectRatio;

  PixoraProject copyWith({
    String? name,
    Uint8List? previewBytes,
    DateTime? updatedAt,
    double? brightness,
    double? contrast,
    double? saturation,
    int? rotation,
    bool? flipped,
    bool? favorite,
    double? aspectRatio,
    bool clearAspectRatio = false,
  }) => PixoraProject(
    id: id,
    name: name ?? this.name,
    sourceName: sourceName,
    originalBytes: originalBytes,
    previewBytes: previewBytes ?? this.previewBytes,
    updatedAt: updatedAt ?? this.updatedAt,
    brightness: brightness ?? this.brightness,
    contrast: contrast ?? this.contrast,
    saturation: saturation ?? this.saturation,
    rotation: rotation ?? this.rotation,
    flipped: flipped ?? this.flipped,
    favorite: favorite ?? this.favorite,
    aspectRatio: clearAspectRatio ? null : aspectRatio ?? this.aspectRatio,
  );

  Map<String, Object?> toMap() => {
    'id': id,
    'name': name,
    'sourceName': sourceName,
    'originalBytes': originalBytes,
    'previewBytes': previewBytes,
    'updatedAt': updatedAt.millisecondsSinceEpoch,
    'brightness': brightness,
    'contrast': contrast,
    'saturation': saturation,
    'rotation': rotation,
    'flipped': flipped,
    'favorite': favorite,
    'aspectRatio': aspectRatio,
  };

  factory PixoraProject.fromMap(Map map) => PixoraProject(
    id: map['id'] as String,
    name: map['name'] as String,
    sourceName: map['sourceName'] as String,
    originalBytes: Uint8List.fromList(
      (map['originalBytes'] as List).cast<int>(),
    ),
    previewBytes: Uint8List.fromList((map['previewBytes'] as List).cast<int>()),
    updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    brightness: (map['brightness'] as num?)?.toDouble() ?? 0,
    contrast: (map['contrast'] as num?)?.toDouble() ?? 1,
    saturation: (map['saturation'] as num?)?.toDouble() ?? 1,
    rotation: map['rotation'] as int? ?? 0,
    flipped: map['flipped'] as bool? ?? false,
    favorite: map['favorite'] as bool? ?? false,
    aspectRatio: (map['aspectRatio'] as num?)?.toDouble(),
  );
}
