import 'package:flutter/material.dart';

abstract class AppColors {
  // Primary gradient colors
  static const Color primaryDark = Color(0xFF1A1A2E);
  static const Color primaryMid = Color(0xFF16213E);
  static const Color primaryLight = Color(0xFF0F3460);
  static const Color accent = Color(0xFF533483);

  // Surface colors
  static const Color surface = Color(0xFF1E1E30);
  static const Color surfaceLight = Color(0xFF2A2A40);
  static const Color cardColor = Color(0xFF252540);

  // Text colors
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFFB0B0C8);
  static const Color textHint = Color(0xFF6E6E8A);

  // Accent colors
  static const Color accentBlue = Color(0xFF4FC3F7);
  static const Color accentPurple = Color(0xFFBB86FC);
  static const Color accentPink = Color(0xFFFF6B9D);
  static const Color accentGreen = Color(0xFF69F0AE);
  static const Color accentOrange = Color(0xFFFFAB40);
  static const Color accentRed = Color(0xFFEF5350);

  // Star rating color
  static const Color starFilled = Color(0xFFFFD740);
  static const Color starEmpty = Color(0xFF4A4A5A);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryDark, primaryMid],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF2A2A45), Color(0xFF1E1E35)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accentPurple, accentBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
