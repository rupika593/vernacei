import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

@JS('SpeechSynthesisUtterance')
extension type _SpeechSynthesisUtterance._(JSObject _) implements JSObject {
  external factory _SpeechSynthesisUtterance(String text);
  external set lang(String value);
  external set rate(double value);
  external set voice(_SpeechSynthesisVoice? value);
}

extension type _SpeechSynthesisVoice._(JSObject _) implements JSObject {
  external String get lang;
  external String get name;
}

extension type _SpeechSynthesis._(JSObject _) implements JSObject {
  external void cancel();
  external void speak(_SpeechSynthesisUtterance utterance);
  external JSArray<_SpeechSynthesisVoice> getVoices();
  external set onvoiceschanged(JSFunction? handler);
}

_SpeechSynthesis? _getSynthesis() {
  final key = 'speechSynthesis'.toJS;
  if (!globalContext.hasProperty(key).toDart) {
    return null;
  }
  final raw = globalContext.getProperty<JSAny?>(key);
  if (raw == null) {
    return null;
  }
  return raw as _SpeechSynthesis;
}

bool isWebSpeechSupported() => _getSynthesis() != null;

Future<List<_SpeechSynthesisVoice>> _loadVoices(
  _SpeechSynthesis synthesis,
) async {
  final initial = synthesis.getVoices().toDart;
  if (initial.isNotEmpty) {
    return initial;
  }

  final completer = Completer<List<_SpeechSynthesisVoice>>();
  Timer? timeout;

  void finish() {
    timeout?.cancel();
    synthesis.onvoiceschanged = null;
    if (!completer.isCompleted) {
      completer.complete(synthesis.getVoices().toDart);
    }
  }

  // Wait briefly for Chrome/Edge to populate voices asynchronously on first click.
  synthesis.onvoiceschanged = finish.toJS;
  timeout = Timer(const Duration(milliseconds: 800), finish);

  return completer.future;
}

Future<({bool isAvailable, String message})> speakWithBrowser({
  required String text,
  String lang = 'hi-IN',
}) async {
  final synthesis = _getSynthesis();
  if (synthesis == null) {
    return (
      isAvailable: false,
      message: 'This browser does not support text-to-speech playback.',
    );
  }

  try {
    // Stop any overlapping audio before starting a new utterance.
    synthesis.cancel();

    final voices = await _loadVoices(synthesis);
    final prefix = lang.toLowerCase().split('-').first;

    _SpeechSynthesisVoice? matchedVoice;
    for (final voice in voices) {
      if (voice.lang.toLowerCase().startsWith(prefix)) {
        matchedVoice = voice;
        break;
      }
    }

    final utterance = _SpeechSynthesisUtterance(text);
    utterance.lang = lang;
    utterance.rate = 0.95;
    if (matchedVoice != null) {
      utterance.voice = matchedVoice;
    }

    synthesis.speak(utterance);

    if (matchedVoice != null) {
      return (
        isAvailable: true,
        message: 'Playing audio (${matchedVoice.name}).',
      );
    }
    return (
      isAvailable: true,
      message: 'Playing audio using browser default voice ($lang).',
    );
  } catch (_) {
    return (
      isAvailable: false,
      message: 'Unable to start browser text-to-speech playback.',
    );
  }
}

void stopWebSpeech() {
  _getSynthesis()?.cancel();
}
