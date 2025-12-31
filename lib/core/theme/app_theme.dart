import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: AppColors.white,

    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
    ),

    textTheme: TextTheme(
      headlineLarge: GoogleFonts.varelaRound(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.dark,
      ),
      headlineMedium: GoogleFonts.varelaRound(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.dark,
      ),
      bodyLarge: GoogleFonts.varelaRound(fontSize: 16, color: AppColors.dark),
      bodyMedium: GoogleFonts.varelaRound(fontSize: 14, color: AppColors.grey),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.dark,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
