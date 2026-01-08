import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../repositories/theme_repository.dart';

@lazySingleton
class GetThemeMode implements UseCase<ThemeMode, NoParams> {
  final ThemeRepository repository;

  GetThemeMode(this.repository);

  @override
  Future<Either<Failure, ThemeMode>> call(NoParams params) async {
    return repository.getThemeMode();
  }
}
