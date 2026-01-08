import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:file_picker/file_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:uuid/uuid.dart';
import 'package:path/path.dart' as p;

import '../../core/error/failures.dart';
import '../../domain/entities/audio_file.dart';
import '../../domain/repositories/audio_file_repository.dart';

@LazySingleton(as: AudioFileRepository)
class AudioFileRepositoryImpl implements AudioFileRepository {
  final List<AudioFile> _audioFiles = [];
  final AudioPlayer _audioPlayer = AudioPlayer();
  final Uuid _uuid = const Uuid();

  @override
  Future<Either<Failure, AudioFile?>> pickAudioFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        return const Right(null);
      }

      final file = result.files.first;
      final filePath = file.path;

      if (filePath == null) {
        return const Left(CacheFailure('Could not get file path'));
      }

      // Get file info
      final fileInfo = File(filePath);
      final fileSize = await fileInfo.length();
      final fileName = file.name;
      final extension = p.extension(fileName).replaceFirst('.', '').toUpperCase();

      // Get audio duration
      Duration duration = Duration.zero;
      try {
        await _audioPlayer.setFilePath(filePath);
        duration = _audioPlayer.duration ?? Duration.zero;
      } catch (e) {
        // If we can't get duration, use zero
        duration = Duration.zero;
      }

      final audioFile = AudioFile(
        id: _uuid.v4(),
        name: fileName,
        filePath: filePath,
        extension: extension,
        sizeInBytes: fileSize,
        duration: duration,
        importedAt: DateTime.now(),
      );

      return Right(audioFile);
    } catch (e) {
      return Left(CacheFailure('Failed to pick audio file: $e'));
    }
  }

  @override
  Future<Either<Failure, List<AudioFile>>> getImportedAudioFiles() async {
    try {
      return Right(List.from(_audioFiles));
    } catch (e) {
      return Left(CacheFailure('Failed to get audio files: $e'));
    }
  }

  @override
  Future<Either<Failure, AudioFile>> getAudioFileById(String id) async {
    try {
      final audioFile = _audioFiles.firstWhere(
        (f) => f.id == id,
        orElse: () => throw Exception('Audio file not found'),
      );
      return Right(audioFile);
    } catch (e) {
      return Left(CacheFailure('Failed to get audio file: $e'));
    }
  }

  @override
  Future<Either<Failure, AudioFile>> saveAudioFile(AudioFile audioFile) async {
    try {
      _audioFiles.add(audioFile);
      return Right(audioFile);
    } catch (e) {
      return Left(CacheFailure('Failed to save audio file: $e'));
    }
  }

  @override
  Future<Either<Failure, AudioFile>> updateAudioFile(AudioFile audioFile) async {
    try {
      final index = _audioFiles.indexWhere((f) => f.id == audioFile.id);
      if (index == -1) {
        return const Left(CacheFailure('Audio file not found'));
      }
      _audioFiles[index] = audioFile;
      return Right(audioFile);
    } catch (e) {
      return Left(CacheFailure('Failed to update audio file: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAudioFile(String id) async {
    try {
      _audioFiles.removeWhere((f) => f.id == id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to delete audio file: $e'));
    }
  }

  @override
  Future<Either<Failure, Duration>> getAudioDuration(String filePath) async {
    try {
      await _audioPlayer.setFilePath(filePath);
      final duration = _audioPlayer.duration ?? Duration.zero;
      return Right(duration);
    } catch (e) {
      return Left(CacheFailure('Failed to get audio duration: $e'));
    }
  }
}
