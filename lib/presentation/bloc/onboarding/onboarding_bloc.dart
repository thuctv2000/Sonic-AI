import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/constants/app_constants.dart';
import '../../../domain/usecases/complete_onboarding.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

@injectable
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final CompleteOnboarding completeOnboarding;

  OnboardingBloc(this.completeOnboarding)
      : super(OnboardingInProgress(
          currentPage: 0,
          totalPages: AppConstants.onboardingPages.length,
        )) {
    on<OnboardingPageChanged>(_onPageChanged);
    on<OnboardingCompleted>(_onCompleted);
    on<OnboardingSkipped>(_onSkipped);
  }

  void _onPageChanged(
    OnboardingPageChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(OnboardingInProgress(
      currentPage: event.page,
      totalPages: AppConstants.onboardingPages.length,
    ));
  }

  Future<void> _onCompleted(
    OnboardingCompleted event,
    Emitter<OnboardingState> emit,
  ) async {
    final result = await completeOnboarding(
      const OnboardingParams(completed: true),
    );

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (_) => emit(const OnboardingComplete()),
    );
  }

  Future<void> _onSkipped(
    OnboardingSkipped event,
    Emitter<OnboardingState> emit,
  ) async {
    final result = await completeOnboarding(
      const OnboardingParams(completed: true),
    );

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (_) => emit(const OnboardingComplete()),
    );
  }
}
