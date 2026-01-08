import 'package:equatable/equatable.dart';
import '../../../domain/entities/audio_file.dart';

enum ImportAudioStatus {
  initial,
  picking,
  picked,
  saving,
  saved,
  error,
}

class ImportAudioState extends Equatable {
  final ImportAudioStatus status;
  final AudioFile? audioFile;
  final String? error;

  const ImportAudioState({
    required this.status,
    this.audioFile,
    this.error,
  });

  factory ImportAudioState.initial() {
    return const ImportAudioState(
      status: ImportAudioStatus.initial,
    );
  }

  ImportAudioState copyWith({
    ImportAudioStatus? status,
    AudioFile? audioFile,
    String? error,
  }) {
    return ImportAudioState(
      status: status ?? this.status,
      audioFile: audioFile ?? this.audioFile,
      error: error,
    );
  }

  bool get isPicking => status == ImportAudioStatus.picking;
  bool get isPicked => status == ImportAudioStatus.picked;
  bool get isSaving => status == ImportAudioStatus.saving;
  bool get isSaved => status == ImportAudioStatus.saved;
  bool get hasError => status == ImportAudioStatus.error;

  @override
  List<Object?> get props => [status, audioFile, error];
}
