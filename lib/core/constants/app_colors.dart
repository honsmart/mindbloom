import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary brand
  static const Color primary = Color(0xFFE91E8C);       // Hot pink
  static const Color primaryLight = Color(0xFFFCE4F3);  // Light pink tint
  static const Color secondary = Color(0xFF1A237E);     // Navy blue
  static const Color navy = Color(0xFF1A237E);          // Alias for secondary

  // Backgrounds
  static const Color background = Color(0xFFFAF8FF);    // Near-white with barely-there lavender
  static const Color surface = Color(0xFFFFFFFF);       // White cards

  // Card colors (from Figma)
  static const Color cardPink = Color(0xFFE91E8C);
  static const Color cardNavy = Color(0xFF1A237E);
  static const Color cardRed = Color(0xFFC0392B);
  static const Color cardBlueGrey = Color(0xFF7B9BB5);

  // Text
  static const Color textDark = Color(0xFF1A237E);
  static const Color textPink = Color(0xFFE91E8C);
  static const Color textGrey = Color(0xFF9E9E9E);
  static const Color textLight = Color(0xFFFFFFFF);

  // Input fields
  static const Color inputBorder = Color(0xFFE91E8C);
  static const Color inputFill = Color(0xFFFFFFFF);

  // Bottom nav
  static const Color navBackground = Color(0xFFFFFFFF);
  static const Color navActive = Color(0xFFE91E8C);
  static const Color navInactive = Color(0xFF9E9E9E);

  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);

  // Mood colors
  static const Color moodGreat = Color(0xFF4CAF50);
  static const Color moodGood = Color(0xFF8BC34A);
  static const Color moodOkay = Color(0xFFFFC107);
  static const Color moodPoor = Color(0xFFFF5722);
  static const Color moodBad = Color(0xFFF44336);
}
