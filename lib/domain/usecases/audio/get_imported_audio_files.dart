import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/audio_file.dart';
import '../../repositories/audio_file_repository.dart';

@lazySingleton
class GetImportedAudioFiles implements UseCase<List<AudioFile>, NoParams> {
  final AudioFileRepository repository;

  GetImportedAudioFiles(this.repository);

  @override
  Future<Either<Failure, List<AudioFile>>> call(NoParams params) async {
    return repository.getImportedAudioFiles();
  }
}
