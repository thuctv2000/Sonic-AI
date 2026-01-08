import 'package:equatable/equatable.dart';
import '../../../domain/entities/audio_file.dart';

abstract class ImportAudioEvent extends Equatable {
  const ImportAudioEvent();

  @override
  List<Object?> get props => [];
}

class ImportAudioPickFile extends ImportAudioEvent {
  const ImportAudioPickFile();
}

class ImportAudioSaveFile extends ImportAudioEvent {
  final AudioFile audioFile;

  const ImportAudioSaveFile(this.audioFile);

  @override
  List<Object?> get props => [audioFile];
}

class ImportAudioReset extends ImportAudioEvent {
  const ImportAudioReset();
}
