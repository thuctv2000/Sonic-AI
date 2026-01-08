import 'package:equatable/equatable.dart';

abstract class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object> get props => [];
}

class SplashInitial extends SplashState {
  const SplashInitial();
}

class SplashLoading extends SplashState {
  final double progress;

  const SplashLoading(this.progress);

  @override
  List<Object> get props => [progress];
}

class SplashComplete extends SplashState {
  final bool hasCompletedOnboarding;

  const SplashComplete({required this.hasCompletedOnboarding});

  @override
  List<Object> get props => [hasCompletedOnboarding];
}
