import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/usecases/usecase.dart';
import '../../../domain/usecases/audio/pick_audio_file.dart';
import '../../../domain/usecases/audio/save_audio_file.dart';
import 'import_audio_event.dart';
import 'import_audio_state.dart';

@injectable
class ImportAudioBloc extends Bloc<ImportAudioEvent, ImportAudioState> {
  final PickAudioFile _pickAudioFile;
  final SaveAudioFile _saveAudioFile;

  ImportAudioBloc(
    this._pickAudioFile,
    this._saveAudioFile,
  ) : super(ImportAudioState.initial()) {
    on<ImportAudioPickFile>(_onPickFile);
    on<ImportAudioSaveFile>(_onSaveFile);
    on<ImportAudioReset>(_onReset);
  }

  Future<void> _onPickFile(
    ImportAudioPickFile event,
    Emitter<ImportAudioState> emit,
  ) async {
    emit(state.copyWith(status: ImportAudioStatus.picking));

    final result = await _pickAudioFile(NoParams());

    result.fold(
      (failure) => emit(state.copyWith(
        status: ImportAudioStatus.error,
        error: failure.message,
      )),
      (audioFile) {
        if (audioFile != null) {
          emit(state.copyWith(
            status: ImportAudioStatus.picked,
            audioFile: audioFile,
          ));
        } else {
          emit(state.copyWith(status: ImportAudioStatus.initial));
        }
      },
    );
  }

  Future<void> _onSaveFile(
    ImportAudioSaveFile event,
    Emitter<ImportAudioState> emit,
  ) async {
    emit(state.copyWith(status: ImportAudioStatus.saving));

    final result = await _saveAudioFile(
      SaveAudioFileParams(audioFile: event.audioFile),
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: ImportAudioStatus.error,
        error: failure.message,
      )),
      (savedFile) => emit(state.copyWith(
        status: ImportAudioStatus.saved,
        audioFile: savedFile,
      )),
    );
  }

  void _onReset(
    ImportAudioReset event,
    Emitter<ImportAudioState> emit,
  ) {
    emit(ImportAudioState.initial());
  }
}
