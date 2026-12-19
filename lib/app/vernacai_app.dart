import 'package:material_ui/material_ui.dart';

import '../domain/models/app_models.dart';
import '../ui/core/layout/responsive_shell.dart';
import '../ui/core/theme/app_theme.dart';
import '../ui/features/dashboard/dashboard_view.dart';
import '../ui/features/flashcards/flashcards_view.dart';
import '../ui/features/history/translation_history_view.dart';
import '../ui/features/lesson_library/lesson_library_view.dart';
import '../ui/features/settings/settings_view.dart';
import '../ui/features/text_translator/text_translator_view.dart';
import '../ui/features/voice_translator/voice_translator_view.dart';
import '../ui/features/worksheets/worksheets_view.dart';
import '../ui/state/app_view_model.dart';

class VernacAiApp extends StatelessWidget {
  const VernacAiApp({super.key, required this.viewModel});

  final AppViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        return MaterialApp(
          title: 'VERNACAI — Breaking Language Barriers',
          debugShowCheckedModeBanner: false,
          theme: VernacTheme.buildLightTheme(
            largeClassroomText: viewModel.settings.largeClassroomText,
          ),
          home: ResponsiveShell(
            viewModel: viewModel,
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: KeyedSubtree(
                key: ValueKey<VernacSection>(viewModel.selectedSection),
                child: _buildCurrentView(viewModel.selectedSection),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCurrentView(VernacSection section) {
    return switch (section) {
      VernacSection.dashboard => DashboardView(viewModel: viewModel),
      VernacSection.textTranslator => TextTranslatorView(viewModel: viewModel),
      VernacSection.voiceTranslator => VoiceTranslatorView(viewModel: viewModel),
      VernacSection.worksheets => WorksheetsView(viewModel: viewModel),
      VernacSection.flashcards => FlashcardsView(viewModel: viewModel),
      VernacSection.lessonLibrary => LessonLibraryView(viewModel: viewModel),
      VernacSection.translationHistory =>
        TranslationHistoryView(viewModel: viewModel),
      VernacSection.settings => SettingsView(viewModel: viewModel),
    };
  }
}
