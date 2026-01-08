import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import '../../core/error/failures.dart';

abstract class ThemeRepository {
  /// Get the saved theme mode
  Future<Either<Failure, ThemeMode>> getThemeMode();

  /// Save the theme mode
  Future<Either<Failure, void>> setThemeMode(ThemeMode themeMode);
}
