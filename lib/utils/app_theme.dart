import 'package:flutter/material.dart';

class AppColors {
  // Background colors
  static const Color background = Color(0xFF0A0E1A);
  static const Color surface = Color(0xFF111827);
  static const Color cardBackground = Color(0xFF1A2235);
  static const Color cardBorder = Color(0xFF242D40);

  // Brand colors
  static const Color primary = Color(0xFF3B82F6);
  static const Color primaryLight = Color(0xFF60A5FA);
  static const Color accent = Color(0xFF8B5CF6);

  // Status colors
  static const Color positive = Color(0xFF10B981);
  static const Color positiveLight = Color(0xFF34D399);
  static const Color positiveBackground = Color(0xFF0D2E22);
  static const Color negative = Color(0xFFEF4444);
  static const Color negativeLight = Color(0xFFF87171);
  static const Color negativeBackground = Color(0xFF2E1515);

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF6B7280);

  // UI colors
  static const Color divider = Color(0xFF1F2937);
  static const Color searchBackground = Color(0xFF1A2235);
  static const Color dragHandle = Color(0xFF374151);
  static const Color reorderIndicator = Color(0xFF3B82F6);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        surface: AppColors.surface,
        background: AppColors.background,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        iconTheme: IconThemeData(color: AppColors.textSecondary),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
        ),
        bodySmall: TextStyle(
          color: AppColors.textMuted,
          fontSize: 11,
        ),
      ),
    );
  }
}
