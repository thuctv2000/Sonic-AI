import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../core/error/failures.dart';
import '../../domain/services/speech_service.dart';

@LazySingleton(as: SpeechService)
class SpeechServiceImpl implements SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isInitialized = false;
  bool _isCurrentlyListening = false;

  @override
  Future<Either<Failure, bool>> initialize({
    SpeechStatusCallback? onStatus,
    SpeechErrorCallback? onError,
  }) async {
    try {
      final available = await _speech.initialize(
        onStatus: (status) {
          onStatus?.call(status);
        },
        onError: (error) {
          onError?.call(error.errorMsg);
        },
      );

      _isInitialized = available;
      return Right(available);
    } catch (e) {
      return Left(RecordingFailure('Failed to initialize speech: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> startListening({
    required SpeechResultCallback onResult,
    String? localeId,
    Duration? listenFor,
    Duration? pauseFor,
  }) async {
    if (!_isInitialized) {
      return const Left(RecordingFailure('Speech service not initialized'));
    }

    try {
      _isCurrentlyListening = true;

      await _speech.listen(
        onResult: (result) {
          onResult(result.recognizedWords, result.finalResult);
        },
        localeId: localeId ?? 'vi_VN',
        listenFor: listenFor ?? const Duration(seconds: 30),
        pauseFor: pauseFor ?? const Duration(seconds: 5),
        // ignore: deprecated_member_use
        partialResults: true,
        // ignore: deprecated_member_use
        cancelOnError: false,
        // ignore: deprecated_member_use
        listenMode: stt.ListenMode.dictation,
      );

      return const Right(null);
    } catch (e) {
      _isCurrentlyListening = false;
      return Left(RecordingFailure('Failed to start listening: $e'));
    }
  }

  @override
  Future<void> stopListening() async {
    _isCurrentlyListening = false;
    await _speech.stop();
  }

  @override
  bool get isListening => _isCurrentlyListening && _speech.isListening;

  @override
  bool get isAvailable => _isInitialized;

  @override
  Future<List<String>> getAvailableLocales() async {
    if (!_isInitialized) return [];

    try {
      final locales = await _speech.locales();
      return locales.map((l) => l.localeId).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  void dispose() {
    _speech.stop();
    _isCurrentlyListening = false;
  }
}
