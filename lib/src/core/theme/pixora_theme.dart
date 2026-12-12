import 'package:flutter/material.dart';

abstract final class PixoraColors {
  static const purple = Color(0xFF7057F5);
  static const purpleDark = Color(0xFF5D45DC);
  static const lavender = Color(0xFFF1EDFF);
  static const background = Color(0xFFF8F8FC);
  static const surface = Color(0xFFFFFFFF);
  static const ink = Color(0xFF191927);
  static const muted = Color(0xFF77778A);
  static const border = Color(0xFFE9E8F0);
  static const green = Color(0xFF22C55E);
  static const red = Color(0xFFEF4444);
}

abstract final class PixoraTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: PixoraColors.purple,
      primary: PixoraColors.purple,
      surface: PixoraColors.surface,
      error: PixoraColors.red,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: PixoraColors.background,
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          height: 1.15,
          fontWeight: FontWeight.w800,
          color: PixoraColors.ink,
          letterSpacing: -1,
        ),
        headlineMedium: TextStyle(
          fontSize: 25,
          height: 1.2,
          fontWeight: FontWeight.w700,
          color: PixoraColors.ink,
          letterSpacing: -.5,
        ),
        titleLarge: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          color: PixoraColors.ink,
        ),
        titleMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: PixoraColors.ink,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          height: 1.5,
          color: PixoraColors.ink,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.45,
          color: PixoraColors.muted,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: PixoraColors.background,
        foregroundColor: PixoraColors.ink,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: PixoraColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: PixoraColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: PixoraColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: PixoraColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: PixoraColors.purple, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: PixoraColors.purple,
          foregroundColor: Colors.white,
          minimumSize: const Size(48, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
    );
  }
}
