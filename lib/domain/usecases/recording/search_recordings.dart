import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/recording.dart';
import '../../repositories/recording_repository.dart';

@lazySingleton
class SearchRecordings implements UseCase<List<Recording>, SearchRecordingsParams> {
  final RecordingRepository repository;

  SearchRecordings(this.repository);

  @override
  Future<Either<Failure, List<Recording>>> call(SearchRecordingsParams params) async {
    return repository.searchRecordings(params.query);
  }
}

class SearchRecordingsParams extends Equatable {
  final String query;

  const SearchRecordingsParams({required this.query});

  @override
  List<Object?> get props => [query];
}
