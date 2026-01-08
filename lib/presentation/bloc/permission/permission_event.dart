import 'package:equatable/equatable.dart';

abstract class PermissionEvent extends Equatable {
  const PermissionEvent();

  @override
  List<Object> get props => [];
}

class PermissionRequested extends PermissionEvent {
  const PermissionRequested();
}

class PermissionChecked extends PermissionEvent {
  const PermissionChecked();
}

class PermissionSkipped extends PermissionEvent {
  const PermissionSkipped();
}
