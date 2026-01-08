import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/audio_file.dart';

abstract class AudioFileRepository {
  /// Pick an audio file from device storage
  Future<Either<Failure, AudioFile?>> pickAudioFile();

  /// Get all imported audio files
  Future<Either<Failure, List<AudioFile>>> getImportedAudioFiles();

  /// Get audio file by id
  Future<Either<Failure, AudioFile>> getAudioFileById(String id);

  /// Save imported audio file
  Future<Either<Failure, AudioFile>> saveAudioFile(AudioFile audioFile);

  /// Update audio file (title, transcription, etc.)
  Future<Either<Failure, AudioFile>> updateAudioFile(AudioFile audioFile);

  /// Delete audio file
  Future<Either<Failure, void>> deleteAudioFile(String id);

  /// Get audio file duration
  Future<Either<Failure, Duration>> getAudioDuration(String filePath);
}
