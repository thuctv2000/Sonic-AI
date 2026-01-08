import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../services/speech_service.dart';

@lazySingleton
class InitializeSpeech implements UseCase<bool, InitializeSpeechParams> {
  final SpeechService speechService;

  InitializeSpeech(this.speechService);

  @override
  Future<Either<Failure, bool>> call(InitializeSpeechParams params) async {
    return speechService.initialize(
      onStatus: params.onStatus,
      onError: params.onError,
    );
  }
}

class InitializeSpeechParams {
  final SpeechStatusCallback? onStatus;
  final SpeechErrorCallback? onError;

  const InitializeSpeechParams({
    this.onStatus,
    this.onError,
  });
}
