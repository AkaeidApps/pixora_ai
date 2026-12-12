import 'package:flutter/material.dart';

import '../theme/pixora_theme.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.compact = false, this.light = false});

  final bool compact;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final mark = Container(
      width: compact ? 36 : 44,
      height: compact ? 36 : 44,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [PixoraColors.purple, Color(0xFFA78BFA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(compact ? 12 : 15),
        boxShadow: [
          BoxShadow(
            color: PixoraColors.purple.withValues(alpha: .22),
            blurRadius: 15,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Icon(
        Icons.auto_awesome_rounded,
        size: compact ? 20 : 25,
        color: Colors.white,
      ),
    );
    if (compact) return mark;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: 11),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'PhotoRoom',
              style: TextStyle(
                color: light ? Colors.white : PixoraColors.ink,
                fontSize: 18,
                letterSpacing: 1.6,
                fontWeight: FontWeight.w900,
                height: 1.05,
              ),
            ),
            Text(
              'AI STUDIO',
              style: TextStyle(
                color: light ? Colors.white70 : PixoraColors.muted,
                fontSize: 9,
                letterSpacing: 2.3,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
