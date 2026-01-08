import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';

/// Callback for speech recognition results
typedef SpeechResultCallback = void Function(String words, bool isFinal);

/// Callback for speech status changes
typedef SpeechStatusCallback = void Function(String status);

/// Callback for speech errors
typedef SpeechErrorCallback = void Function(String error);

/// Abstract interface for speech-to-text service
/// This follows Clean Architecture - domain layer defines the contract
abstract class SpeechService {
  /// Initialize the speech recognition service
  Future<Either<Failure, bool>> initialize({
    SpeechStatusCallback? onStatus,
    SpeechErrorCallback? onError,
  });

  /// Start listening for speech
  Future<Either<Failure, void>> startListening({
    required SpeechResultCallback onResult,
    String? localeId,
    Duration? listenFor,
    Duration? pauseFor,
  });

  /// Stop listening
  Future<void> stopListening();

  /// Check if currently listening
  bool get isListening;

  /// Check if speech recognition is available
  bool get isAvailable;

  /// Get available locales
  Future<List<String>> getAvailableLocales();

  /// Dispose resources
  void dispose();
}
