import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../services/speech_service.dart';

@lazySingleton
class StartSpeechRecognition implements UseCase<void, StartSpeechParams> {
  final SpeechService speechService;

  StartSpeechRecognition(this.speechService);

  @override
  Future<Either<Failure, void>> call(StartSpeechParams params) async {
    return speechService.startListening(
      onResult: params.onResult,
      localeId: params.localeId,
      listenFor: params.listenFor,
      pauseFor: params.pauseFor,
    );
  }
}

class StartSpeechParams {
  final SpeechResultCallback onResult;
  final String? localeId;
  final Duration? listenFor;
  final Duration? pauseFor;

  const StartSpeechParams({
    required this.onResult,
    this.localeId,
    this.listenFor,
    this.pauseFor,
  });
}
