import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../core/error/failures.dart';
import '../../domain/entities/recording.dart';
import '../../domain/repositories/recording_repository.dart';

@LazySingleton(as: RecordingRepository)
class RecordingRepositoryImpl implements RecordingRepository {
  // TODO: Replace with actual DataSource when implementing persistence
  final List<Recording> _recordings = [];

  @override
  Future<Either<Failure, List<Recording>>> getRecordings() async {
    try {
      // TODO: Fetch from local database
      return Right(List.from(_recordings));
    } catch (e) {
      return Left(CacheFailure('Failed to get recordings: $e'));
    }
  }

  @override
  Future<Either<Failure, Recording>> getRecordingById(String id) async {
    try {
      final recording = _recordings.firstWhere(
        (r) => r.id == id,
        orElse: () => throw Exception('Recording not found'),
      );
      return Right(recording);
    } catch (e) {
      return Left(CacheFailure('Failed to get recording: $e'));
    }
  }

  @override
  Future<Either<Failure, Recording>> saveRecording(Recording recording) async {
    try {
      _recordings.add(recording);
      // TODO: Save to local database
      return Right(recording);
    } catch (e) {
      return Left(CacheFailure('Failed to save recording: $e'));
    }
  }

  @override
  Future<Either<Failure, Recording>> updateRecording(Recording recording) async {
    try {
      final index = _recordings.indexWhere((r) => r.id == recording.id);
      if (index == -1) {
        return const Left(CacheFailure('Recording not found'));
      }
      _recordings[index] = recording;
      // TODO: Update in local database
      return Right(recording);
    } catch (e) {
      return Left(CacheFailure('Failed to update recording: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteRecording(String id) async {
    try {
      _recordings.removeWhere((r) => r.id == id);
      // TODO: Delete from local database
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to delete recording: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Recording>>> searchRecordings(String query) async {
    try {
      final results = _recordings.where((r) {
        final titleMatch = r.title.toLowerCase().contains(query.toLowerCase());
        final transcriptionMatch = r.transcription?.toLowerCase().contains(query.toLowerCase()) ?? false;
        return titleMatch || transcriptionMatch;
      }).toList();
      return Right(results);
    } catch (e) {
      return Left(CacheFailure('Failed to search recordings: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Recording>>> filterByEmotion(String emotion) async {
    try {
      final results = _recordings.where((r) => r.emotion == emotion).toList();
      return Right(results);
    } catch (e) {
      return Left(CacheFailure('Failed to filter recordings: $e'));
    }
  }
}
