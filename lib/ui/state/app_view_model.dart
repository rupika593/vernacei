import 'package:material_ui/material_ui.dart';

import '../../data/repositories/vernacai_repository.dart';
import '../../data/services/sample_data_source.dart';
import '../../data/services/translation_service.dart';
import '../../domain/models/app_models.dart';

/// Central UI state manager for VERNACAI.
///
/// Uses Flutter's built-in [ChangeNotifier] so the app stays dependency-light
/// while preserving clean MVVM boundaries ready for SQLite and offline AI.
class AppViewModel extends ChangeNotifier {
  AppViewModel({required this._repository})
      : _settings = SampleDataSource.defaultSettings {
    _hydratePreviewData();
  }

  final VernacRepository _repository;

  // Navigation & Global State
  VernacSection _selectedSection = VernacSection.dashboard;
  VernacSection get selectedSection => _selectedSection;

  LanguagePair _languagePair = LanguagePair.hindiToSantali;
  LanguagePair get languagePair => _languagePair;

  AppSettings _settings;
  AppSettings get settings => _settings;

  bool get isOfflineMode => _settings.offlineModeEnabled;
  bool get isTranslationModelLoaded =>
      _repository.translationService.isModelLoaded;
  String get translationEngineLabel =>
      _repository.translationService.engineLabel;
  bool get isSttReady => _repository.speechService.isSttReady;
  bool get isTtsReady => _repository.speechService.isTtsReady;
  bool get isExportAvailable =>
      _repository.worksheetExportService.isExportAvailable;

  // Hydrated Data
  List<TranslationRecord> _history = const <TranslationRecord>[];
  List<TranslationRecord> get history => _history;

  List<FlashcardItem> _flashcards = const <FlashcardItem>[];
  List<FlashcardItem> get flashcards => _flashcards;

  List<LessonItem> _lessons = const <LessonItem>[];
  List<LessonItem> get lessons => _lessons;

  List<WorksheetDraft> _savedWorksheets = const <WorksheetDraft>[];
  List<WorksheetDraft> get savedWorksheets => _savedWorksheets;

  List<ActivityItem> get recentActivity =>
      SampleDataSource.sampleRecentActivity;

  TranslationStats get stats => TranslationStats(
        totalDrafts: _history.length,
        savedItems: _history.where((item) => item.isSaved).length,
        worksheetsCreated: _savedWorksheets.length,
        flashcardsReady: _flashcards.length,
        verifiedModelLoaded: isTranslationModelLoaded,
      );

  // Text Translator State
  String _translatorInput = '';
  String get translatorInput => _translatorInput;

  TranslationResult? _lastTranslationResult;
  TranslationResult? get lastTranslationResult => _lastTranslationResult;

  bool _isTranslating = false;
  bool get isTranslating => _isTranslating;

  // Voice Translator State
  bool _isRecordingPreview = false;
  bool get isRecordingPreview => _isRecordingPreview;

  String _voiceStatusMessage =
      'Ready to connect an offline Speech-to-Text engine (e.g., Whisper or Vosk).';
  String get voiceStatusMessage => _voiceStatusMessage;

  String _recognizedHindiText = '';
  String get recognizedHindiText => _recognizedHindiText;

  // Worksheet Generator State
  String _selectedClass = SampleDataSource.classes[2];
  String get selectedClass => _selectedClass;

  String _selectedSubject = SampleDataSource.subjects[2];
  String get selectedSubject => _selectedSubject;

  String _selectedTopic = SampleDataSource.topicsBySubject['Environmental Studies']!.first;
  String get selectedTopic => _selectedTopic;

  List<String> get availableTopics =>
      SampleDataSource.topicsBySubject[_selectedSubject] ?? const <String>[];

  List<WorksheetItem> get previewWorksheetItems =>
      SampleDataSource.buildPreviewWorksheetItems(
        subject: _selectedSubject,
        topic: _selectedTopic,
      );

  // Flashcards State
  int _flashcardIndex = 0;
  int get flashcardIndex => _flashcardIndex;

  bool _showFlashcardBackHint = false;
  bool get showFlashcardBackHint => _showFlashcardBackHint;

  FlashcardItem? get currentFlashcard {
    if (_flashcards.isEmpty) return null;
    final safeIndex = _flashcardIndex.clamp(0, _flashcards.length - 1);
    return _flashcards[safeIndex];
  }

