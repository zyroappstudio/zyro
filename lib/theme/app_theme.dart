import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.obsidian,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.obsidian,
        primary: AppColors.yellow,
        onPrimary: AppColors.obsidian,
        secondary: AppColors.blue,
        onSecondary: AppColors.white,
        onSurface: AppColors.alabaster,
        error: Color(0xFFFF6B5E),
      ),
    );

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: color, width: width),
        );

    return base.copyWith(
      textTheme: _textTheme,
      focusColor: AppColors.yellow.withValues(alpha: 0.2),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        hintStyle: GoogleFonts.plusJakartaSans(
          color: AppColors.muted,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.plusJakartaSans(
          color: AppColors.titanium,
          fontSize: 14,
        ),
        floatingLabelStyle: GoogleFonts.plusJakartaSans(
          color: AppColors.yellow,
          fontSize: 14,
        ),
        helperStyle: GoogleFonts.plusJakartaSans(
          color: AppColors.muted,
          fontSize: 12,
        ),
        errorStyle: GoogleFonts.plusJakartaSans(
          color: const Color(0xFFFF8A80),
          fontSize: 12,
        ),
        enabledBorder: border(AppColors.line),
        focusedBorder: border(AppColors.yellow, 1.4),
        errorBorder: border(const Color(0xFFFF6B5E)),
        focusedErrorBorder: border(const Color(0xFFFF6B5E), 1.4),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
      ),
    );
  }

  static TextTheme get _textTheme {
    final display = GoogleFonts.syne(
      color: AppColors.alabaster,
      fontWeight: FontWeight.w800,
      height: 1.05,
    );
    final body = GoogleFonts.plusJakartaSans(
      color: AppColors.alabaster,
      height: 1.6,
    );

    return TextTheme(
      displayLarge: display.copyWith(fontSize: 72),
      displayMedium: display.copyWith(fontSize: 52),
      displaySmall: display.copyWith(fontSize: 38),
      headlineMedium: display.copyWith(
        fontSize: 30,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: display.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: body.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
      titleMedium: body.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
      bodyLarge: body.copyWith(fontSize: 17, color: AppColors.titanium),
      bodyMedium: body.copyWith(fontSize: 15, color: AppColors.titanium),
      bodySmall: body.copyWith(fontSize: 13, color: AppColors.muted),
      labelLarge: body.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
      labelMedium: body.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.6,
        color: AppColors.yellow,
      ),
    );
  }
}
