import 'package:flutter/material.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';
import '../painters/lean_angle_painter.dart';

class LeanArcIndicator extends StatelessWidget {
  final double angleDeg;

  const LeanArcIndicator({super.key, required this.angleDeg});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 200,
          height: 100,
          child: CustomPaint(
            painter: LeanAnglePainter(
              angleDeg: angleDeg,
              color: RetroColors.neonMagenta,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "◀ ${angleDeg < 0 ? angleDeg.abs().toStringAsFixed(0) : '0'}°",
              style: RetroTextStyles.labels(
                color: angleDeg < 0 ? RetroColors.neonMagenta : RetroColors.textSecondary,
              ),
            ),
            const SizedBox(width: 24),
            Text(
              "${angleDeg > 0 ? angleDeg.toStringAsFixed(0) : '0'}° ▶",
              style: RetroTextStyles.labels(
                color: angleDeg > 0 ? RetroColors.neonMagenta : RetroColors.textSecondary,
              ),
            ),
          ],
        )
      ],
    );
  }
}
