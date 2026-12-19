import '../../domain/models/app_models.dart';
import '../services/database_service.dart';
import '../services/speech_service.dart';
import '../services/translation_service.dart';
import '../services/worksheet_service.dart';

/// Coordinates data services for the VERNACAI UI layer.
///
/// Swap the injected service implementations in `main.dart` to connect SQLite,
/// offline AI translation models, speech engines, and PDF export later.
class VernacRepository {
  const VernacRepository({
    required this.databaseService,
    required this.translationService,
    required this.speechService,
    required this.worksheetExportService,
  });

  final DatabaseService databaseService;
  final TranslationService translationService;
  final SpeechService speechService;
  final WorksheetExportService worksheetExportService;

  Future<List<TranslationRecord>> getTranslations() {
    return databaseService.getTranslations();
  }

  Future<void> saveTranslation(TranslationRecord record) {
    return databaseService.saveTranslation(record);
  }

  Future<void> deleteTranslation(String id) {
    return databaseService.deleteTranslation(id);
  }

  Future<TranslationResult> requestTranslation({
    required String text,
    required LanguagePair pair,
  }) {
    return translationService.translate(text: text, pair: pair);
  }

  Future<List<FlashcardItem>> getFlashcards() {
    return databaseService.getFlashcards();
  }

  Future<List<LessonItem>> getLessons() {
    return databaseService.getLessons();
  }

  Future<List<WorksheetDraft>> getSavedWorksheets() {
    return databaseService.getSavedWorksheets();
  }

  Future<void> saveWorksheet(WorksheetDraft draft) {
    return databaseService.saveWorksheet(draft);
  }

  Future<String> exportWorksheet(
    WorksheetDraft draft, {
    required String format,
  }) {
    return worksheetExportService.exportWorksheet(draft, format: format);
  }

  Future<SpeechAdapterStatus> startListening(String languageCode) {
    return speechService.startListening(languageCode: languageCode);
  }

  Future<void> stopListening() => speechService.stopListening();

  Future<SpeechAdapterStatus> speak(String text, String languageCode) {
    return speechService.speak(text: text, languageCode: languageCode);
  }

  Future<AppSettings> loadSettings() => databaseService.loadSettings();

  Future<void> saveSettings(AppSettings settings) {
    return databaseService.saveSettings(settings);
  }
}
