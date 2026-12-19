import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_models.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/metric_card.dart';
import '../../core/widgets/module_card.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/surface_card.dart';
import '../../core/widgets/vernacai_logo.dart';
import '../../state/app_view_model.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key, required this.viewModel});

  final AppViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final stats = viewModel.stats;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _HeroBanner(viewModel: viewModel),
              const SizedBox(height: 22),
              _LanguageAndOfflineStrip(viewModel: viewModel),
              const SizedBox(height: 24),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      'Translation Statistics',
                      style: textTheme.titleLarge,
                    ),
                  ),
                  if (viewModel.settings.showSampleDataLabels)
                    const StatusBadge(
                      label: 'Includes Sample Data',
                      tone: BadgeTone.neutral,
                      dense: true,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 880
                      ? 4
                      : constraints.maxWidth >= 560
                          ? 2
                          : 1;
                  return GridView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      mainAxisExtent: 172,
                    ),
                    children: <Widget>[
                      MetricCard(
                        label: 'Drafts Logged',
                        value: '${stats.totalDrafts}',
                        caption: 'In local preview history',
                        icon: Icons.edit_note_rounded,
                        iconBackground: VernacColors.primarySoft,
                        iconColor: VernacColors.primary,
                      ),
                      MetricCard(
                        label: 'Saved Items',
                        value: '${stats.savedItems}',
                        caption: 'Bookmarked for classroom use',
                        icon: Icons.bookmark_rounded,
                        iconBackground: VernacColors.cyanSoft,
                        iconColor: VernacColors.info,
                      ),
                      MetricCard(
                        label: 'Worksheets',
                        value: '${stats.worksheetsCreated}',
                        caption: 'Drafts saved this session',
                        icon: Icons.description_rounded,
                        iconBackground: VernacColors.successSoft,
                        iconColor: VernacColors.success,
                      ),
                      MetricCard(
                        label: 'Flashcards',
                        value: '${stats.flashcardsReady}',
                        caption: stats.verifiedModelLoaded
                            ? 'Verified Santali pack loaded'
                            : 'Templates · Ol Chiki pending',
                        icon: Icons.style_rounded,
                        iconBackground: VernacColors.warningSoft,
                        iconColor: VernacColors.warning,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 28),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 940;
                  final modulesSection = _ModulesGrid(viewModel: viewModel);
                  final activitySection = _RecentActivityCard(viewModel: viewModel);

                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(flex: 7, child: modulesSection),
                        const SizedBox(width: 20),
                        Expanded(flex: 4, child: activitySection),
                      ],
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      modulesSection,
                      const SizedBox(height: 22),
                      activitySection,
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.viewModel});

  final AppViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(VernacRadii.xl),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            VernacColors.navy,
            VernacColors.primaryDark,
            VernacColors.primary,
          ],
        ),
        boxShadow: VernacColors.elevatedShadow,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 680;
          final intro = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const VernacAiLogo(darkSurface: true),
              const SizedBox(height: 18),
              Text(
                'Welcome back, ${viewModel.settings.teacherDisplayName}',
                style: TextStyle(
                  fontSize: compact ? 22 : 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.4,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Breaking Language Barriers. Empowering Every Classroom. '
                'Prepare bilingual Hindi–Santali learning tools with an offline-first architecture.',
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.5,
                  color: Color(0xFFD9EEF2),
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: <Widget>[
                  FilledButton.icon(
                    onPressed: () =>
                        viewModel.selectSection(VernacSection.textTranslator),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: VernacColors.navy,
                    ),
                    icon: const Icon(Icons.translate_rounded, size: 18),
                    label: const Text('Open Text Translator'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () =>
                        viewModel.selectSection(VernacSection.worksheets),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0x80FFFFFF)),
                    ),
                    icon: const Icon(Icons.description_outlined, size: 18),
                    label: const Text('Build Worksheet'),
                  ),
                ],
              ),
            ],
          );

          final readinessPanel = Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Row(
                  children: <Widget>[
                    Icon(
                      Icons.verified_user_outlined,
                      color: VernacColors.cyanSoft,
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Honest Preview Mode',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _ReadinessRow(
                  label: 'UI Shell & Navigation',
                  ready: true,
                ),
                const SizedBox(height: 6),
                _ReadinessRow(
                  label: 'SQLite Service Interface',
                  ready: true,
                ),
                const SizedBox(height: 6),
                _ReadinessRow(
                  label: 'Santali Offline AI Model',
                  ready: viewModel.isTranslationModelLoaded,
                ),
                const SizedBox(height: 6),
                _ReadinessRow(
                  label: 'STT / TTS Audio Engine',
                  ready: viewModel.isSttReady && viewModel.isTtsReady,
                ),
              ],
            ),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                intro,
                const SizedBox(height: 20),
                readinessPanel,
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(flex: 7, child: intro),
              const SizedBox(width: 28),
              Expanded(flex: 4, child: readinessPanel),
            ],
          );
        },
      ),
    );
  }
}

