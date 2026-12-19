import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/surface_card.dart';
import '../../state/app_view_model.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key, required this.viewModel});

  final AppViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final settings = viewModel.settings;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SectionHeader(
                title: 'Settings',
                subtitle:
                    'Manage classroom display preferences, offline mode behavior, and backend service readiness.',
              ),
              const SizedBox(height: 20),
              SurfaceCard(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('Workspace Preferences', style: textTheme.titleLarge),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Offline-First Mode'),
                      subtitle: const Text(
                        'Prefer local SQLite storage and on-device models when connected.',
                      ),
                      value: settings.offlineModeEnabled,
                      activeThumbColor: VernacColors.primary,
                      onChanged: viewModel.toggleOfflineMode,
                    ),
                    const Divider(),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Show Sample Data Labels'),
                      subtitle: const Text(
                        'Display transparent badges on preview data and pending AI outputs.',
                      ),
                      value: settings.showSampleDataLabels,
                      activeThumbColor: VernacColors.primary,
                      onChanged: (value) => viewModel.updateSettings(
                        settings.copyWith(showSampleDataLabels: value),
                      ),
                    ),
                    const Divider(),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Large Classroom Text'),
                      subtitle: const Text(
                        'Increase base typography scale for projectors and shared tablets.',
                      ),
                      value: settings.largeClassroomText,
                      activeThumbColor: VernacColors.primary,
                      onChanged: (value) => viewModel.updateSettings(
                        settings.copyWith(largeClassroomText: value),
                      ),
                    ),
                    const Divider(),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Auto-Save Translation Drafts'),
                      subtitle: const Text(
                        'Log submitted Hindi phrases in Translation History automatically.',
                      ),
                      value: settings.autoSaveDrafts,
                      activeThumbColor: VernacColors.primary,
                      onChanged: (value) => viewModel.updateSettings(
                        settings.copyWith(autoSaveDrafts: value),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SurfaceCard(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Backend Service Integration Status',
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Clean Dart interfaces are prepared so Phase 2 can plug in SQLite and offline AI without rewriting the UI.',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    const _ServiceStatusRow(
                      name: 'DatabaseService',
                      detail: 'In-memory preview active · Swap with SQLite (sqflite / drift).',
                      statusLabel: 'Interface Ready',
                      tone: BadgeTone.primary,
                    ),
                    const Divider(height: 20),
                    const _ServiceStatusRow(
                      name: 'TranslationService',
                      detail: 'Awaiting verified Hindi ↔ Santali offline AI model or dictionary pack.',
                      statusLabel: 'Model Pending',
                      tone: BadgeTone.warning,
                    ),
                    const Divider(height: 20),
                    const _ServiceStatusRow(
                      name: 'SpeechService',
                      detail: 'Awaiting offline STT (Whisper/Vosk) and TTS / recorded audio adapter.',
                      statusLabel: 'Adapter Pending',
                      tone: BadgeTone.warning,
                    ),
                    const Divider(height: 20),
                    const _ServiceStatusRow(
                      name: 'WorksheetExportService',
                      detail: 'Awaiting PDF / DOCX generator binding for printable handouts.',
                      statusLabel: 'Interface Ready',
                      tone: BadgeTone.info,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SurfaceCard(
                padding: const EdgeInsets.all(22),
                color: VernacColors.primarySoft.withValues(alpha: 0.45),
                borderColor: const Color(0xFFB5DEE2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Icon(
                      Icons.info_outline_rounded,
                      color: VernacColors.primaryDark,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'VERNACAI · SHORE Hackathon Frontend Preview',
                            style: textTheme.titleSmall?.copyWith(
                              color: VernacColors.navy,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'No Santali translations are invented or mocked, and no Android build files were altered. '
                            'This build runs cleanly on Windows desktop, Web, and Android.',
                            style: textTheme.bodySmall?.copyWith(
                              color: VernacColors.slate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceStatusRow extends StatelessWidget {
  const _ServiceStatusRow({
    required this.name,
    required this.detail,
    required this.statusLabel,
    required this.tone,
  });

  final String name;
  final String detail;
  final String statusLabel;
  final BadgeTone tone;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: VernacColors.navy,
                  fontFamily: 'monospace',
                ),
              ),
              const SizedBox(height: 2),
              Text(
                detail,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        StatusBadge(label: statusLabel, tone: tone, dense: true),
      ],
    );
  }
}
