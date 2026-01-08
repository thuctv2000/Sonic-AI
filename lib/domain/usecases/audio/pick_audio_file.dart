import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/audio_file.dart';
import '../../repositories/audio_file_repository.dart';

@lazySingleton
class PickAudioFile implements UseCase<AudioFile?, NoParams> {
  final AudioFileRepository repository;

  PickAudioFile(this.repository);

  @override
  Future<Either<Failure, AudioFile?>> call(NoParams params) async {
    return repository.pickAudioFile();
  }
}
