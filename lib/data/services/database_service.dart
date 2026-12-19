import '../../domain/models/app_models.dart';

/// Interface for future local SQLite persistence (`sqflite` / `drift`).
///
/// Android and desktop backends should implement this contract without
/// changing any UI or ViewModel code.
abstract interface class DatabaseService {
  Future<List<TranslationRecord>> getTranslations();
  Future<void> saveTranslation(TranslationRecord record);
  Future<void> deleteTranslation(String id);
  Future<List<FlashcardItem>> getFlashcards();
  Future<List<LessonItem>> getLessons();
  Future<List<WorksheetDraft>> getSavedWorksheets();
  Future<void> saveWorksheet(WorksheetDraft draft);
  Future<AppSettings> loadSettings();
  Future<void> saveSettings(AppSettings settings);
}

/// In-memory preview implementation used until SQLite is wired in Phase 2.
class InMemoryPreviewDatabaseService implements DatabaseService {
  InMemoryPreviewDatabaseService({
    required List<TranslationRecord> initialTranslations,
    required List<FlashcardItem> initialFlashcards,
    required List<LessonItem> initialLessons,
    required AppSettings initialSettings,
  })  : _translations = List<TranslationRecord>.of(initialTranslations),
        _flashcards = List<FlashcardItem>.of(initialFlashcards),
        _lessons = List<LessonItem>.of(initialLessons),
        _settings = initialSettings;

  final List<TranslationRecord> _translations;
  final List<FlashcardItem> _flashcards;
  final List<LessonItem> _lessons;
  final List<WorksheetDraft> _worksheets = <WorksheetDraft>[];
  AppSettings _settings;

  @override
  Future<List<TranslationRecord>> getTranslations() async {
    return List<TranslationRecord>.unmodifiable(_translations);
  }

  @override
  Future<void> saveTranslation(TranslationRecord record) async {
    final index = _translations.indexWhere((item) => item.id == record.id);
    if (index >= 0) {
      _translations[index] = record;
    } else {
      _translations.insert(0, record);
    }
  }

  @override
  Future<void> deleteTranslation(String id) async {
    _translations.removeWhere((item) => item.id == id);
  }

  @override
  Future<List<FlashcardItem>> getFlashcards() async {
    return List<FlashcardItem>.unmodifiable(_flashcards);
  }

  @override
  Future<List<LessonItem>> getLessons() async {
    return List<LessonItem>.unmodifiable(_lessons);
  }

  @override
  Future<List<WorksheetDraft>> getSavedWorksheets() async {
    return List<WorksheetDraft>.unmodifiable(_worksheets);
  }

  @override
  Future<void> saveWorksheet(WorksheetDraft draft) async {
    final index = _worksheets.indexWhere((item) => item.id == draft.id);
    if (index >= 0) {
      _worksheets[index] = draft;
    } else {
      _worksheets.insert(0, draft);
    }
  }

  @override
  Future<AppSettings> loadSettings() async => _settings;

  @override
  Future<void> saveSettings(AppSettings settings) async {
    _settings = settings;
  }
}
