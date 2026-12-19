import 'package:material_ui/material_ui.dart';

import 'app/vernacai_app.dart';
import 'data/repositories/vernacai_repository.dart';
import 'data/services/database_service.dart';
import 'data/services/sample_data_source.dart';
import 'data/services/speech_service.dart';
import 'data/services/translation_service.dart';
import 'data/services/worksheet_service.dart';
import 'ui/state/app_view_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Phase 2 integration point: replace these preview adapters with SQLite,
  // offline AI translation, local STT/TTS, and PDF export implementations.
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

  final viewModel = AppViewModel(repository: repository);
  runApp(VernacAiApp(viewModel: viewModel));
}
