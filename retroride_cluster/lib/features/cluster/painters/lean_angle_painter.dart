import 'package:flutter/material.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';

class LeanAnglePainter extends CustomPainter {
  final double angleDeg; // Negative for left, positive for right
  final Color color;

  LeanAnglePainter({required this.angleDeg, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    
    // Draw horizon line
    final horizonPaint = Paint()
      ..color = RetroColors.surfaceLight
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(20, center.dy), 
      Offset(size.width - 20, center.dy), 
      horizonPaint
    );

    // Draw lean indicator
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angleDeg * 3.14159 / 180);

    final leanPaint = NeonGlowPainter.glowPaint(color, blur: 12, width: 4);
    canvas.drawLine(
      const Offset(-80, 0),
      const Offset(80, 0),
      leanPaint,
    );
    
    // Bike reference dot
    canvas.drawCircle(Offset.zero, 6, leanPaint..style=PaintingStyle.fill);
    
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant LeanAnglePainter oldDelegate) {
    return oldDelegate.angleDeg != angleDeg;
  }
}
