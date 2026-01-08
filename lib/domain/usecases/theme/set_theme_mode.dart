import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../repositories/theme_repository.dart';

@lazySingleton
class SetThemeMode implements UseCase<void, SetThemeModeParams> {
  final ThemeRepository repository;

  SetThemeMode(this.repository);

  @override
  Future<Either<Failure, void>> call(SetThemeModeParams params) async {
    return repository.setThemeMode(params.themeMode);
  }
}

class SetThemeModeParams extends Equatable {
  final ThemeMode themeMode;

  const SetThemeModeParams({required this.themeMode});

  @override
  List<Object?> get props => [themeMode];
}
