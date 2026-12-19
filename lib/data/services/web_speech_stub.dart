/// Non-web fallback for browser Speech Synthesis.
bool isWebSpeechSupported() => false;

Future<({bool isAvailable, String message})> speakWithBrowser({
  required String text,
  String lang = 'hi-IN',
}) async {
  return (
    isAvailable: false,
    message:
        'Browser text-to-speech is only available on the web preview. '
        'A local TTS engine will be connected for native Android/desktop builds.',
  );
}

void stopWebSpeech() {}
