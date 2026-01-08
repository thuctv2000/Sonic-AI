import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../domain/repositories/app_repository.dart';
import '../datasources/local_data_source.dart';

@LazySingleton(as: AppRepository)
class AppRepositoryImpl implements AppRepository {
  final LocalDataSource localDataSource;

  AppRepositoryImpl(this.localDataSource);

  @override
  Either<Failure, bool> getOnboardingCompleted() {
    try {
      final result = localDataSource.getOnboardingCompleted();
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> setOnboardingCompleted(bool value) async {
    try {
      final result = await localDataSource.setOnboardingCompleted(value);
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Either<Failure, bool> getMicPermissionAsked() {
    try {
      final result = localDataSource.getMicPermissionAsked();
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> setMicPermissionAsked(bool value) async {
    try {
      final result = await localDataSource.setMicPermissionAsked(value);
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Either<Failure, String> getThemeMode() {
    try {
      final result = localDataSource.getThemeMode();
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> setThemeMode(String mode) async {
    try {
      await localDataSource.setThemeMode(mode);
      return Right(mode);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
