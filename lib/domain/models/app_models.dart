/// Core domain models for VERNACAI.
///
/// Kept free of UI and storage framework imports so future SQLite and
/// offline AI backends can share these contracts directly.
library;

/// Navigation destinations exposed by the responsive shell.
enum VernacSection {
  dashboard,
  textTranslator,
  voiceTranslator,
  worksheets,
  flashcards,
  lessonLibrary,
  translationHistory,
  settings,
}

extension VernacSectionMeta on VernacSection {
  String get label {
    return switch (this) {
      VernacSection.dashboard => 'Dashboard',
      VernacSection.textTranslator => 'Text Translator',
      VernacSection.voiceTranslator => 'Voice Translator',
      VernacSection.worksheets => 'Worksheets',
      VernacSection.flashcards => 'Flashcards',
      VernacSection.lessonLibrary => 'Lesson Library',
      VernacSection.translationHistory => 'Translation History',
      VernacSection.settings => 'Settings',
    };
  }

  String get shortLabel {
    return switch (this) {
      VernacSection.dashboard => 'Home',
      VernacSection.textTranslator => 'Translate',
      VernacSection.voiceTranslator => 'Voice',
      VernacSection.worksheets => 'Sheets',
      VernacSection.flashcards => 'Cards',
      VernacSection.lessonLibrary => 'Lessons',
      VernacSection.translationHistory => 'History',
      VernacSection.settings => 'Settings',
    };
  }
}

/// Supported translation direction in the classroom UI.
class LanguagePair {
  const LanguagePair({
    required this.sourceCode,
    required this.sourceName,
    required this.sourceScript,
    required this.targetCode,
    required this.targetName,
    required this.targetScript,
  });

  final String sourceCode;
  final String sourceName;
  final String sourceScript;
  final String targetCode;
  final String targetName;
  final String targetScript;

  String get displayLabel => '$sourceName → $targetName ($targetScript)';

  static const LanguagePair hindiToSantali = LanguagePair(
    sourceCode: 'hi',
    sourceName: 'Hindi',
    sourceScript: 'Devanagari',
    targetCode: 'sat',
    targetName: 'Santali',
    targetScript: 'Ol Chiki',
  );

  static const LanguagePair santaliToHindi = LanguagePair(
    sourceCode: 'sat',
    sourceName: 'Santali',
    sourceScript: 'Ol Chiki',
    targetCode: 'hi',
    targetName: 'Hindi',
    targetScript: 'Devanagari',
  );

  LanguagePair get swapped => LanguagePair(
        sourceCode: targetCode,
        sourceName: targetName,
        sourceScript: targetScript,
        targetCode: sourceCode,
        targetName: sourceName,
        targetScript: sourceScript,
      );

  @override
  bool operator ==(Object other) {
    return other is LanguagePair &&
        other.sourceCode == sourceCode &&
        other.targetCode == targetCode;
  }

  @override
  int get hashCode => Object.hash(sourceCode, targetCode);
}

/// Availability status for any translation or AI-backed output.
enum ContentStatus {
  /// Verified translation produced by a loaded offline model or curated pack.
  verified,

  /// Placeholder shown until the offline AI model or verified dictionary is attached.
  pendingModel,

  /// Saved by the user as a draft awaiting verification.
  draft,
}

/// A saved translation record prepared for SQLite storage.
class TranslationRecord {
  const TranslationRecord({
    required this.id,
    required this.sourceText,
    required this.targetText,
    required this.pair,
    required this.timestamp,
    required this.status,
    required this.isSaved,
    this.isSampleData = false,
    this.inputMode = 'Text',
    this.notes,
  });

  final String id;
  final String sourceText;

  /// Null when no verified Santali translation is available yet.
  final String? targetText;
  final LanguagePair pair;
  final DateTime timestamp;
  final ContentStatus status;
  final bool isSaved;
  final bool isSampleData;
  final String inputMode;
  final String? notes;

  TranslationRecord copyWith({
    String? id,
    String? sourceText,
    String? targetText,
    LanguagePair? pair,
    DateTime? timestamp,
    ContentStatus? status,
    bool? isSaved,
    bool? isSampleData,
    String? inputMode,
    String? notes,
  }) {
    return TranslationRecord(
      id: id ?? this.id,
      sourceText: sourceText ?? this.sourceText,
      targetText: targetText ?? this.targetText,
      pair: pair ?? this.pair,
      timestamp: timestamp ?? this.timestamp,
      status: status ?? this.status,
      isSaved: isSaved ?? this.isSaved,
      isSampleData: isSampleData ?? this.isSampleData,
      inputMode: inputMode ?? this.inputMode,
      notes: notes ?? this.notes,
    );
  }
}

