import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryGreen = Color(0xFF6B8E6B);
  static const Color lightGreen = Color(0xFF9BB89B);
  static const Color beige = Color(0xFFF5F1EB);
  static const Color offWhite = Color(0xFFFAFAFA);
  static const Color darkText = Color(0xFF2D3D2D);
  static const Color lightText = Color(0xFF6B7B6B);

  static ThemeData lightTheme = ThemeData(
    primarySwatch: MaterialColor(0xFF6B8E6B, {
      50: Color(0xFFE8F5E8),
      100: Color(0xFFC5E4C5),
      200: Color(0xFF9FD29F),
      300: Color(0xFF79C079),
      400: Color(0xFF5CB25C),
      500: Color(0xFF6B8E6B),
      600: Color(0xFF5A7A5A),
      700: Color(0xFF4A6A4A),
      800: Color(0xFF3A5A3A),
      900: Color(0xFF2A4A2A),
    }),
    scaffoldBackgroundColor: offWhite,
    fontFamily: 'Inter',
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: darkText,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: darkText,
      ),
      headlineLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: darkText,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: darkText,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: darkText,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: lightText,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 2,
        shadowColor: primaryGreen.withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: Colors.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: primaryGreen,
      unselectedItemColor: lightText,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
    ),
  );
}