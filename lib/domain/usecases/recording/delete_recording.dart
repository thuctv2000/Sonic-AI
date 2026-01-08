import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../repositories/recording_repository.dart';

@lazySingleton
class DeleteRecording implements UseCase<void, DeleteRecordingParams> {
  final RecordingRepository repository;

  DeleteRecording(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteRecordingParams params) async {
    return repository.deleteRecording(params.id);
  }
}

class DeleteRecordingParams extends Equatable {
  final String id;

  const DeleteRecordingParams({required this.id});

  @override
  List<Object?> get props => [id];
}
