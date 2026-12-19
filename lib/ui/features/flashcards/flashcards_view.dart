import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_models.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/surface_card.dart';
import '../../state/app_view_model.dart';

class FlashcardsView extends StatelessWidget {
  const FlashcardsView({super.key, required this.viewModel});

  final AppViewModel viewModel;

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final cards = viewModel.flashcards;
    final current = viewModel.currentFlashcard;
    final textTheme = Theme.of(context).textTheme;

    if (current == null) {
      return const Center(child: Text('No flashcards available yet.'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SectionHeader(
                title: 'Flashcards',
                subtitle:
                    'Visual vocabulary cards pairing Hindi words with reserved Santali (Ol Chiki) slots and audio controls.',
                trailing: StatusBadge(
                  label:
                      'Card ${viewModel.flashcardIndex + 1} of ${cards.length}',
                  icon: Icons.style_rounded,
                  tone: BadgeTone.primary,
                ),
              ),
              const SizedBox(height: 22),
              SurfaceCard(
                padding: const EdgeInsets.all(28),
                borderRadius: VernacRadii.xl,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 700;
                    final illustration = _FlashcardIllustration(item: current);
                    final details = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: <Widget>[
                            StatusBadge(
                              label: current.category,
                              tone: BadgeTone.info,
                              dense: true,
                            ),
                            if (viewModel.settings.showSampleDataLabels &&
                                current.isSampleData)
                              const StatusBadge(
                                label: 'Sample Card',
                                tone: BadgeTone.warning,
                                dense: true,
                              ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'HINDI (DEVANAGARI)',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                            color: VernacColors.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          current.hindiWord,
                          style: textTheme.displaySmall?.copyWith(
                            fontSize: 42,
                            color: VernacColors.navy,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${current.hindiTransliteration}  ·  ${current.englishMeaning}',
                          style: textTheme.titleMedium?.copyWith(
                            color: VernacColors.mutedText,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: VernacColors.background,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: VernacColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Text(
                                      'SANTALI (OL CHIKI)',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.8,
                                        color: VernacColors.info,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  StatusBadge(
                                    label: 'Pending Dictionary',
                                    tone: BadgeTone.warning,
                                    dense: true,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              if (current.santaliOlChiki != null)
                                Text(
                                  current.santaliOlChiki!,
                                  style: textTheme.headlineMedium?.copyWith(
                                    color: VernacColors.navy,
                                  ),
                                )
                              else
                                Text(
                                  'Verified Ol Chiki term not loaded yet.',
                                  style: textTheme.titleMedium?.copyWith(
                                    color: VernacColors.slate,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              const SizedBox(height: 4),
                              Text(
                                current.santaliOlChiki == null
                                    ? 'Reserved field for DatabaseService.getFlashcards() after verified Santali dictionary import.'
                                    : 'Verified curriculum entry.',
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: <Widget>[
                            FilledButton.icon(
                              onPressed: () async {
                                final msg = await viewModel.speakText(
                                  text: current.hindiWord,
                                  languageCode: 'hi',
                                );
                                if (!context.mounted) return;
                                _showSnack(context, msg);
                              },
                              icon: const Icon(Icons.volume_up_rounded, size: 19),
                              label: const Text('Play Audio'),
                            ),
                            OutlinedButton.icon(
                              onPressed: viewModel.toggleFlashcardHint,
                              icon: Icon(
                                viewModel.showFlashcardBackHint
                                    ? Icons.visibility_off_outlined
                                    : Icons.lightbulb_outline_rounded,
                                size: 18,
                              ),
                              label: Text(
                                viewModel.showFlashcardBackHint
                                    ? 'Hide Teacher Note'
                                    : 'Teacher Note',
                              ),
                            ),
                          ],
                        ),
                        if (viewModel.showFlashcardBackHint) ...<Widget>[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: VernacColors.primarySoft.withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Classroom tip: Ask students to point to or draw "${current.englishMeaning}" '
                              'while practicing pronunciation together.',
                              style: textTheme.bodySmall?.copyWith(
                                color: VernacColors.navy,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );

                    if (wide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Expanded(flex: 4, child: illustration),
                          const SizedBox(width: 28),
                          Expanded(flex: 6, child: details),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        illustration,
                        const SizedBox(height: 20),
                        details,
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),
              // Previous / Next controls
              Row(
                children: <Widget>[
                  OutlinedButton.icon(
                    onPressed: viewModel.previousFlashcard,
                    icon: const Icon(Icons.arrow_back_rounded, size: 18),
                    label: const Text('Previous'),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List<Widget>.generate(cards.length, (index) {
                      final active = index == viewModel.flashcardIndex;
                      return GestureDetector(
                        onTap: () => viewModel.selectFlashcard(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: active ? 24 : 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: active
                                ? VernacColors.primary
                                : VernacColors.border,
                            borderRadius:
                                BorderRadius.circular(VernacRadii.pill),
                          ),
                        ),
                      );
                    }),
                  ),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: viewModel.nextFlashcard,
                    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                    label: const Text('Next'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text('Deck Overview', style: textTheme.titleLarge),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: List<Widget>.generate(cards.length, (index) {
                  final card = cards[index];
                  final selected = index == viewModel.flashcardIndex;
                  return SizedBox(
                    width: 162,
                    child: SurfaceCard(
                      padding: const EdgeInsets.all(14),
                      color: selected
                          ? VernacColors.primarySoft
                          : VernacColors.surface,
                      borderColor: selected
                          ? VernacColors.primary
                          : VernacColors.border,
                      onTap: () => viewModel.selectFlashcard(index),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            card.hindiWord,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: VernacColors.navy,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            card.englishMeaning,
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FlashcardIllustration extends StatelessWidget {
  const _FlashcardIllustration({required this.item});

  final FlashcardItem item;

  @override
  Widget build(BuildContext context) {
    final (icon, bgColors, iconColor) = switch (item.illustrationKey) {
      'water' => (
          Icons.water_drop_rounded,
          const <Color>[Color(0xFFCFFAFE), Color(0xFF8BE2EE)],
          const Color(0xFF0E7490),
        ),
      'book' => (
          Icons.menu_book_rounded,
          const <Color>[Color(0xFFE0F4F6), Color(0xFFB3DFE3)],
          VernacColors.primaryDark,
        ),
      'school' => (
          Icons.school_rounded,
          const <Color>[Color(0xFFDBEAFE), Color(0xFFBFDBFE)],
          VernacColors.navy,
        ),
      'tree' => (
          Icons.park_rounded,
          const <Color>[Color(0xFFD1FAE5), Color(0xFF99E6C4)],
          VernacColors.success,
        ),
      'sun' => (
          Icons.wb_sunny_rounded,
          const <Color>[Color(0xFFFEF3C7), Color(0xFFFDE68A)],
          VernacColors.warning,
        ),
      _ => (
          Icons.family_restroom_rounded,
          const <Color>[Color(0xFFE0F4F6), Color(0xFFCCF5F7)],
          VernacColors.primary,
        ),
    };

    return AspectRatio(
      aspectRatio: 1.05,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: bgColors,
          ),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Positioned(
              top: -18,
              right: -18,
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.28),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(icon, size: 96, color: iconColor),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(VernacRadii.pill),
                  ),
                  child: Text(
                    item.englishMeaning,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: VernacColors.navy,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
