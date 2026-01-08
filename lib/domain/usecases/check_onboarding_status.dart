import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../repositories/app_repository.dart';

@lazySingleton
class CheckOnboardingStatus implements UseCase<bool, NoParams> {
  final AppRepository repository;

  CheckOnboardingStatus(this.repository);

  @override
  Future<Either<Failure, bool>> call(NoParams params) async {
    return repository.getOnboardingCompleted();
  }
}
