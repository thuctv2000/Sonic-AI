import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';

import '../../../domain/usecases/audio/update_audio_file.dart';
import 'audio_detail_event.dart';
import 'audio_detail_state.dart';

@injectable
class AudioDetailBloc extends Bloc<AudioDetailEvent, AudioDetailState> {
  final UpdateAudioFile _updateAudioFile;
  final AudioPlayer _audioPlayer = AudioPlayer();
  StreamSubscription<Duration>? _positionSubscription;

  AudioDetailBloc(this._updateAudioFile) : super(AudioDetailState.initial()) {
    on<AudioDetailLoaded>(_onLoaded);
    on<AudioDetailTitleChanged>(_onTitleChanged);
    on<AudioDetailSaved>(_onSaved);
    on<AudioDetailPlayToggled>(_onPlayToggled);
    on<AudioDetailSeekTo>(_onSeekTo);
    on<AudioDetailPositionUpdated>(_onPositionUpdated);

    _positionSubscription = _audioPlayer.positionStream.listen((position) {
      add(AudioDetailPositionUpdated(position));
    });

    _audioPlayer.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        add(const AudioDetailPositionUpdated(Duration.zero));
        _audioPlayer.seek(Duration.zero);
        _audioPlayer.pause();
      }
    });
  }

  Future<void> _onLoaded(
    AudioDetailLoaded event,
    Emitter<AudioDetailState> emit,
  ) async {
    emit(state.copyWith(
      status: AudioDetailStatus.loading,
    ));

    try {
      await _audioPlayer.setFilePath(event.audioFile.filePath);
      emit(state.copyWith(
        status: AudioDetailStatus.loaded,
        audioFile: event.audioFile,
        editedTitle: event.audioFile.title ?? event.audioFile.name,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AudioDetailStatus.error,
        error: 'Failed to load audio: $e',
      ));
    }
  }

  void _onTitleChanged(
    AudioDetailTitleChanged event,
    Emitter<AudioDetailState> emit,
  ) {
    emit(state.copyWith(editedTitle: event.title));
  }

  Future<void> _onSaved(
    AudioDetailSaved event,
    Emitter<AudioDetailState> emit,
  ) async {
    if (state.audioFile == null) return;

    emit(state.copyWith(status: AudioDetailStatus.saving));

    final updatedAudioFile = state.audioFile!.copyWith(
      title: state.editedTitle,
    );

    final result = await _updateAudioFile(
      UpdateAudioFileParams(audioFile: updatedAudioFile),
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: AudioDetailStatus.error,
        error: failure.message,
      )),
      (savedFile) => emit(state.copyWith(
        status: AudioDetailStatus.saved,
        audioFile: savedFile,
      )),
    );
  }

  Future<void> _onPlayToggled(
    AudioDetailPlayToggled event,
    Emitter<AudioDetailState> emit,
  ) async {
    if (state.isPlaying) {
      await _audioPlayer.pause();
      emit(state.copyWith(isPlaying: false));
    } else {
      await _audioPlayer.play();
      emit(state.copyWith(isPlaying: true));
    }
  }

  Future<void> _onSeekTo(
    AudioDetailSeekTo event,
    Emitter<AudioDetailState> emit,
  ) async {
    await _audioPlayer.seek(event.position);
  }

  void _onPositionUpdated(
    AudioDetailPositionUpdated event,
    Emitter<AudioDetailState> emit,
  ) {
    emit(state.copyWith(currentPosition: event.position));
  }

  @override
  Future<void> close() {
    _positionSubscription?.cancel();
    _audioPlayer.dispose();
    return super.close();
  }
}
