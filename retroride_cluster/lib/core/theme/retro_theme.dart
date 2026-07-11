import 'package:flutter/material.dart';
import 'retro_colors.dart';
import 'retro_text_styles.dart';

class RetroTheme {
  static ThemeData get nightMode {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: RetroColors.background,
      colorScheme: const ColorScheme.dark(
        primary: RetroColors.neonCyan,
        secondary: RetroColors.neonMagenta,
        surface: RetroColors.surface,
        error: RetroColors.neonRed,
        onPrimary: RetroColors.background,
        onSecondary: RetroColors.background,
        onSurface: RetroColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: RetroColors.background,
        elevation: 0,
        titleTextStyle: RetroTextStyles.sectionHeaders(size: 20),
      ),
      cardTheme: CardTheme(
        color: RetroColors.surface,
        elevation: 4,
        shadowColor: RetroColors.neonCyan.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: RetroColors.gridLine, width: 1),
        ),
      ),
      textTheme: TextTheme(
        bodyMedium: RetroTextStyles.body(),
        labelSmall: RetroTextStyles.labels(),
        titleLarge: RetroTextStyles.sectionHeaders(),
      ),
    );
  }
}
