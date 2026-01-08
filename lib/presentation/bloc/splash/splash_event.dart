import 'package:equatable/equatable.dart';

abstract class SplashEvent extends Equatable {
  const SplashEvent();

  @override
  List<Object> get props => [];
}

class SplashStarted extends SplashEvent {
  const SplashStarted();
}

class SplashProgressUpdated extends SplashEvent {
  final double progress;

  const SplashProgressUpdated(this.progress);

  @override
  List<Object> get props => [progress];
}
