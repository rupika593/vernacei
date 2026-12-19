import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vernacai/app/vernacai_app.dart';
import 'package:vernacai/data/repositories/vernacai_repository.dart';
import 'package:vernacai/data/services/database_service.dart';
import 'package:vernacai/data/services/sample_data_source.dart';
import 'package:vernacai/data/services/speech_service.dart';
import 'package:vernacai/data/services/translation_service.dart';
import 'package:vernacai/data/services/worksheet_service.dart';
import 'package:vernacai/ui/state/app_view_model.dart';

AppViewModel _createTestViewModel() {
  final repository = VernacRepository(
    databaseService: InMemoryPreviewDatabaseService(
      initialTranslations: SampleDataSource.sampleHistory,
      initialFlashcards: SampleDataSource.sampleFlashcards,
      initialLessons: SampleDataSource.sampleLessons,
      initialSettings: SampleDataSource.defaultSettings,
    ),
    translationService: const PendingOfflineTranslationService(),
    speechService: const PendingSpeechService(),
    worksheetExportService: const PendingWorksheetExportService(),
  );
  return AppViewModel(repository: repository);
}

void main() {
  testWidgets('Renders VERNACAI dashboard on desktop and navigates modules',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final viewModel = _createTestViewModel();
    await tester.pumpWidget(VernacAiApp(viewModel: viewModel));
    await tester.pumpAndSettle();

    expect(find.text('Translation Statistics'), findsOneWidget);
    expect(find.text('Classroom Modules'), findsOneWidget);

    await tester.tap(find.text('Text Translator').first);
    await tester.pumpAndSettle();
    expect(find.text('Hindi Input'), findsOneWidget);

    await tester.tap(find.text('Voice Translator').first);
    await tester.pumpAndSettle();
    expect(find.text('Recognized Hindi Text'), findsOneWidget);

    await tester.tap(find.text('Flashcards').first);
    await tester.pumpAndSettle();
    expect(find.text('पानी'), findsAtLeastNWidgets(1));
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('पुस्तक'), findsAtLeastNWidgets(1));

    await tester.tap(find.text('Worksheets').first);
    await tester.pumpAndSettle();
    expect(find.text('Bilingual Classroom Worksheet Preview'), findsOneWidget);

    await tester.tap(find.text('Lesson Library').first);
    await tester.pumpAndSettle();
    expect(find.text('Morning Classroom Greetings'), findsOneWidget);

    await tester.tap(find.text('Translation History').first);
    await tester.pumpAndSettle();
    expect(find.text('Saved only'), findsOneWidget);

    await tester.tap(find.text('Settings').first);
    await tester.pumpAndSettle();
    expect(find.text('Backend Service Integration Status'), findsOneWidget);
  });

  testWidgets('Adapts cleanly to tablet viewport without overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(834, 1194);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final viewModel = _createTestViewModel();
    await tester.pumpWidget(VernacAiApp(viewModel: viewModel));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('Classroom Modules'), findsOneWidget);
  });

  testWidgets('Adapts cleanly to mobile viewport without crashing',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final viewModel = _createTestViewModel();
    await tester.pumpWidget(VernacAiApp(viewModel: viewModel));
    await tester.pumpAndSettle();

    expect(find.text('Translation Statistics'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
