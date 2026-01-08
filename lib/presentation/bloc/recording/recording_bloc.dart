import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/usecases/usecase.dart';
import '../../../domain/usecases/speech/initialize_speech.dart';
import '../../../domain/usecases/speech/start_speech_recognition.dart';
import '../../../domain/usecases/speech/stop_speech_recognition.dart';
import 'recording_event.dart';
import 'recording_state.dart';

@injectable
class RecordingBloc extends Bloc<RecordingEvent, RecordingState> {
  final InitializeSpeech _initializeSpeech;
  final StartSpeechRecognition _startSpeechRecognition;
  final StopSpeechRecognition _stopSpeechRecognition;

  Timer? _timer;
  bool _shouldRestartListening = false;

  RecordingBloc(
    this._initializeSpeech,
    this._startSpeechRecognition,
    this._stopSpeechRecognition,
  ) : super(RecordingState.initial()) {
    on<RecordingStarted>(_onStarted);
    on<RecordingPaused>(_onPaused);
    on<RecordingResumed>(_onResumed);
    on<RecordingStopped>(_onStopped);
    on<RecordingBookmarkAdded>(_onBookmarkAdded);
    on<RecordingTimerTicked>(_onTimerTicked);
    on<RecordingTranscriptionUpdated>(_onTranscriptionUpdated);
    on<RecordingLiveTranscriptionUpdated>(_onLiveTranscriptionUpdated);
    on<SpeechInitialized>(_onSpeechInitialized);
    on<SpeechStarted>(_onSpeechStarted);
    on<SpeechStopped>(_onSpeechStopped);
    on<SpeechStatusChanged>(_onSpeechStatusChanged);
    on<SpeechErrorOccurred>(_onSpeechErrorOccurred);
  }

  Future<void> _onStarted(
    RecordingStarted event,
    Emitter<RecordingState> emit,
  ) async {
    emit(state.copyWith(
      status: RecordingStatus.recording,
      duration: Duration.zero,
    ));

    _startTimer();
  }

  void _onPaused(
    RecordingPaused event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(status: RecordingStatus.paused));
    _timer?.cancel();
  }

  void _onResumed(
    RecordingResumed event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(status: RecordingStatus.recording));
    _startTimer();
  }

  void _onStopped(
    RecordingStopped event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(status: RecordingStatus.stopped));
    _timer?.cancel();
    _shouldRestartListening = false;
  }

  void _onBookmarkAdded(
    RecordingBookmarkAdded event,
    Emitter<RecordingState> emit,
  ) {
    final bookmarks = List<Duration>.from(state.bookmarks)..add(state.duration);
    emit(state.copyWith(bookmarks: bookmarks));
  }

  void _onTimerTicked(
    RecordingTimerTicked event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(duration: event.duration));
  }

  void _onTranscriptionUpdated(
    RecordingTranscriptionUpdated event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(transcription: event.transcription));
  }

  void _onLiveTranscriptionUpdated(
    RecordingLiveTranscriptionUpdated event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(liveTranscription: event.liveTranscription));
  }

  Future<void> _onSpeechInitialized(
    SpeechInitialized event,
    Emitter<RecordingState> emit,
  ) async {
    final result = await _initializeSpeech(InitializeSpeechParams(
      onStatus: (status) => add(SpeechStatusChanged(status)),
      onError: (error) => add(SpeechErrorOccurred(error)),
    ));

    result.fold(
      (failure) => emit(state.copyWith(
        speechStatus: SpeechStatus.error,
        error: failure.message,
      )),
      (isAvailable) => emit(state.copyWith(
        speechStatus: SpeechStatus.ready,
        isSpeechAvailable: isAvailable,
      )),
    );
  }

  Future<void> _onSpeechStarted(
    SpeechStarted event,
    Emitter<RecordingState> emit,
  ) async {
    if (!state.isSpeechAvailable) {
      emit(state.copyWith(
        error: 'Speech recognition not available',
      ));
      return;
    }

    _shouldRestartListening = true;

    final result = await _startSpeechRecognition(StartSpeechParams(
      onResult: (words, isFinal) {
        if (isFinal) {
          // Append final text to transcription
          final currentTranscription = state.transcription;
          final newTranscription = currentTranscription.isEmpty
              ? words
              : '$currentTranscription $words';
          add(RecordingTranscriptionUpdated(newTranscription));
          add(const RecordingLiveTranscriptionUpdated(''));
        } else {
          // Update live transcription
          add(RecordingLiveTranscriptionUpdated(words));
        }
      },
    ));

    result.fold(
      (failure) => emit(state.copyWith(
        speechStatus: SpeechStatus.error,
        error: failure.message,
      )),
      (_) => emit(state.copyWith(
        speechStatus: SpeechStatus.listening,
      )),
    );
  }

  Future<void> _onSpeechStopped(
    SpeechStopped event,
    Emitter<RecordingState> emit,
  ) async {
    _shouldRestartListening = false;
    await _stopSpeechRecognition(NoParams());
    emit(state.copyWith(speechStatus: SpeechStatus.notListening));
  }

  void _onSpeechStatusChanged(
    SpeechStatusChanged event,
    Emitter<RecordingState> emit,
  ) {
    final status = event.status;

    if (status == 'listening') {
      emit(state.copyWith(speechStatus: SpeechStatus.listening));
    } else if (status == 'done' || status == 'notListening') {
      emit(state.copyWith(speechStatus: SpeechStatus.notListening));

      // Auto-restart listening if still recording
      if (_shouldRestartListening && state.isRecording) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (_shouldRestartListening) {
            add(const SpeechStarted());
          }
        });
      }
    }
  }

  void _onSpeechErrorOccurred(
    SpeechErrorOccurred event,
    Emitter<RecordingState> emit,
  ) {
    emit(state.copyWith(
      speechStatus: SpeechStatus.error,
      error: event.error,
    ));
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.status == RecordingStatus.recording) {
        add(RecordingTimerTicked(
          Duration(seconds: state.duration.inSeconds + 1),
        ));
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    _shouldRestartListening = false;
    return super.close();
  }
}
