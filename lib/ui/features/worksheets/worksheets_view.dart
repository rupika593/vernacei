import 'package:material_ui/material_ui.dart';

import '../../../data/services/sample_data_source.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/surface_card.dart';
import '../../state/app_view_model.dart';

class WorksheetsView extends StatelessWidget {
  const WorksheetsView({super.key, required this.viewModel});

  final AppViewModel viewModel;

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final items = viewModel.previewWorksheetItems;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SectionHeader(
                title: 'Worksheet Generator',
                subtitle:
                    'Configure class, subject, and topic to preview printable bilingual worksheets ready for offline export.',
                trailing: Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: <Widget>[
                    OutlinedButton.icon(
                      onPressed: () async {
                        final msg = await viewModel.exportCurrentWorksheet('PDF');
                        if (!context.mounted) return;
                        _showSnack(context, msg);
                      },
                      icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                      label: const Text('Export PDF'),
                    ),
                    FilledButton.icon(
                      onPressed: () async {
                        final msg = await viewModel.saveCurrentWorksheet();
                        if (!context.mounted) return;
                        _showSnack(context, msg);
                      },
                      icon: const Icon(Icons.save_outlined, size: 18),
                      label: const Text('Save Worksheet'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SurfaceCard(
                padding: const EdgeInsets.all(20),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 720;
                    final classField = _LabeledDropdown(
                      label: 'Class',
                      value: viewModel.selectedClass,
                      options: SampleDataSource.classes,
                      onChanged: (value) {
                        if (value != null) viewModel.selectClass(value);
                      },
                    );
                    final subjectField = _LabeledDropdown(
                      label: 'Subject',
                      value: viewModel.selectedSubject,
                      options: SampleDataSource.subjects,
                      onChanged: (value) {
                        if (value != null) viewModel.selectSubject(value);
                      },
                    );
                    final topicField = _LabeledDropdown(
                      label: 'Topic',
                      value: viewModel.selectedTopic,
                      options: viewModel.availableTopics,
                      onChanged: (value) {
                        if (value != null) viewModel.selectTopic(value);
                      },
                    );

                    if (wide) {
                      return Row(
                        children: <Widget>[
                          Expanded(child: classField),
                          const SizedBox(width: 16),
                          Expanded(child: subjectField),
                          const SizedBox(width: 16),
                          Expanded(child: topicField),
                        ],
                      );
                    }

                    return Column(
                      children: <Widget>[
                        classField,
                        const SizedBox(height: 12),
                        subjectField,
                        const SizedBox(height: 12),
                        topicField,
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 22),
              // Bilingual printable preview sheet
              SurfaceCard(
                padding: const EdgeInsets.all(28),
                borderColor: const Color(0xFFBED8DC),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        const Icon(
                          Icons.school_rounded,
                          color: VernacColors.primary,
                          size: 24,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Bilingual Classroom Worksheet Preview',
                            style: textTheme.headlineSmall,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const StatusBadge(
                          label: 'Sample Layout',
                          tone: BadgeTone.warning,
                          dense: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: <Widget>[
                        StatusBadge(
                          label: viewModel.selectedClass,
                          tone: BadgeTone.primary,
                          dense: true,
                        ),
                        StatusBadge(
                          label: viewModel.selectedSubject,
                          tone: BadgeTone.info,
                          dense: true,
                        ),
                        StatusBadge(
                          label: viewModel.selectedTopic,
                          tone: BadgeTone.neutral,
                          dense: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 16),
                    // Student header line
                    Wrap(
                      spacing: 24,
                      runSpacing: 10,
                      children: const <Widget>[
                        Text(
                          'Student Name: ______________________',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: VernacColors.slate,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'Date: ______________',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: VernacColors.slate,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'Roll No.: ________',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: VernacColors.slate,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    for (final item in items) ...<Widget>[
                      Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: VernacColors.background,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: VernacColors.border),
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final sideBySide = constraints.maxWidth >= 640;
                            final hindiSide = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'Q${item.promptNumber}. Hindi (Devanagari)',
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: VernacColors.primary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.hindiPrompt,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w600,
                                    color: VernacColors.navy,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.englishHint,
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            );

                            final santaliSide = Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: VernacColors.border),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  const Text(
                                    'Santali (Ol Chiki)',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: VernacColors.info,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.santaliPrompt ??
                                        '[Reserved for verified Santali translation]',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontStyle: FontStyle.italic,
                                      color: VernacColors.mutedText,
                                    ),
                                  ),
                                ],
                              ),
                            );

                            final answerBox = Container(
                              height: 36,
                              margin: const EdgeInsets.only(top: 12),
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: VernacColors.border,
                                    width: 1.4,
                                  ),
                                ),
                              ),
                              alignment: Alignment.bottomLeft,
                              padding: const EdgeInsets.only(bottom: 4),
                              child: const Text(
                                'Answer space',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: VernacColors.mutedText,
                                ),
                              ),
                            );

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                if (sideBySide)
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Expanded(child: hindiSide),
                                      const SizedBox(width: 16),
                                      Expanded(child: santaliSide),
                                    ],
                                  )
                                else ...<Widget>[
                                  hindiSide,
                                  const SizedBox(height: 10),
                                  santaliSide,
                                ],
                                answerBox,
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          'Saved worksheets this session: ${viewModel.savedWorksheets.length}',
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          children: <Widget>[
                            OutlinedButton.icon(
                              onPressed: () async {
                                final msg = await viewModel
                                    .exportCurrentWorksheet('Printable Layout');
                                if (!context.mounted) return;
                                _showSnack(context, msg);
                              },
                              icon: const Icon(Icons.print_outlined, size: 17),
                              label: const Text('Print Preview'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () async {
                                final msg =
                                    await viewModel.exportCurrentWorksheet('DOCX');
                                if (!context.mounted) return;
                                _showSnack(context, msg);
                              },
                              icon: const Icon(
                                Icons.file_download_outlined,
                                size: 17,
                              ),
                              label: const Text('Export DOCX'),
                            ),
                          ],
                        ),
                      ],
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

class _LabeledDropdown extends StatelessWidget {
  const _LabeledDropdown({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: VernacColors.navy,
              ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          items: options
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
