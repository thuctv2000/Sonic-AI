import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/recording.dart';
import '../../repositories/recording_repository.dart';

@lazySingleton
class UpdateRecording implements UseCase<Recording, UpdateRecordingParams> {
  final RecordingRepository repository;

  UpdateRecording(this.repository);

  @override
  Future<Either<Failure, Recording>> call(UpdateRecordingParams params) async {
    return repository.updateRecording(params.recording);
  }
}

class UpdateRecordingParams extends Equatable {
  final Recording recording;

  const UpdateRecordingParams({required this.recording});

  @override
  List<Object?> get props => [recording];
}
