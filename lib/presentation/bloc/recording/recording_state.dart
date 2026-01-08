import 'package:equatable/equatable.dart';

enum RecordingStatus { idle, recording, paused, stopped }

enum SpeechStatus { uninitialized, ready, listening, notListening, error }

class RecordingState extends Equatable {
  final RecordingStatus status;
  final Duration duration;
  final String transcription;
  final String liveTranscription;
  final List<Duration> bookmarks;
  final String? error;
  final SpeechStatus speechStatus;
  final bool isSpeechAvailable;

  const RecordingState({
    required this.status,
    required this.duration,
    required this.transcription,
    required this.liveTranscription,
    required this.bookmarks,
    this.error,
    required this.speechStatus,
    required this.isSpeechAvailable,
  });

  factory RecordingState.initial() {
    return const RecordingState(
      status: RecordingStatus.idle,
      duration: Duration.zero,
      transcription: '',
      liveTranscription: '',
      bookmarks: [],
      speechStatus: SpeechStatus.uninitialized,
      isSpeechAvailable: false,
    );
  }

  RecordingState copyWith({
    RecordingStatus? status,
    Duration? duration,
    String? transcription,
    String? liveTranscription,
    List<Duration>? bookmarks,
    String? error,
    SpeechStatus? speechStatus,
    bool? isSpeechAvailable,
  }) {
    return RecordingState(
      status: status ?? this.status,
      duration: duration ?? this.duration,
      transcription: transcription ?? this.transcription,
      liveTranscription: liveTranscription ?? this.liveTranscription,
      bookmarks: bookmarks ?? this.bookmarks,
      error: error,
      speechStatus: speechStatus ?? this.speechStatus,
      isSpeechAvailable: isSpeechAvailable ?? this.isSpeechAvailable,
    );
  }

  bool get isRecording => status == RecordingStatus.recording;
  bool get isPaused => status == RecordingStatus.paused;
  bool get isStopped => status == RecordingStatus.stopped;
  bool get isSpeechListening => speechStatus == SpeechStatus.listening;

  @override
  List<Object?> get props => [
        status,
        duration,
        transcription,
        liveTranscription,
        bookmarks,
        error,
        speechStatus,
        isSpeechAvailable,
      ];
}
