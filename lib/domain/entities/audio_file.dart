import 'package:equatable/equatable.dart';

class AudioFile extends Equatable {
  final String id;
  final String name;
  final String filePath;
  final String extension;
  final int sizeInBytes;
  final Duration duration;
  final DateTime importedAt;
  final String? title;
  final String? transcription;
  final bool isProcessed;

  const AudioFile({
    required this.id,
    required this.name,
    required this.filePath,
    required this.extension,
    required this.sizeInBytes,
    required this.duration,
    required this.importedAt,
    this.title,
    this.transcription,
    this.isProcessed = false,
  });

  AudioFile copyWith({
    String? id,
    String? name,
    String? filePath,
    String? extension,
    int? sizeInBytes,
    Duration? duration,
    DateTime? importedAt,
    String? title,
    String? transcription,
    bool? isProcessed,
  }) {
    return AudioFile(
      id: id ?? this.id,
      name: name ?? this.name,
      filePath: filePath ?? this.filePath,
      extension: extension ?? this.extension,
      sizeInBytes: sizeInBytes ?? this.sizeInBytes,
      duration: duration ?? this.duration,
      importedAt: importedAt ?? this.importedAt,
      title: title ?? this.title,
      transcription: transcription ?? this.transcription,
      isProcessed: isProcessed ?? this.isProcessed,
    );
  }

  String get formattedSize {
    if (sizeInBytes < 1024) {
      return '$sizeInBytes B';
    } else if (sizeInBytes < 1024 * 1024) {
      return '${(sizeInBytes / 1024).toStringAsFixed(1)} KB';
    } else {
      return '${(sizeInBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
  }

  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  String get displayTitle => title ?? name;

  @override
  List<Object?> get props => [
        id,
        name,
        filePath,
        extension,
        sizeInBytes,
        duration,
        importedAt,
        title,
        transcription,
        isProcessed,
      ];
}
