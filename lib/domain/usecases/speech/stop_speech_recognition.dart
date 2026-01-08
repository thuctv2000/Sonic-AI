import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../services/speech_service.dart';

@lazySingleton
class StopSpeechRecognition implements UseCase<void, NoParams> {
  final SpeechService speechService;

  StopSpeechRecognition(this.speechService);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    await speechService.stopListening();
    return const Right(null);
  }
}
