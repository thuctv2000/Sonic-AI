import 'package:equatable/equatable.dart';
import '../../../domain/entities/audio_file.dart';

enum AudioDetailStatus {
  initial,
  loading,
  loaded,
  saving,
  saved,
  error,
}

class AudioDetailState extends Equatable {
  final AudioDetailStatus status;
  final AudioFile? audioFile;
  final String? editedTitle;
  final bool isPlaying;
  final Duration currentPosition;
  final String? error;

  const AudioDetailState({
    required this.status,
    this.audioFile,
    this.editedTitle,
    this.isPlaying = false,
    this.currentPosition = Duration.zero,
    this.error,
  });

  factory AudioDetailState.initial() {
    return const AudioDetailState(
      status: AudioDetailStatus.initial,
    );
  }

  AudioDetailState copyWith({
    AudioDetailStatus? status,
    AudioFile? audioFile,
    String? editedTitle,
    bool? isPlaying,
    Duration? currentPosition,
    String? error,
  }) {
    return AudioDetailState(
      status: status ?? this.status,
      audioFile: audioFile ?? this.audioFile,
      editedTitle: editedTitle ?? this.editedTitle,
      isPlaying: isPlaying ?? this.isPlaying,
      currentPosition: currentPosition ?? this.currentPosition,
      error: error,
    );
  }

  bool get isLoading => status == AudioDetailStatus.loading;
  bool get isLoaded => status == AudioDetailStatus.loaded;
  bool get isSaving => status == AudioDetailStatus.saving;
  bool get isSaved => status == AudioDetailStatus.saved;
  bool get hasError => status == AudioDetailStatus.error;

  String get displayTitle => editedTitle ?? audioFile?.title ?? audioFile?.name ?? '';

  @override
  List<Object?> get props => [
        status,
        audioFile,
        editedTitle,
        isPlaying,
        currentPosition,
        error,
      ];
}
