import 'package:equatable/equatable.dart';
import '../../../domain/entities/audio_file.dart';

abstract class AudioDetailEvent extends Equatable {
  const AudioDetailEvent();

  @override
  List<Object?> get props => [];
}

class AudioDetailLoaded extends AudioDetailEvent {
  final AudioFile audioFile;

  const AudioDetailLoaded(this.audioFile);

  @override
  List<Object?> get props => [audioFile];
}

class AudioDetailTitleChanged extends AudioDetailEvent {
  final String title;

  const AudioDetailTitleChanged(this.title);

  @override
  List<Object?> get props => [title];
}

class AudioDetailSaved extends AudioDetailEvent {
  const AudioDetailSaved();
}

class AudioDetailPlayToggled extends AudioDetailEvent {
  const AudioDetailPlayToggled();
}

class AudioDetailSeekTo extends AudioDetailEvent {
  final Duration position;

  const AudioDetailSeekTo(this.position);

  @override
  List<Object?> get props => [position];
}

class AudioDetailPositionUpdated extends AudioDetailEvent {
  final Duration position;

  const AudioDetailPositionUpdated(this.position);

  @override
  List<Object?> get props => [position];
}
