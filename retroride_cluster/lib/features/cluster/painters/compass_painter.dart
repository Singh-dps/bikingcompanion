import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/retro_colors.dart';

class CompassPainter extends CustomPainter {
  final double headingDeg;

  CompassPainter({required this.headingDeg});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2);

    final trackPaint = Paint()
      ..color = RetroColors.surfaceLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(center, radius, trackPaint);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    // Rotate canvas based on heading (negative so North stays up relative to heading)
    canvas.rotate(-headingDeg * pi / 180);

    // North marker
    final nPaint = Paint()
      ..color = RetroColors.neonRed
      ..style = PaintingStyle.fill;
    
    final path = Path()
      ..moveTo(0, -radius)
      ..lineTo(5, -radius + 15)
      ..lineTo(-5, -radius + 15)
      ..close();
    
    canvas.drawPath(path, nPaint);

    // South marker
    final sPaint = Paint()
      ..color = RetroColors.textPrimary
      ..style = PaintingStyle.fill;
    
    final sPath = Path()
      ..moveTo(0, radius)
      ..lineTo(5, radius - 15)
      ..lineTo(-5, radius - 15)
      ..close();
    
    canvas.drawPath(sPath, sPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CompassPainter oldDelegate) {
    return oldDelegate.headingDeg != headingDeg;
  }
}