  // History & Lesson filters
  String _historyQuery = '';
  String get historyQuery => _historyQuery;

  bool _savedOnlyFilter = false;
  bool get savedOnlyFilter => _savedOnlyFilter;

  String _lessonSubjectFilter = 'All Subjects';
  String get lessonSubjectFilter => _lessonSubjectFilter;

  List<TranslationRecord> get filteredHistory {
    final q = _historyQuery.trim().toLowerCase();
    return _history.where((record) {
      if (_savedOnlyFilter && !record.isSaved) return false;
      if (q.isEmpty) return true;
      return record.sourceText.toLowerCase().contains(q) ||
          (record.targetText?.toLowerCase().contains(q) ?? false) ||
          record.inputMode.toLowerCase().contains(q) ||
          record.pair.displayLabel.toLowerCase().contains(q);
    }).toList();
  }

  List<LessonItem> get filteredLessons {
    if (_lessonSubjectFilter == 'All Subjects') return _lessons;
    return _lessons
        .where((lesson) => lesson.subject == _lessonSubjectFilter)
        .toList();
  }

  Future<void> _hydratePreviewData() async {
    final results = await Future.wait<Object>(<Future<Object>>[
      _repository.getTranslations(),
      _repository.getFlashcards(),
      _repository.getLessons(),
      _repository.getSavedWorksheets(),
      _repository.loadSettings(),
    ]);
    _history = results[0] as List<TranslationRecord>;
    _flashcards = results[1] as List<FlashcardItem>;
    _lessons = results[2] as List<LessonItem>;
    _savedWorksheets = results[3] as List<WorksheetDraft>;
    _settings = results[4] as AppSettings;
    notifyListeners();
  }

  void selectSection(VernacSection section) {
    if (_selectedSection == section) return;
    _selectedSection = section;
    notifyListeners();
  }

  void swapLanguagePair() {
    _languagePair = _languagePair.swapped;
    _lastTranslationResult = null;
    notifyListeners();
  }

  void setLanguagePair(LanguagePair pair) {
    if (_languagePair == pair) return;
    _languagePair = pair;
    _lastTranslationResult = null;
    notifyListeners();
  }

  Future<void> toggleOfflineMode(bool value) async {
    _settings = _settings.copyWith(offlineModeEnabled: value);
    await _repository.saveSettings(_settings);
    notifyListeners();
  }

  Future<void> updateSettings(AppSettings updated) async {
    _settings = updated;
    await _repository.saveSettings(_settings);
    notifyListeners();
  }

  // Text Translator Actions
  void updateTranslatorInput(String text) {
    _translatorInput = text;
    notifyListeners();
  }

  Future<TranslationResult?> translateCurrentInput() async {
    final trimmed = _translatorInput.trim();
    if (trimmed.isEmpty) return null;

    _isTranslating = true;
    notifyListeners();

    try {
      final result = await _repository.requestTranslation(
        text: trimmed,
        pair: _languagePair,
      );
      _lastTranslationResult = result;

      if (_settings.autoSaveDrafts) {
        final draft = TranslationRecord(
          id: 'tr-${DateTime.now().microsecondsSinceEpoch}',
          sourceText: trimmed,
          targetText: result.translatedText,
          pair: _languagePair,
          timestamp: DateTime.now(),
          status: result.status,
          isSaved: false,
          isSampleData: false,
          inputMode: 'Text',
          notes: result.status == ContentStatus.pendingModel
              ? 'Submitted in UI preview — awaiting offline model.'
              : null,
        );
        await _repository.saveTranslation(draft);
        _history = await _repository.getTranslations();
      }
      return result;
    } finally {
      _isTranslating = false;
      notifyListeners();
    }
  }

  Future<String> saveCurrentTranslationDraft() async {
    final trimmed = _translatorInput.trim();
    if (trimmed.isEmpty) {
      return 'Enter Hindi text before saving a draft.';
    }
    final record = TranslationRecord(
      id: 'tr-saved-${DateTime.now().microsecondsSinceEpoch}',
      sourceText: trimmed,
      targetText: _lastTranslationResult?.translatedText,
      pair: _languagePair,
      timestamp: DateTime.now(),
      status: _lastTranslationResult?.status ?? ContentStatus.draft,
      isSaved: true,
      isSampleData: false,
      inputMode: 'Text',
      notes: 'Saved locally (in-memory preview) for future Santali translation.',
    );
    await _repository.saveTranslation(record);
    _history = await _repository.getTranslations();
    notifyListeners();
    return 'Saved to Translation History as a draft awaiting verified translation.';
  }

