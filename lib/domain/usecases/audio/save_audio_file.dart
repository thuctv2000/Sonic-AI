import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/audio_file.dart';
import '../../repositories/audio_file_repository.dart';

@lazySingleton
class SaveAudioFile implements UseCase<AudioFile, SaveAudioFileParams> {
  final AudioFileRepository repository;

  SaveAudioFile(this.repository);

  @override
  Future<Either<Failure, AudioFile>> call(SaveAudioFileParams params) async {
    return repository.saveAudioFile(params.audioFile);
  }
}

class SaveAudioFileParams extends Equatable {
  final AudioFile audioFile;

  const SaveAudioFileParams({required this.audioFile});

  @override
  List<Object?> get props => [audioFile];
}
