import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'retro_colors.dart';

class NeonGlowPainter {
  static Paint glowPaint(Color color, {double blur = 12, double width = 2}) {
    return Paint()
      ..color = color
      ..strokeWidth = width
      ..style = PaintingStyle.stroke
      ..maskFilter = MaskFilter.blur(BlurStyle.outer, blur);
  }
  
  static List<Shadow> textGlow(Color color) => [
    Shadow(color: color.withOpacity(0.8), blurRadius: 4),
    Shadow(color: color.withOpacity(0.6), blurRadius: 8),
    Shadow(color: color.withOpacity(0.3), blurRadius: 16),
    Shadow(color: color.withOpacity(0.15), blurRadius: 32),
  ];
}

class RetroTextStyles {
  // We'll use VT323 or another retro font available in google_fonts for the segment-like display
  static TextStyle speedReadout({Color color = RetroColors.neonCyan, double size = 72}) {
    return GoogleFonts.vt323(
      fontSize: size,
      fontWeight: FontWeight.bold,
      color: color,
      shadows: NeonGlowPainter.textGlow(color),
    );
  }

  static TextStyle labels({Color color = RetroColors.textSecondary, double size = 12}) {
    return GoogleFonts.jetBrainsMono(
      fontSize: size,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }

  static TextStyle sectionHeaders({Color color = RetroColors.textPrimary, double size = 16}) {
    return GoogleFonts.orbitron(
      fontSize: size,
      fontWeight: FontWeight.w600,
      color: color,
      shadows: [
        Shadow(color: color.withOpacity(0.3), blurRadius: 4),
      ],
    );
  }

  static TextStyle body({Color color = RetroColors.textPrimary, double size = 14}) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }
}
