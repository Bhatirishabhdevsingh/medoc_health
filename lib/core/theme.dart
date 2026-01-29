import 'package:flutter/material.dart';

class AppTheme {
  static const primary = Color(0xFFFFA53B);
  static const dark = Color(0xFF0A2540);

  static ThemeData light() => ThemeData(
        primaryColor: primary,
        scaffoldBackgroundColor: const Color(0xFFF9FBFF),
        fontFamily: 'Inter',
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
}
