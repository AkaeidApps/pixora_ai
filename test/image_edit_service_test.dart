import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:pixora_ai/src/features/projects/image_edit_service.dart';

void main() {
  test(
    'square format crops the image while preserving valid PNG output',
    () async {
      final source = img.Image(width: 4, height: 2);
      img.fill(source, color: img.ColorRgb8(120, 80, 40));
      final input = Uint8List.fromList(img.encodePng(source));

      final output = await renderImage(
        ImageEditRequest(
          bytes: input,
          brightness: 0,
          contrast: 1,
          saturation: 1,
          rotation: 0,
          flipped: false,
          aspectRatio: 1,
        ),
      );
      final decoded = img.decodeImage(output);

      expect(decoded, isNotNull);
      expect(decoded!.width, 2);
      expect(decoded.height, 2);
    },
  );
}
