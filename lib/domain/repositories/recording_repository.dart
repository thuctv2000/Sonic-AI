import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/recording.dart';

/// Repository interface for recording operations
/// Domain layer - defines the contract
abstract class RecordingRepository {
  /// Get all recordings
  Future<Either<Failure, List<Recording>>> getRecordings();

  /// Get a recording by id
  Future<Either<Failure, Recording>> getRecordingById(String id);

  /// Save a new recording
  Future<Either<Failure, Recording>> saveRecording(Recording recording);

  /// Update an existing recording
  Future<Either<Failure, Recording>> updateRecording(Recording recording);

  /// Delete a recording
  Future<Either<Failure, void>> deleteRecording(String id);

  /// Search recordings by query
  Future<Either<Failure, List<Recording>>> searchRecordings(String query);

  /// Filter recordings by emotion
  Future<Either<Failure, List<Recording>>> filterByEmotion(String emotion);
}
