import '../../domain/models/app_models.dart';

/// Result returned by a translation backend.
///
/// Explicitly distinguishes between a verified translation and a pending
/// model state so the UI never fabricates Santali text.
class TranslationResult {
  const TranslationResult({
    required this.sourceText,
    required this.pair,
    required this.status,
    required this.engineName,
    required this.message,
    this.translatedText,
  });

  final String sourceText;
  final LanguagePair pair;
  final ContentStatus status;
  final String engineName;
  final String message;
  final String? translatedText;
}

/// Abstract interface for future offline AI translation models
/// (e.g., ONNX Runtime / quantized NLLB-200 / IndicTrans2 / verified dictionary).
abstract interface class TranslationService {
  bool get isModelLoaded;
  String get engineLabel;
  Future<TranslationResult> translate({
    required String text,
    required LanguagePair pair,
  });
}

/// Honest frontend placeholder service that never invents Santali translations.
class PendingOfflineTranslationService implements TranslationService {
  const PendingOfflineTranslationService();

  @override
  bool get isModelLoaded => false;

  @override
  String get engineLabel => 'Offline AI Model (Not Loaded)';

  @override
  Future<TranslationResult> translate({
    required String text,
    required LanguagePair pair,
  }) async {
    return TranslationResult(
      sourceText: text.trim(),
      pair: pair,
      status: ContentStatus.pendingModel,
      engineName: engineLabel,
      message:
          'No offline ${pair.targetName} (${pair.targetScript}) translation model is connected yet. '
          'Connect a verified model in TranslationService to generate real translations.',
    );
  }
}
