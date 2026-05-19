import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Color Palette
  static const Color darkBackground = Color(0xFF0F0F0F);
  static const Color creamAccent = Color(0xFFF6F1E8);
  static const Color mutedGold = Color(0xFFC8A96A);
  static const Color deepBurgundy = Color(0xFF5A2A33);
  static const Color offWhite = Color(0xFFE8DDCC);
  static const Color darkCard = Color(0xFF1E1E1E);
  static const Color subtleGray = Color(0xFF2C2C2C);

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBackground,
    primaryColor: mutedGold,
    dividerColor: subtleGray,
    colorScheme: const ColorScheme.dark(
      primary: mutedGold,
      secondary: deepBurgundy,
      surface: darkCard,
      background: darkBackground,
      onPrimary: darkBackground,
      onSecondary: creamAccent,
      onSurface: creamAccent,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBackground,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: creamAccent),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: darkBackground,
      selectedItemColor: mutedGold,
      unselectedItemColor: Colors.grey,
      elevation: 10,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        color: creamAccent,
        letterSpacing: -1,
      ),
      headlineMedium: GoogleFonts.playfairDisplay(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: creamAccent,
        letterSpacing: 0.5,
      ),
      titleLarge: GoogleFonts.playfairDisplay(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: creamAccent,
      ),
      bodyLarge: GoogleFonts.poppins(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: offWhite,
        letterSpacing: 0.2,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: Colors.grey,
      ),
      labelMedium: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: mutedGold,
        letterSpacing: 1.5,
      ),
    ),
  );
}
