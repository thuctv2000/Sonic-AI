import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppThemeMode extends Equatable {
  final ThemeMode themeMode;

  const AppThemeMode({required this.themeMode});

  factory AppThemeMode.system() => const AppThemeMode(themeMode: ThemeMode.system);
  factory AppThemeMode.light() => const AppThemeMode(themeMode: ThemeMode.light);
  factory AppThemeMode.dark() => const AppThemeMode(themeMode: ThemeMode.dark);

  bool get isSystem => themeMode == ThemeMode.system;
  bool get isLight => themeMode == ThemeMode.light;
  bool get isDark => themeMode == ThemeMode.dark;

  String get displayName {
    switch (themeMode) {
      case ThemeMode.system:
        return 'System';
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
    }
  }

  @override
  List<Object?> get props => [themeMode];
}
