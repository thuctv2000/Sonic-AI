import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/recording.dart';
import '../../repositories/recording_repository.dart';

@lazySingleton
class GetRecordingById implements UseCase<Recording, GetRecordingByIdParams> {
  final RecordingRepository repository;

  GetRecordingById(this.repository);

  @override
  Future<Either<Failure, Recording>> call(GetRecordingByIdParams params) async {
    return repository.getRecordingById(params.id);
  }
}

class GetRecordingByIdParams extends Equatable {
  final String id;

  const GetRecordingByIdParams({required this.id});

  @override
  List<Object?> get props => [id];
}