  Future<String> speakText({
    required String text,
    required String languageCode,
  }) async {
    final status = await _repository.speak(text, languageCode);
    return status.message;
  }

  // Voice Translator Actions
  Future<String> toggleVoiceCapture() async {
    if (_isRecordingPreview) {
      await _repository.stopListening();
      _isRecordingPreview = false;
      _voiceStatusMessage =
          'Listening stopped. Connect SpeechService to capture live Hindi audio.';
      notifyListeners();
      return _voiceStatusMessage;
    }

    final status = await _repository.startListening(_languagePair.sourceCode);
    if (!status.isAvailable) {
      _isRecordingPreview = false;
      _voiceStatusMessage = status.message;
      notifyListeners();
      return status.message;
    }

    _isRecordingPreview = true;
    _voiceStatusMessage = 'Listening...';
    notifyListeners();
    return status.message;
  }

  void setRecognizedHindiTextForPreview(String value) {
    _recognizedHindiText = value;
    notifyListeners();
  }

  // Worksheet Actions
  void selectClass(String value) {
    _selectedClass = value;
    notifyListeners();
  }

  void selectSubject(String value) {
    _selectedSubject = value;
    final topics = availableTopics;
    if (topics.isNotEmpty) {
      _selectedTopic = topics.first;
    }
    notifyListeners();
  }

  void selectTopic(String value) {
    _selectedTopic = value;
    notifyListeners();
  }

  WorksheetDraft buildCurrentWorksheetDraft() {
    return WorksheetDraft(
      id: 'ws-${DateTime.now().microsecondsSinceEpoch}',
      className: _selectedClass,
      subject: _selectedSubject,
      topic: _selectedTopic,
      items: previewWorksheetItems,
      createdAt: DateTime.now(),
      isSaved: true,
      isSampleData: true,
    );
  }

  Future<String> saveCurrentWorksheet() async {
    final draft = buildCurrentWorksheetDraft();
    await _repository.saveWorksheet(draft);
    _savedWorksheets = await _repository.getSavedWorksheets();
    notifyListeners();
    return 'Worksheet layout saved in preview workspace ($_selectedClass · $_selectedSubject).';
  }

  Future<String> exportCurrentWorksheet(String format) async {
    return _repository.exportWorksheet(
      buildCurrentWorksheetDraft(),
      format: format,
    );
  }

  // Flashcards Actions
  void nextFlashcard() {
    if (_flashcards.isEmpty) return;
    _flashcardIndex = (_flashcardIndex + 1) % _flashcards.length;
    _showFlashcardBackHint = false;
    notifyListeners();
  }

  void previousFlashcard() {
    if (_flashcards.isEmpty) return;
    _flashcardIndex =
        (_flashcardIndex - 1 + _flashcards.length) % _flashcards.length;
    _showFlashcardBackHint = false;
    notifyListeners();
  }

  void selectFlashcard(int index) {
    if (index < 0 || index >= _flashcards.length) return;
    _flashcardIndex = index;
    _showFlashcardBackHint = false;
    notifyListeners();
  }

  void toggleFlashcardHint() {
    _showFlashcardBackHint = !_showFlashcardBackHint;
    notifyListeners();
  }

  // History & Lesson Filters
  void updateHistoryQuery(String value) {
    _historyQuery = value;
    notifyListeners();
  }

  void toggleSavedOnlyFilter(bool value) {
    _savedOnlyFilter = value;
    notifyListeners();
  }

  Future<void> toggleSaveRecord(String id) async {
    final index = _history.indexWhere((item) => item.id == id);
    if (index < 0) return;
    final updated = _history[index].copyWith(isSaved: !_history[index].isSaved);
    await _repository.saveTranslation(updated);
    _history = await _repository.getTranslations();
    notifyListeners();
  }

  Future<void> deleteRecord(String id) async {
    await _repository.deleteTranslation(id);
    _history = await _repository.getTranslations();
    notifyListeners();
  }

  void selectLessonSubject(String subject) {
    _lessonSubjectFilter = subject;
    notifyListeners();
  }
}
