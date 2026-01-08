import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/recording.dart';
import '../../repositories/recording_repository.dart';

@lazySingleton
class SaveRecording implements UseCase<Recording, SaveRecordingParams> {
  final RecordingRepository repository;

  SaveRecording(this.repository);

  @override
  Future<Either<Failure, Recording>> call(SaveRecordingParams params) async {
    return repository.saveRecording(params.recording);
  }
}

class SaveRecordingParams extends Equatable {
  final Recording recording;

  const SaveRecordingParams({required this.recording});

  @override
  List<Object?> get props => [recording];
}
