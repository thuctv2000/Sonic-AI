import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF4913EC);
  static const Color primaryLight = Color(0xFF6D42EF);
  static const Color primaryDark = Color(0xFF3C0FC4);

  // Background Colors - Dark
  static const Color backgroundDark = Color(0xFF151022);
  static const Color surfaceDark = Color(0xFF1F1B29);
  static const Color cardDark = Color(0xFF2C2839);

  // Background Colors - Light
  static const Color backgroundLight = Color(0xFFF6F6F8);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);

  // Text Colors - Dark Theme
  static const Color textDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFA49DB9);

  // Text Colors - Light Theme
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);

  // Accent Colors
  static const Color cyan = Color(0xFF22D3EE);
  static const Color purple = Color(0xFF9333EA);
  static const Color emerald = Color(0xFF10B981);
  static const Color orange = Color(0xFFFB923C);
  static const Color red = Color(0xFFEF4444);

  // Utility Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  // Border Colors
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color borderDark = Color(0xFF2C2839);

  // Opacity variants
  static Color white5 = Colors.white.withValues(alpha: 0.05);
  static Color white10 = Colors.white.withValues(alpha: 0.10);
  static Color white20 = Colors.white.withValues(alpha: 0.20);
  static Color white50 = Colors.white.withValues(alpha: 0.50);
  static Color black5 = Colors.black.withValues(alpha: 0.05);
  static Color black10 = Colors.black.withValues(alpha: 0.10);
  static Color black20 = Colors.black.withValues(alpha: 0.20);
  static Color primary10 = primary.withValues(alpha: 0.10);
  static Color primary20 = primary.withValues(alpha: 0.20);
  static Color primary30 = primary.withValues(alpha: 0.30);
}

/// Extension to get theme-aware colors
extension ThemeColors on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color get backgroundColor =>
      isDarkMode ? AppColors.backgroundDark : AppColors.backgroundLight;

  Color get surfaceColor =>
      isDarkMode ? AppColors.surfaceDark : AppColors.surfaceLight;

  Color get cardColor => isDarkMode ? AppColors.cardDark : AppColors.cardLight;

  Color get textColor => isDarkMode ? AppColors.textDark : AppColors.textPrimary;

  Color get textSecondaryColor =>
      isDarkMode ? AppColors.textSecondaryDark : AppColors.textSecondary;

  Color get borderColor =>
      isDarkMode ? AppColors.borderDark : AppColors.borderLight;

  Color get iconColor => isDarkMode ? AppColors.white : AppColors.textPrimary;

  Color get overlayColor =>
      isDarkMode ? AppColors.white10 : AppColors.black10;
}
