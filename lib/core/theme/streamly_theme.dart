import 'package:flutter/material.dart';

class StreamlyColors {
  static const background = Color(0xFF0B0B16);
  static const surface = Color(0xFF17172A);
  static const card = Color(0xFF222238);
  static const primary = Color(0xFF8A5CFF);
  static const secondary = Color(0xFF6C63FF);
  static const accent = Color(0xFFFF4D6D);
  static const success = Color(0xFF22C55E);
  static const muted = Color(0xFFA1A1AA);
  static const border = Color(0xFF34344D);
}

class StreamlyTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: StreamlyColors.background,
        colorScheme: const ColorScheme.dark(
          primary: StreamlyColors.primary,
          secondary: StreamlyColors.secondary,
          surface: StreamlyColors.surface,
          error: StreamlyColors.accent,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: StreamlyColors.background,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: StreamlyColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: StreamlyColors.border),
          ),
        ),
      );
}
