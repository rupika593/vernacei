import 'package:material_ui/material_ui.dart';

import '../../../data/services/sample_data_source.dart';
import '../../../domain/models/app_models.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/surface_card.dart';
import '../../state/app_view_model.dart';

class LessonLibraryView extends StatelessWidget {
  const LessonLibraryView({super.key, required this.viewModel});

  final AppViewModel viewModel;

  void _openLessonSheet(BuildContext context, LessonItem lesson) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(lesson.title),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  StatusBadge(
                    label: lesson.classLevel,
                    tone: BadgeTone.primary,
                    dense: true,
                  ),
                  StatusBadge(
                    label: lesson.subject,
                    tone: BadgeTone.info,
                    dense: true,
                  ),
                  StatusBadge(
                    label: '${lesson.estimatedMinutes} min',
                    tone: BadgeTone.neutral,
                    dense: true,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(lesson.description),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: VernacColors.background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: VernacColors.border),
                ),
                child: const Text(
                  'Sample lesson metadata only. Offline Santali lesson packs will be synced via DatabaseService in Phase 2.',
                  style: TextStyle(fontSize: 12.5, color: VernacColors.slate),
                ),
              ),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              viewModel.selectSection(VernacSection.worksheets);
            },
            child: const Text('Open Worksheets'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subjects = <String>['All Subjects', ...SampleDataSource.subjects];
    final lessons = viewModel.filteredLessons;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SectionHeader(
                title: 'Lesson Library',
                subtitle:
                    'Curated primary-classroom lesson plans structured for offline Hindi–Santali packs.',
                trailing: StatusBadge(
                  label: 'Sample Curriculum Catalog',
                  icon: Icons.menu_book_rounded,
                  tone: BadgeTone.warning,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: subjects.map((subject) {
                  final selected = viewModel.lessonSubjectFilter == subject;
                  return ChoiceChip(
                    label: Text(subject),
                    selected: selected,
                    selectedColor: VernacColors.primary,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : VernacColors.navy,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) => viewModel.selectLessonSubject(subject),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 980
                      ? 3
                      : constraints.maxWidth >= 640
                          ? 2
                          : 1;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      mainAxisExtent: 256,
                    ),
                    itemCount: lessons.length,
                    itemBuilder: (context, index) {
                      final lesson = lessons[index];
                      return SurfaceCard(
                        onTap: () => _openLessonSheet(context, lesson),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                StatusBadge(
                                  label: lesson.classLevel,
                                  tone: BadgeTone.primary,
                                  dense: true,
                                ),
                                const Spacer(),
                                Text(
                                  '${lesson.estimatedMinutes} min',
                                  style: textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Text(
                              lesson.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              lesson.subject,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: VernacColors.primary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: Text(
                                lesson.description,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: VernacColors.slate,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: lesson.moduleTags
                                  .map(
                                    (tag) => StatusBadge(
                                      label: tag,
                                      tone: BadgeTone.neutral,
                                      dense: true,
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
