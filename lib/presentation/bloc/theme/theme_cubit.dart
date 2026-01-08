import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/usecases/usecase.dart';
import '../../../domain/usecases/theme/get_theme_mode.dart';
import '../../../domain/usecases/theme/set_theme_mode.dart';

@injectable
class ThemeCubit extends Cubit<ThemeMode> {
  final GetThemeMode _getThemeMode;
  final SetThemeMode _setThemeMode;

  ThemeCubit(
    this._getThemeMode,
    this._setThemeMode,
  ) : super(ThemeMode.dark);

  Future<void> loadTheme() async {
    final result = await _getThemeMode(NoParams());
    result.fold(
      (failure) => emit(ThemeMode.dark), // Default to dark on failure
      (themeMode) => emit(themeMode),
    );
  }

  Future<void> setTheme(ThemeMode themeMode) async {
    final result = await _setThemeMode(SetThemeModeParams(themeMode: themeMode));
    result.fold(
      (failure) => null, // Keep current theme on failure
      (_) => emit(themeMode),
    );
  }

  Future<void> toggleTheme() async {
    final newThemeMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await setTheme(newThemeMode);
  }
}
