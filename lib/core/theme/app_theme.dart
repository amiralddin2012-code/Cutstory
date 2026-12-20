import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData build(ThemeOption theme, {bool dark = true}) {
    final base = dark ? ThemeData.dark() : ThemeData.light();
    final textTheme = GoogleFonts.poppinsTextTheme(base.textTheme);
    return base.copyWith(
      scaffoldBackgroundColor: dark ? const Color(0xFF0E0E12) : Colors.white,
      colorScheme: ColorScheme.fromSeed(
        seedColor: theme.primary,
        brightness: dark ? Brightness.dark : Brightness.light,
        primary: theme.primary,
        secondary: theme.secondary,
        tertiary: theme.accent,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: dark ? Colors.white : Colors.black87,
        ),
      ),
      cardTheme: CardTheme(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: dark ? const Color(0xFF1A1A22) : Colors.grey.shade100,
      ),
    );
  }
}
