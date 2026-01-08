import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/error/failures.dart';
import '../../domain/repositories/theme_repository.dart';

@LazySingleton(as: ThemeRepository)
class ThemeRepositoryImpl implements ThemeRepository {
  final SharedPreferences _sharedPreferences;

  static const String _themeKey = 'app_theme_mode';

  ThemeRepositoryImpl(this._sharedPreferences);

  @override
  Future<Either<Failure, ThemeMode>> getThemeMode() async {
    try {
      final themeIndex = _sharedPreferences.getInt(_themeKey);
      if (themeIndex == null) {
        return const Right(ThemeMode.dark); // Default to dark
      }
      return Right(ThemeMode.values[themeIndex]);
    } catch (e) {
      return Left(CacheFailure('Failed to get theme mode: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> setThemeMode(ThemeMode themeMode) async {
    try {
      await _sharedPreferences.setInt(_themeKey, themeMode.index);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to save theme mode: $e'));
    }
  }
}
