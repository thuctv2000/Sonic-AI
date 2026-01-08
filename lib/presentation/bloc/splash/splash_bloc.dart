import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/usecases/check_onboarding_status.dart';
import '../../../core/usecases/usecase.dart';
import 'splash_event.dart';
import 'splash_state.dart';

@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final CheckOnboardingStatus checkOnboardingStatus;

  SplashBloc(this.checkOnboardingStatus) : super(const SplashInitial()) {
    on<SplashStarted>(_onSplashStarted);
    on<SplashProgressUpdated>(_onProgressUpdated);
  }

  Future<void> _onSplashStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    // Simulate loading with progress updates
    emit(const SplashLoading(0.0));

    await Future.delayed(const Duration(milliseconds: 500));
    emit(const SplashLoading(0.3));

    await Future.delayed(const Duration(milliseconds: 800));
    emit(const SplashLoading(0.7));

    await Future.delayed(const Duration(milliseconds: 1200));
    emit(const SplashLoading(1.0));

    // Check onboarding status
    final result = await checkOnboardingStatus(NoParams());

    result.fold(
      (failure) => emit(const SplashComplete(hasCompletedOnboarding: false)),
      (hasCompleted) => emit(SplashComplete(hasCompletedOnboarding: hasCompleted)),
    );
  }

  void _onProgressUpdated(
    SplashProgressUpdated event,
    Emitter<SplashState> emit,
  ) {
    emit(SplashLoading(event.progress));
  }
}
