import 'package:flutter/material.dart';

class AppTheme {
  // Sky Blue Theme Colors
  static const Color primarySkyBlue = Color(0xFF87CEEB);
  static const Color primaryDeepBlue = Color(0xFF4A90E2);
  
  // Neutral Colors
  static const Color textDark = Color(0xFF2D3142);
  static const Color textGrey = Color(0xFF757575);
  static const Color backgroundLight = Color(0xFFF0F8FF);
  static const Color cardWhite = Color(0xFFFFFFFF);
  
  // Theme Data
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primarySkyBlue,
      primary: primarySkyBlue,
      secondary: primaryDeepBlue,
    ),
    scaffoldBackgroundColor: backgroundLight,
  );
}