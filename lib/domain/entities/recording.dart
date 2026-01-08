import 'package:equatable/equatable.dart';

class Recording extends Equatable {
  final String id;
  final String title;
  final String? transcription;
  final DateTime dateTime;
  final Duration duration;
  final String? emotion;
  final List<String> tags;
  final String filePath;

  const Recording({
    required this.id,
    required this.title,
    this.transcription,
    required this.dateTime,
    required this.duration,
    this.emotion,
    required this.tags,
    required this.filePath,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        transcription,
        dateTime,
        duration,
        emotion,
        tags,
        filePath,
      ];
}
