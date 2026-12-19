import '../../domain/models/app_models.dart';

/// Clearly labelled sample data for frontend layout preview only.
///
/// INTEGRITY GUARANTEE: No Santali translations or Ol Chiki strings are
/// invented anywhere in this file. All Santali fields remain `null` until a
/// verified dictionary or offline AI model is connected.
abstract final class SampleDataSource {
  static const List<String> classes = <String>[
    'Class 1',
    'Class 2',
    'Class 3',
    'Class 4',
    'Class 5',
  ];

  static const List<String> subjects = <String>[
    'Language & Literacy',
    'Mathematics',
    'Environmental Studies',
    'Science Foundations',
  ];

  static const Map<String, List<String>> topicsBySubject =
      <String, List<String>>{
    'Language & Literacy': <String>[
      'Everyday Greetings',
      'Classroom Objects',
      'Family & Home',
    ],
    'Mathematics': <String>[
      'Counting 1 to 20',
      'Shapes Around Us',
      'Simple Addition',
    ],
    'Environmental Studies': <String>[
      'Water and Cleanliness',
      'Trees and Plants',
      'Animals in Our Village',
    ],
    'Science Foundations': <String>[
      'Day and Night',
      'Healthy Habits',
      'Air and Weather',
    ],
  };

  static List<WorksheetItem> buildPreviewWorksheetItems({
    required String subject,
    required String topic,
  }) {
    final prompts = switch (subject) {
      'Mathematics' => const <(String, String)>[
          ('एक से दस तक गिनती लिखिए।', 'Write numbers from one to ten.'),
          ('कक्षा में कितनी खिड़कियाँ हैं?', 'Count the windows in the classroom.'),
          ('पाँच और तीन मिलकर कितने होते हैं?', 'How much is five plus three?'),
          ('गोल वस्तु का एक उदाहरण लिखिए।', 'Write one example of a round object.'),
        ],
      'Environmental Studies' => const <(String, String)>[
          ('हमें स्वच्छ पानी क्यों पीना चाहिए?', 'Why should we drink clean water?'),
          ('अपने आसपास के दो पेड़ों के नाम लिखिए।', 'Name two trees near your home.'),
          ('वर्षा के जल का एक उपयोग बताइए।', 'State one use of rainwater.'),
          ('पौधों को बढ़ने के लिए क्या चाहिए?', 'What do plants need to grow?'),
        ],
      'Science Foundations' => const <(String, String)>[
          ('दिन में हमें प्रकाश कौन देता है?', 'What gives us light during the day?'),
          ('भोजन से पहले हमें क्या करना चाहिए?', 'What should we do before eating?'),
          ('हवा हमारे लिए क्यों आवश्यक है?', 'Why is air important for us?'),
          ('स्वस्थ रहने की दो अच्छी आदतें लिखिए।', 'Write two habits to stay healthy.'),
        ],
      _ => const <(String, String)>[
          ('सुबह मिलने पर आप क्या कहते हैं?', 'What do you say when greeting in the morning?'),
          ('अपनी पुस्तक और कलम का नाम बताइए।', 'Name your book and pen.'),
          ('अपने परिवार के सदस्यों के बारे में लिखिए।', 'Write about your family members.'),
          ('विद्यालय में आपका प्रिय विषय कौन-सा है?', 'Which is your favourite subject at school?'),
        ],
    };

    return List<WorksheetItem>.generate(prompts.length, (index) {
      final pair = prompts[index];
      return WorksheetItem(
        promptNumber: index + 1,
        hindiPrompt: pair.$1,
        englishHint: 'Topic: $topic · ${pair.$2}',
      );
    });
  }

  static final List<FlashcardItem> sampleFlashcards = <FlashcardItem>[
    const FlashcardItem(
      id: 'fc-water',
      category: 'Nature',
      hindiWord: 'पानी',
      hindiTransliteration: 'Paani',
      englishMeaning: 'Water',
      illustrationKey: 'water',
    ),
    const FlashcardItem(
      id: 'fc-book',
      category: 'Classroom',
      hindiWord: 'पुस्तक',
      hindiTransliteration: 'Pustak',
      englishMeaning: 'Book',
      illustrationKey: 'book',
    ),
    const FlashcardItem(
      id: 'fc-school',
      category: 'Classroom',
      hindiWord: 'विद्यालय',
      hindiTransliteration: 'Vidyalaya',
      englishMeaning: 'School',
      illustrationKey: 'school',
    ),
    const FlashcardItem(
      id: 'fc-tree',
      category: 'Nature',
      hindiWord: 'वृक्ष',
      hindiTransliteration: 'Vriksha',
      englishMeaning: 'Tree',
      illustrationKey: 'tree',
    ),
    const FlashcardItem(
      id: 'fc-sun',
      category: 'Nature',
      hindiWord: 'सूर्य',
      hindiTransliteration: 'Surya',
      englishMeaning: 'Sun',
      illustrationKey: 'sun',
    ),
    const FlashcardItem(
      id: 'fc-family',
      category: 'Home',
      hindiWord: 'परिवार',
      hindiTransliteration: 'Parivaar',
      englishMeaning: 'Family',
      illustrationKey: 'family',
    ),
  ];

