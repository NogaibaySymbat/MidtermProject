import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const brown = Color(0xFF3E1C0A);
  static const brownDark = Color(0xFF2A1106);
  static const brownMedium = Color(0xFF6B3A2A);
  static const brownLight = Color(0xFF8B5E3C);
  static const cream = Color(0xFFF5EFE6);
  static const creamLight = Color(0xFFFAF7F2);
  static const white = Color(0xFFFFFFFF);
  static const accent = Color(0xFFC8956C);
  static const star = Color(0xFFF5A623);
  static const grey = Color(0xFF8B8B8B);
  static const greyLight = Color(0xFFE8E8E8);
}

ThemeData get appTheme => ThemeData(
  scaffoldBackgroundColor: AppColors.creamLight,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.brown,
    primary: AppColors.brown,
  ),
  textTheme: GoogleFonts.playfairDisplayTextTheme().copyWith(
    bodyMedium: GoogleFonts.lato(color: AppColors.brownDark),
    bodySmall: GoogleFonts.lato(color: AppColors.grey),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.brown,
      foregroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.brown,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    ),
    hintStyle: GoogleFonts.lato(color: AppColors.grey),
  ),
);