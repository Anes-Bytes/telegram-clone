import 'package:flutter/material.dart';

class TelegramColors {
  static const bgPrimary = Color(0xFF17212B);
  static const bgSecondary = Color(0xFF232E3C);
  static const bgChat = Color(0xFF0E1621);
  static const msgOut = Color(0xFF2B5278);
  static const msgIn = Color(0xFF182533);
  static const accent = Color(0xFF5288C1);
  static const textPrimary = Color(0xFFE8EAED);
  static const textSecondary = Color(0xFF6C8096);
  static const onlineDot = Color(0xFF4DCD5E);
  static const inputBg = Color(0xFF1C2733);
  static const divider = Color(0xFF1F2E3D);
}

class TelegramTheme {
  static ThemeData darkTheme() {
    const baseText = TextTheme(
      titleLarge: TextStyle(
        color: TelegramColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: 20,
      ),
      titleMedium: TextStyle(
        color: TelegramColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),
      bodyLarge: TextStyle(
        color: TelegramColors.textPrimary,
        fontSize: 15,
      ),
      bodyMedium: TextStyle(
        color: TelegramColors.textPrimary,
        fontSize: 14,
      ),
      bodySmall: TextStyle(
        color: TelegramColors.textSecondary,
        fontSize: 12,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: TelegramColors.bgPrimary,
      colorScheme: const ColorScheme.dark(
        primary: TelegramColors.accent,
        secondary: TelegramColors.accent,
        surface: TelegramColors.bgSecondary,
      ),
      textTheme: baseText,
      appBarTheme: const AppBarTheme(
        backgroundColor: TelegramColors.bgSecondary,
        foregroundColor: TelegramColors.textPrimary,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: TelegramColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 19,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: TelegramColors.divider,
        thickness: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: TelegramColors.inputBg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        hintStyle: const TextStyle(color: TelegramColors.textSecondary),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: TelegramColors.accent),
        ),
      ),
    );
  }
}
