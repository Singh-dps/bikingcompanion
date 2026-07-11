import 'package:flutter/material.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';
import '../painters/gauge_arc_painter.dart';

class SpeedGauge extends StatelessWidget {
  final double currentSpeed;
  final String unit;

  const SpeedGauge({
    super.key,
    required this.currentSpeed,
    this.unit = 'km/h',
  });

  @override
  Widget build(BuildContext context) {
    // Normalize speed for arc (assuming max 200 for now)
    final double normalizedSpeed = (currentSpeed / 200.0).clamp(0.0, 1.0);

    return SizedBox(
      width: 250,
      height: 250,
      child: CustomPaint(
        painter: GaugeArcPainter(
          progress: normalizedSpeed,
          color: RetroColors.neonCyan,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              currentSpeed.toStringAsFixed(0).padLeft(3, '0'),
              style: RetroTextStyles.speedReadout(size: 80),
            ),
            Text(
              unit,
              style: RetroTextStyles.labels(color: RetroColors.neonCyan),
            ),
          ],
        ),
      ),
    );
  }
}
