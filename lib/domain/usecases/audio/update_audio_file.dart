import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/audio_file.dart';
import '../../repositories/audio_file_repository.dart';

@lazySingleton
class UpdateAudioFile implements UseCase<AudioFile, UpdateAudioFileParams> {
  final AudioFileRepository repository;

  UpdateAudioFile(this.repository);

  @override
  Future<Either<Failure, AudioFile>> call(UpdateAudioFileParams params) async {
    return repository.updateAudioFile(params.audioFile);
  }
}

class UpdateAudioFileParams extends Equatable {
  final AudioFile audioFile;

  const UpdateAudioFileParams({required this.audioFile});

  @override
  List<Object?> get props => [audioFile];
}
