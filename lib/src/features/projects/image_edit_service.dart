import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

class ImageEditRequest {
  const ImageEditRequest({
    required this.bytes,
    required this.brightness,
    required this.contrast,
    required this.saturation,
    required this.rotation,
    required this.flipped,
    this.aspectRatio,
  });

  final Uint8List bytes;
  final double brightness;
  final double contrast;
  final double saturation;
  final int rotation;
  final bool flipped;
  final double? aspectRatio;
}

Future<Uint8List> renderImage(ImageEditRequest request) =>
    compute(_renderImage, request);

Future<bool> isSupportedImage(Uint8List bytes) =>
    compute(_validateImage, bytes);

bool _validateImage(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  return decoded != null && decoded.width * decoded.height <= 20000000;
}

Uint8List _renderImage(ImageEditRequest request) {
  final decoded = img.decodeImage(request.bytes);
  if (decoded == null) throw const FormatException('Unsupported image format.');
  var result = img.adjustColor(
    decoded,
    brightness: (1 + request.brightness).clamp(.1, 2),
    contrast: request.contrast.clamp(0, 2),
    saturation: request.saturation.clamp(0, 2),
  );
  if (request.rotation % 360 != 0) {
    result = img.copyRotate(result, angle: request.rotation % 360);
  }
  if (request.flipped) {
    result = img.flip(result, direction: img.FlipDirection.horizontal);
  }
  final ratio = request.aspectRatio;
  if (ratio != null && ratio > 0) {
    final imageRatio = result.width / result.height;
    if (imageRatio > ratio) {
      final width = (result.height * ratio).round().clamp(1, result.width);
      result = img.copyCrop(
        result,
        x: (result.width - width) ~/ 2,
        y: 0,
        width: width,
        height: result.height,
      );
    } else if (imageRatio < ratio) {
      final height = (result.width / ratio).round().clamp(1, result.height);
      result = img.copyCrop(
        result,
        x: 0,
        y: (result.height - height) ~/ 2,
        width: result.width,
        height: height,
      );
    }
  }
  return Uint8List.fromList(img.encodePng(result));
}
