import 'web_speech_stub.dart'
    if (dart.library.js_interop) 'web_speech_web.dart' as web_speech;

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

/// Speech adapter using browser Web Speech API on Web and honest stubs on
/// platforms awaiting local TTS/STT engines.
class PendingSpeechService implements SpeechService {
  const PendingSpeechService();

  @override
  bool get isSttReady => false;

  @override
  bool get isTtsReady => web_speech.isWebSpeechSupported();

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
    String languageCode = 'hi-IN',
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return const SpeechAdapterStatus(
        isAvailable: false,
        message: 'Please enter a Hindi sentence to play audio.',
      );
    }

    final normalized = languageCode.trim().toLowerCase();
    if (normalized.startsWith('sat')) {
      return const SpeechAdapterStatus(
        isAvailable: false,
        message:
            'Santali audio playback requires a verified Santali voice pack or recorded audio.',
      );
    }

    final resolvedLang = normalized == 'hi' ? 'hi-IN' : languageCode;
    final result = await web_speech.speakWithBrowser(
      text: trimmed,
      lang: resolvedLang,
    );
    return SpeechAdapterStatus(
      isAvailable: result.isAvailable,
      message: result.message,
    );
  }

  @override
  Future<void> stopSpeaking() async {
    web_speech.stopWebSpeech();
  }
}
