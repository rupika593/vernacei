/// Status returned by speech-to-text and text-to-speech adapters.
class SpeechAdapterStatus {
  const SpeechAdapterStatus({
    required this.isAvailable,
    required this.message,
  });

  final bool isAvailable;
  final String message;
}

/// Abstract interface for future offline speech-to-text (e.g., Whisper / Vosk)
/// and text-to-speech (e.g., Piper / recorded Santali audio pack).
abstract interface class SpeechService {
  bool get isSttReady;
  bool get isTtsReady;
  Future<SpeechAdapterStatus> startListening({required String languageCode});
  Future<void> stopListening();
  Future<SpeechAdapterStatus> speak({
    required String text,
    required String languageCode,
  });
  Future<void> stopSpeaking();
}

/// Honest preview stub for speech features prior to Phase 2 audio integration.
class PendingSpeechService implements SpeechService {
  const PendingSpeechService();

  @override
  bool get isSttReady => false;

  @override
  bool get isTtsReady => false;

  @override
  Future<SpeechAdapterStatus> startListening({
    required String languageCode,
  }) async {
    return const SpeechAdapterStatus(
      isAvailable: false,
      message:
          'Offline speech recognition (SpeechService) is not connected in this UI preview.',
    );
  }

  @override
  Future<void> stopListening() async {}

  @override
  Future<SpeechAdapterStatus> speak({
    required String text,
    required String languageCode,
  }) async {
    return const SpeechAdapterStatus(
      isAvailable: false,
      message:
          'Audio playback (SpeechService.speak) requires a local TTS engine or verified voice pack.',
    );
  }

  @override
  Future<void> stopSpeaking() async {}
}