class _ReadinessRow extends StatelessWidget {
  const _ReadinessRow({required this.label, required this.ready});

  final String label;
  final bool ready;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Icon(
          ready ? Icons.check_circle_rounded : Icons.schedule_rounded,
          color: ready ? VernacColors.cyanSoft : const Color(0xFFFDE68A),
          size: 16,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFFE7F5F7),
              fontSize: 12.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _LanguageAndOfflineStrip extends StatelessWidget {
  const _LanguageAndOfflineStrip({required this.viewModel});

  final AppViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final pair = viewModel.languagePair;

    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 680;
          final languageSelector = Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              _LanguagePill(
                title: pair.sourceName,
                script: pair.sourceScript,
                icon: Icons.language_rounded,
              ),
              IconButton.filledTonal(
                tooltip: 'Swap language direction',
                onPressed: viewModel.swapLanguagePair,
                style: IconButton.styleFrom(
                  backgroundColor: VernacColors.primarySoft,
                  foregroundColor: VernacColors.primaryDark,
                ),
                icon: const Icon(Icons.swap_horiz_rounded),
              ),
              _LanguagePill(
                title: pair.targetName,
                script: pair.targetScript,
                icon: Icons.translate_rounded,
                highlight: true,
              ),
            ],
          );

          final offlineSwitch = Row(
            mainAxisSize: compact ? MainAxisSize.max : MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: viewModel.isOfflineMode
                      ? VernacColors.primary
                      : VernacColors.success,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                fit: compact ? FlexFit.tight : FlexFit.loose,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      viewModel.isOfflineMode
                          ? 'Offline Mode Active'
                          : 'Online Mode Enabled',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                        color: VernacColors.navy,
                      ),
                    ),
                    Text(
                      viewModel.isOfflineMode
                          ? 'Local-first classroom workflow'
                          : 'Cloud sync slot (not connected)',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: VernacColors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Switch(
                value: viewModel.isOfflineMode,
                onChanged: viewModel.toggleOfflineMode,
                activeThumbColor: VernacColors.primary,
              ),
            ],
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                languageSelector,
                const SizedBox(height: 14),
                const Divider(),
                const SizedBox(height: 10),
                offlineSwitch,
              ],
            );
          }

          return Row(
            children: <Widget>[
              Expanded(child: languageSelector),
              const SizedBox(width: 16),
              offlineSwitch,
            ],
          );
        },
      ),
    );
  }
}

class _LanguagePill extends StatelessWidget {
  const _LanguagePill({
    required this.title,
    required this.script,
    required this.icon,
    this.highlight = false,
  });

