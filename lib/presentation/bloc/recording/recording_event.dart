import 'package:equatable/equatable.dart';

abstract class RecordingEvent extends Equatable {
  const RecordingEvent();

  @override
  List<Object> get props => [];
}

class RecordingStarted extends RecordingEvent {
  const RecordingStarted();
}

class RecordingPaused extends RecordingEvent {
  const RecordingPaused();
}

class RecordingResumed extends RecordingEvent {
  const RecordingResumed();
}

class RecordingStopped extends RecordingEvent {
  const RecordingStopped();
}

class RecordingBookmarkAdded extends RecordingEvent {
  const RecordingBookmarkAdded();
}

class RecordingTimerTicked extends RecordingEvent {
  final Duration duration;

  const RecordingTimerTicked(this.duration);

  @override
  List<Object> get props => [duration];
}

class RecordingTranscriptionUpdated extends RecordingEvent {
  final String transcription;

  const RecordingTranscriptionUpdated(this.transcription);

  @override
  List<Object> get props => [transcription];
}

class RecordingLiveTranscriptionUpdated extends RecordingEvent {
  final String liveTranscription;

  const RecordingLiveTranscriptionUpdated(this.liveTranscription);

  @override
  List<Object> get props => [liveTranscription];
}

// Speech Recognition Events
class SpeechInitialized extends RecordingEvent {
  const SpeechInitialized();
}

class SpeechStarted extends RecordingEvent {
  const SpeechStarted();
}

class SpeechStopped extends RecordingEvent {
  const SpeechStopped();
}

class SpeechStatusChanged extends RecordingEvent {
  final String status;

  const SpeechStatusChanged(this.status);

  @override
  List<Object> get props => [status];
}

class SpeechErrorOccurred extends RecordingEvent {
  final String error;

  const SpeechErrorOccurred(this.error);

  @override
  List<Object> get props => [error];
}
