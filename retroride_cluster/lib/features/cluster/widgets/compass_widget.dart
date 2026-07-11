import 'package:flutter/material.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';
import '../painters/compass_painter.dart';

class CompassWidget extends StatelessWidget {
  final double headingDeg;

  const CompassWidget({super.key, required this.headingDeg});

  String _getDirection() {
    if (headingDeg >= 337.5 || headingDeg < 22.5) return 'N';
    if (headingDeg >= 22.5 && headingDeg < 67.5) return 'NE';
    if (headingDeg >= 67.5 && headingDeg < 112.5) return 'E';
    if (headingDeg >= 112.5 && headingDeg < 157.5) return 'SE';
    if (headingDeg >= 157.5 && headingDeg < 202.5) return 'S';
    if (headingDeg >= 202.5 && headingDeg < 247.5) return 'SW';
    if (headingDeg >= 247.5 && headingDeg < 292.5) return 'W';
    if (headingDeg >= 292.5 && headingDeg < 337.5) return 'NW';
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(60, 60),
            painter: CompassPainter(headingDeg: headingDeg),
          ),
          Text(
            _getDirection(),
            style: RetroTextStyles.labels(color: RetroColors.textPrimary, size: 14),
          ),
        ],
      ),
    );
  }
}