  final String title;
  final String script;
  final IconData icon;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: highlight ? VernacColors.primarySoft : VernacColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: highlight ? const Color(0xFFB5DEE2) : VernacColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            icon,
            size: 18,
            color: highlight ? VernacColors.primary : VernacColors.slate,
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                  color: VernacColors.navy,
                ),
              ),
              Text(
                script,
                style: const TextStyle(
                  fontSize: 11,
                  color: VernacColors.mutedText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ModulesGrid extends StatelessWidget {
  const _ModulesGrid({required this.viewModel});

  final AppViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('Classroom Modules', style: textTheme.titleLarge),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth >= 600 ? 2 : 1;
            return GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 236,
              ),
              children: <Widget>[
                ModuleCard(
                  title: 'Text Translator',
                  description:
                      'Translate Hindi lessons and classroom notices into Santali (Ol Chiki) once the offline model is connected.',
                  icon: Icons.translate_rounded,
                  badgeLabel: 'Model Pending',
                  badgeTone: BadgeTone.warning,
                  accentColor: VernacColors.primary,
                  onTap: () =>
                      viewModel.selectSection(VernacSection.textTranslator),
                ),
                ModuleCard(
                  title: 'Voice Translator',
                  description:
                      'Spoken Hindi classroom capture interface with audio playback controls ready for offline STT/TTS.',
                  icon: Icons.mic_rounded,
                  badgeLabel: 'STT Pending',
                  badgeTone: BadgeTone.warning,
                  accentColor: VernacColors.info,
                  onTap: () =>
                      viewModel.selectSection(VernacSection.voiceTranslator),
                ),
                ModuleCard(
                  title: 'Worksheet Generator',
                  description:
                      'Select class, subject, and topic to preview structured bilingual worksheets with save & export actions.',
                  icon: Icons.description_rounded,
                  badgeLabel: 'UI Ready',
                  badgeTone: BadgeTone.success,
                  accentColor: VernacColors.success,
                  onTap: () =>
                      viewModel.selectSection(VernacSection.worksheets),
                ),
                ModuleCard(
                  title: 'Flashcards',
                  description:
                      'Interactive vocabulary deck pairing Hindi terms with reserved Ol Chiki slots and visual icons.',
                  icon: Icons.style_rounded,
                  badgeLabel: 'Sample Deck',
                  badgeTone: BadgeTone.primary,
                  accentColor: VernacColors.primaryDark,
                  onTap: () =>
                      viewModel.selectSection(VernacSection.flashcards),
                ),
                ModuleCard(
                  title: 'Lesson Library',
                  description:
                      'Browse structured primary-school lesson packs organized by subject, class level, and classroom tags.',
                  icon: Icons.menu_book_rounded,
                  badgeLabel: '6 Samples',
                  badgeTone: BadgeTone.info,
                  accentColor: const Color(0xFF0E7490),
                  onTap: () =>
                      viewModel.selectSection(VernacSection.lessonLibrary),
                ),
                ModuleCard(
                  title: 'Translation History',
                  description:
                      'Search, bookmark, and manage saved translation drafts queued for future SQLite synchronization.',
                  icon: Icons.history_rounded,
                  badgeLabel: 'Local Preview',
                  badgeTone: BadgeTone.neutral,
                  accentColor: VernacColors.slate,
                  onTap: () =>
                      viewModel.selectSection(VernacSection.translationHistory),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _RecentActivityCard extends StatelessWidget {
  const _RecentActivityCard({required this.viewModel});

  final AppViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final items = viewModel.recentActivity;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text('Recent Activity', style: textTheme.titleLarge),
            ),
            if (viewModel.settings.showSampleDataLabels)
              const StatusBadge(
                label: 'Sample',
                tone: BadgeTone.warning,
                dense: true,
              ),
          ],
        ),
        const SizedBox(height: 12),
        SurfaceCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: <Widget>[
              for (int i = 0; i < items.length; i++) ...<Widget>[
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => viewModel.selectSection(items[i].section),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 10,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: VernacColors.primarySoft,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            switch (items[i].section) {
                              VernacSection.textTranslator =>
                                Icons.translate_rounded,
                              VernacSection.worksheets =>
                                Icons.description_rounded,
                              VernacSection.flashcards => Icons.style_rounded,
                              _ => Icons.history_rounded,
                            },
                            color: VernacColors.primary,
                            size: 19,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                items[i].title,
                                style: textTheme.titleSmall?.copyWith(
                                  color: VernacColors.navy,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                items[i].subtitle,
                                style: textTheme.bodySmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                items[i].timestampLabel,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: VernacColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: VernacColors.mutedText,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
                if (i < items.length - 1) const Divider(height: 8),
              ],
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () =>
                      viewModel.selectSection(VernacSection.translationHistory),
                  icon: const Icon(Icons.history_rounded, size: 17),
                  label: const Text('View Translation History'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