  static final List<TranslationRecord> sampleHistory = <TranslationRecord>[
    TranslationRecord(
      id: 'tr-sample-1',
      sourceText: 'सुप्रभात बच्चों, अपनी पुस्तकें खोलिए।',
      targetText: null,
      pair: LanguagePair.hindiToSantali,
      timestamp: DateTime(2026, 12, 19, 10, 15),
      status: ContentStatus.pendingModel,
      isSaved: true,
      isSampleData: true,
      inputMode: 'Text',
      notes: 'Sample classroom phrase awaiting verified offline model.',
    ),
    TranslationRecord(
      id: 'tr-sample-2',
      sourceText: 'आज हम पानी के महत्व पर पढ़ेंगे।',
      targetText: null,
      pair: LanguagePair.hindiToSantali,
      timestamp: DateTime(2026, 12, 19, 9, 40),
      status: ContentStatus.pendingModel,
      isSaved: false,
      isSampleData: true,
      inputMode: 'Voice',
      notes: 'Sample voice draft placeholder — STT backend not yet connected.',
    ),
    TranslationRecord(
      id: 'tr-sample-3',
      sourceText: 'गिनती को ध्यान से पढ़िए और लिखिए।',
      targetText: null,
      pair: LanguagePair.hindiToSantali,
      timestamp: DateTime(2026, 12, 18, 15, 20),
      status: ContentStatus.draft,
      isSaved: true,
      isSampleData: true,
      inputMode: 'Text',
      notes: 'Queued for Santali dictionary verification.',
    ),
  ];

  static const List<ActivityItem> sampleRecentActivity = <ActivityItem>[
    ActivityItem(
      id: 'act-1',
      title: 'Saved Hindi draft phrase',
      subtitle: 'Text Translator · Awaiting Santali model',
      timestampLabel: 'Sample · 10:15 AM',
      section: VernacSection.textTranslator,
      isSampleData: true,
    ),
    ActivityItem(
      id: 'act-2',
      title: 'Prepared Class 3 EVS worksheet layout',
      subtitle: 'Water and Cleanliness · Bilingual slots ready',
      timestampLabel: 'Sample · 09:45 AM',
      section: VernacSection.worksheets,
      isSampleData: true,
    ),
    ActivityItem(
      id: 'act-3',
      title: 'Reviewed 6 classroom flashcard templates',
      subtitle: 'Ol Chiki field reserved for verified dictionary',
      timestampLabel: 'Sample · Yesterday',
      section: VernacSection.flashcards,
      isSampleData: true,
    ),
  ];

  static const List<LessonItem> sampleLessons = <LessonItem>[
    LessonItem(
      id: 'ls-1',
      title: 'Morning Classroom Greetings',
      classLevel: 'Class 1–2',
      subject: 'Language & Literacy',
      description:
          'Foundational welcome phrases and polite expressions structured for bilingual teacher facilitation.',
      estimatedMinutes: 20,
      moduleTags: <String>['Flashcards', 'Audio Slots'],
      isOfflinePackDownloaded: false,
      isSampleData: true,
    ),
    LessonItem(
      id: 'ls-2',
      title: 'Clean Water & Everyday Hygiene',
      classLevel: 'Class 3',
      subject: 'Environmental Studies',
      description:
          'Visual vocabulary cards paired with printable worksheet questions about safe drinking water.',
      estimatedMinutes: 30,
      moduleTags: <String>['Worksheet', 'Vocabulary'],
      isOfflinePackDownloaded: false,
      isSampleData: true,
    ),
    LessonItem(
      id: 'ls-3',
      title: 'Counting & Shapes in Nature',
      classLevel: 'Class 2–3',
      subject: 'Mathematics',
      description:
          'Guided classroom activity using leaves, pebbles, and everyday objects to practice numbers 1–20.',
      estimatedMinutes: 25,
      moduleTags: <String>['Worksheet', 'Activity'],
      isOfflinePackDownloaded: false,
      isSampleData: true,
    ),
    LessonItem(
      id: 'ls-4',
      title: 'Trees, Plants & Our Surroundings',
      classLevel: 'Class 4',
      subject: 'Environmental Studies',
      description:
          'Observation-based lesson connecting local flora with structured Hindi-to-Santali study cards.',
      estimatedMinutes: 35,
      moduleTags: <String>['Flashcards', 'Worksheet'],
      isOfflinePackDownloaded: false,
      isSampleData: true,
    ),
    LessonItem(
      id: 'ls-5',
      title: 'Day, Night & the Sun',
      classLevel: 'Class 4–5',
      subject: 'Science Foundations',
      description:
          'Introductory astronomy concept prompts prepared for mother-tongue classroom explanation.',
      estimatedMinutes: 30,
      moduleTags: <String>['Lesson Plan', 'Voice Ready'],
      isOfflinePackDownloaded: false,
      isSampleData: true,
    ),
    LessonItem(
      id: 'ls-6',
      title: 'My Family & Community',
      classLevel: 'Class 1–3',
      subject: 'Language & Literacy',
      description:
          'Conversation starters and picture prompts designed for inclusive primary classrooms.',
      estimatedMinutes: 20,
      moduleTags: <String>['Flashcards', 'Audio Slots'],
      isOfflinePackDownloaded: false,
      isSampleData: true,
    ),
  ];

  static const AppSettings defaultSettings = AppSettings(
    offlineModeEnabled: true,
    showSampleDataLabels: true,
    largeClassroomText: false,
    autoSaveDrafts: true,
    teacherDisplayName: 'Classroom Educator',
    schoolName: 'Primary School · Demo Workspace',
  );
}
