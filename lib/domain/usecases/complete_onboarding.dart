import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../repositories/app_repository.dart';

@lazySingleton
class CompleteOnboarding implements UseCase<bool, OnboardingParams> {
  final AppRepository repository;

  CompleteOnboarding(this.repository);

  @override
  Future<Either<Failure, bool>> call(OnboardingParams params) async {
    return await repository.setOnboardingCompleted(params.completed);
  }
}

class OnboardingParams extends Equatable {
  final bool completed;

  const OnboardingParams({required this.completed});

  @override
  List<Object> get props => [completed];
}
