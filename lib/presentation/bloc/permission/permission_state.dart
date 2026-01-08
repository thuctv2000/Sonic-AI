import 'package:equatable/equatable.dart';

abstract class PermissionState extends Equatable {
  const PermissionState();

  @override
  List<Object> get props => [];
}

class PermissionInitial extends PermissionState {
  const PermissionInitial();
}

class PermissionRequesting extends PermissionState {
  const PermissionRequesting();
}

class PermissionGranted extends PermissionState {
  const PermissionGranted();
}

class PermissionDenied extends PermissionState {
  const PermissionDenied();
}

class PermissionPermanentlyDenied extends PermissionState {
  const PermissionPermanentlyDenied();
}

class PermissionSkippedState extends PermissionState {
  const PermissionSkippedState();
}

class PermissionError extends PermissionState {
  final String message;

  const PermissionError(this.message);

  @override
  List<Object> get props => [message];
}
