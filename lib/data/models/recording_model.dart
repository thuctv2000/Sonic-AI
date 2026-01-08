import '../../domain/entities/recording.dart';

class RecordingModel extends Recording {
  const RecordingModel({
    required super.id,
    required super.title,
    super.transcription,
    required super.dateTime,
    required super.duration,
    super.emotion,
    required super.tags,
    required super.filePath,
  });

  factory RecordingModel.fromJson(Map<String, dynamic> json) {
    return RecordingModel(
      id: json['id'] as String,
      title: json['title'] as String,
      transcription: json['transcription'] as String?,
      dateTime: DateTime.parse(json['dateTime'] as String),
      duration: Duration(seconds: json['duration'] as int),
      emotion: json['emotion'] as String?,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      filePath: json['filePath'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'transcription': transcription,
      'dateTime': dateTime.toIso8601String(),
      'duration': duration.inSeconds,
      'emotion': emotion,
      'tags': tags,
      'filePath': filePath,
    };
  }

  Recording toEntity() {
    return Recording(
      id: id,
      title: title,
      transcription: transcription,
      dateTime: dateTime,
      duration: duration,
      emotion: emotion,
      tags: tags,
      filePath: filePath,
    );
  }

  factory RecordingModel.fromEntity(Recording recording) {
    return RecordingModel(
      id: recording.id,
      title: recording.title,
      transcription: recording.transcription,
      dateTime: recording.dateTime,
      duration: recording.duration,
      emotion: recording.emotion,
      tags: recording.tags,
      filePath: recording.filePath,
    );
  }
}
