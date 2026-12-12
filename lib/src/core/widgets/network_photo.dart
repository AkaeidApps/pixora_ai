import 'package:flutter/material.dart';

import '../theme/pixora_theme.dart';

class NetworkPhoto extends StatelessWidget {
  const NetworkPhoto({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.fallbackIcon = Icons.image_not_supported_outlined,
  });

  final String url;
  final BoxFit fit;
  final Alignment alignment;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) => Image.network(
    url,
    fit: fit,
    alignment: alignment,
    filterQuality: FilterQuality.medium,
    frameBuilder: (context, child, frame, synchronous) {
      if (synchronous || frame != null) return child;
      return const ColoredBox(
        color: PixoraColors.lavender,
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: PixoraColors.purple,
            ),
          ),
        ),
      );
    },
    errorBuilder: (context, error, stackTrace) => ColoredBox(
      color: PixoraColors.lavender,
      child: Center(child: Icon(fallbackIcon, color: PixoraColors.purple)),
    ),
  );
}