/// Recent activity item rendered on the dashboard.
class ActivityItem {
  const ActivityItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timestampLabel,
    required this.section,
    required this.isSampleData,
  });

  final String id;
  final String title;
  final String subtitle;
  final String timestampLabel;
  final VernacSection section;
  final bool isSampleData;
}

/// Dashboard translation statistics snapshot.
class TranslationStats {
  const TranslationStats({
    required this.totalDrafts,
    required this.savedItems,
    required this.worksheetsCreated,
    required this.flashcardsReady,
    required this.verifiedModelLoaded,
  });

  final int totalDrafts;
  final int savedItems;
  final int worksheetsCreated;
  final int flashcardsReady;
  final bool verifiedModelLoaded;
}

/// Bilingual flashcard item.
///
/// [santaliOlChiki] intentionally remains nullable until a verified
/// Santali dictionary pack is imported via [DatabaseService].
class FlashcardItem {
  const FlashcardItem({
    required this.id,
    required this.category,
    required this.hindiWord,
    required this.hindiTransliteration,
    required this.englishMeaning,
    required this.illustrationKey,
    this.santaliOlChiki,
    this.audioAssetPath,
    this.isSampleData = true,
  });

  final String id;
  final String category;
  final String hindiWord;
  final String hindiTransliteration;
  final String englishMeaning;
  final String illustrationKey;

  /// Verified Ol Chiki script term; null when awaiting dictionary import.
  final String? santaliOlChiki;

  /// Future local TTS/recorded audio file path.
  final String? audioAssetPath;
  final bool isSampleData;
}

/// Worksheet selection options and bilingual preview model.
class WorksheetItem {
  const WorksheetItem({
    required this.promptNumber,
    required this.hindiPrompt,
    required this.englishHint,
    this.santaliPrompt,
  });

  final int promptNumber;
  final String hindiPrompt;
  final String englishHint;

  /// Null until offline translation or verified curriculum pack is loaded.
  final String? santaliPrompt;
}

class WorksheetDraft {
  const WorksheetDraft({
    required this.id,
    required this.className,
    required this.subject,
    required this.topic,
    required this.items,
    required this.createdAt,
    required this.isSaved,
    this.isSampleData = true,
  });

  final String id;
  final String className;
  final String subject;
  final String topic;
  final List<WorksheetItem> items;
  final DateTime createdAt;
  final bool isSaved;
  final bool isSampleData;
}

/// Structured classroom lesson pack metadata.
class LessonItem {
  const LessonItem({
    required this.id,
    required this.title,
    required this.classLevel,
    required this.subject,
    required this.description,
    required this.estimatedMinutes,
    required this.moduleTags,
    required this.isOfflinePackDownloaded,
    required this.isSampleData,
  });

  final String id;
  final String title;
  final String classLevel;
  final String subject;
  final String description;
  final int estimatedMinutes;
  final List<String> moduleTags;
  final bool isOfflinePackDownloaded;
  final bool isSampleData;
}

/// Application settings stored in local preferences / SQLite in future phases.
class AppSettings {
  const AppSettings({
    required this.offlineModeEnabled,
    required this.showSampleDataLabels,
    required this.largeClassroomText,
    required this.autoSaveDrafts,
    required this.teacherDisplayName,
    required this.schoolName,
  });

  final bool offlineModeEnabled;
  final bool showSampleDataLabels;
  final bool largeClassroomText;
  final bool autoSaveDrafts;
  final String teacherDisplayName;
  final String schoolName;

  AppSettings copyWith({
    bool? offlineModeEnabled,
    bool? showSampleDataLabels,
    bool? largeClassroomText,
    bool? autoSaveDrafts,
    String? teacherDisplayName,
    String? schoolName,
  }) {
    return AppSettings(
      offlineModeEnabled: offlineModeEnabled ?? this.offlineModeEnabled,
      showSampleDataLabels: showSampleDataLabels ?? this.showSampleDataLabels,
      largeClassroomText: largeClassroomText ?? this.largeClassroomText,
      autoSaveDrafts: autoSaveDrafts ?? this.autoSaveDrafts,
      teacherDisplayName: teacherDisplayName ?? this.teacherDisplayName,
      schoolName: schoolName ?? this.schoolName,
    );
  }
}
