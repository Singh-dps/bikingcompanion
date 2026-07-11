import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';

class GaugeArcPainter extends CustomPainter {
  final double progress; // 0.0 to 1.0
  final Color color;

  GaugeArcPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2) - 10;
    
    final trackPaint = Paint()
      ..color = RetroColors.surfaceLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final progressPaint = NeonGlowPainter.glowPaint(color, blur: 8, width: 8)
      ..strokeCap = StrokeCap.round;

    // Start from bottom left (-225 degrees) to bottom right (+45 degrees)
    const startAngle = 3 * pi / 4;
    const sweepAngle = 3 * pi / 2;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      trackPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant GaugeArcPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
