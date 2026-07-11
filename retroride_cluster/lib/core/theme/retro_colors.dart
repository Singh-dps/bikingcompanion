import 'dart:ui';

class RetroColors {
  // === NIGHT MODE (Default) ===
  static const background = Color(0xFF0A0A0F);          // Deep void black
  static const surface = Color(0xFF141422);              // Panel background
  static const surfaceLight = Color(0xFF1E1E38);         // Card elevated
  
  static const neonCyan = Color(0xFF00F5FF);             // Primary accent (speed)
  static const neonMagenta = Color(0xFFFF00FF);          // Secondary accent (lean)
  static const neonGreen = Color(0xFF39FF14);            // Tertiary (GPS good)
  static const neonAmber = Color(0xFFFFB300);            // Warning (GPS fair)
  static const neonRed = Color(0xFFFF1744);              // Error / danger
  static const neonPurple = Color(0xFFBB86FC);           // Leaderboard accent
  
  static const textPrimary = Color(0xFFE0E0E0);         // Main text
  static const textSecondary = Color(0xFF8888AA);        // Dimmed labels
  static const textGlow = Color(0xFF00F5FF);             // Glowing readout
  
  static const gridLine = Color(0xFF1A1A2E);             // Subtle grid
  static const scanlineOverlay = Color(0x08FFFFFF);      // CRT scan-line effect
  
  // === DAY MODE ===
  static const dayBackground = Color(0xFFF0F0F0);
  static const daySurface = Color(0xFFFFFFFF);
  static const dayTextPrimary = Color(0xFF1A1A1A);
  static const dayNeonCyan = Color(0xFF0095A8);          // Darker for sunlight
  static const dayNeonMagenta = Color(0xFFC800C8);
}
