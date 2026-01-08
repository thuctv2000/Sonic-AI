import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';

import 'permission_event.dart';
import 'permission_state.dart';

@injectable
class PermissionBloc extends Bloc<PermissionEvent, PermissionState> {
  PermissionBloc() : super(const PermissionInitial()) {
    on<PermissionRequested>(_onPermissionRequested);
    on<PermissionChecked>(_onPermissionChecked);
    on<PermissionSkipped>(_onPermissionSkipped);
  }

  Future<void> _onPermissionRequested(
    PermissionRequested event,
    Emitter<PermissionState> emit,
  ) async {
    try {
      emit(const PermissionRequesting());

      final status = await Permission.microphone.request();

      if (status.isGranted) {
        emit(const PermissionGranted());
      } else if (status.isPermanentlyDenied) {
        emit(const PermissionPermanentlyDenied());
      } else {
        emit(const PermissionDenied());
      }
    } catch (e) {
      emit(PermissionError(e.toString()));
    }
  }

  Future<void> _onPermissionChecked(
    PermissionChecked event,
    Emitter<PermissionState> emit,
  ) async {
    try {
      final status = await Permission.microphone.status;

      if (status.isGranted) {
        emit(const PermissionGranted());
      } else if (status.isPermanentlyDenied) {
        emit(const PermissionPermanentlyDenied());
      } else {
        emit(const PermissionDenied());
      }
    } catch (e) {
      emit(PermissionError(e.toString()));
    }
  }

  void _onPermissionSkipped(
    PermissionSkipped event,
    Emitter<PermissionState> emit,
  ) {
    emit(const PermissionSkippedState());
  }
}
