import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';

abstract class AppRepository {
  Future<Either<Failure, bool>> setOnboardingCompleted(bool value);
  Either<Failure, bool> getOnboardingCompleted();

  Future<Either<Failure, bool>> setMicPermissionAsked(bool value);
  Either<Failure, bool> getMicPermissionAsked();

  Future<Either<Failure, String>> setThemeMode(String mode);
  Either<Failure, String> getThemeMode();
}
