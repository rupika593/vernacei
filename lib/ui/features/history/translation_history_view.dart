import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_models.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/surface_card.dart';
import '../../state/app_view_model.dart';

class TranslationHistoryView extends StatefulWidget {
  const TranslationHistoryView({super.key, required this.viewModel});

  final AppViewModel viewModel;

  @override
  State<TranslationHistoryView> createState() => _TranslationHistoryViewState();
}

class _TranslationHistoryViewState extends State<TranslationHistoryView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController =
        TextEditingController(text: widget.viewModel.historyQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '${dt.day}/${dt.month}/${dt.year} · $hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    final records = vm.filteredHistory;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SectionHeader(
                title: 'Translation History',
                subtitle:
                    'Review saved drafts and classroom phrases stored in local preview memory (SQLite-ready via DatabaseService).',
                trailing: StatusBadge(
                  label: '${records.length} Entries',
                  icon: Icons.history_rounded,
                  tone: BadgeTone.primary,
                ),
              ),
              const SizedBox(height: 18),
              SurfaceCard(
                padding: const EdgeInsets.all(16),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                        minWidth: 240,
                        maxWidth: 420,
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: vm.updateHistoryQuery,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search_rounded, size: 20),
                          hintText: 'Search Hindi phrases or mode...',
                          isDense: true,
                        ),
                      ),
                    ),
                    FilterChip(
                      label: const Text('Saved only'),
                      selected: vm.savedOnlyFilter,
                      onSelected: vm.toggleSavedOnlyFilter,
                      selectedColor: VernacColors.primarySoft,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              if (records.isEmpty)
                SurfaceCard(
                  padding: const EdgeInsets.all(36),
                  child: Column(
                    children: <Widget>[
                      const Icon(
                        Icons.inbox_outlined,
                        size: 46,
                        color: VernacColors.mutedText,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No matching translation records',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Save a phrase from the Text Translator or clear your search filter.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                )
              else
                for (final record in records) ...<Widget>[
                  _HistoryRecordCard(
                    record: record,
                    formattedTime: _formatDate(record.timestamp),
                    showSampleLabel: vm.settings.showSampleDataLabels,
                    onToggleSave: () => vm.toggleSaveRecord(record.id),
                    onDelete: () => vm.deleteRecord(record.id),
                  ),
                  const SizedBox(height: 12),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryRecordCard extends StatelessWidget {
  const _HistoryRecordCard({
    required this.record,
    required this.formattedTime,
    required this.showSampleLabel,
    required this.onToggleSave,
    required this.onDelete,
  });

  final TranslationRecord record;
  final String formattedTime;
  final bool showSampleLabel;
  final VoidCallback onToggleSave;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: <Widget>[
                    StatusBadge(
                      label: record.pair.displayLabel,
                      tone: BadgeTone.primary,
                      dense: true,
                    ),
                    StatusBadge(
                      label: record.inputMode,
                      tone: BadgeTone.neutral,
                      dense: true,
                    ),
                    StatusBadge(
                      label: switch (record.status) {
                        ContentStatus.verified => 'Verified',
                        ContentStatus.pendingModel => 'Pending Model',
                        ContentStatus.draft => 'Draft',
                      },
                      tone: record.status == ContentStatus.verified
                          ? BadgeTone.success
                          : BadgeTone.warning,
                      dense: true,
                    ),
                    if (showSampleLabel && record.isSampleData)
                      const StatusBadge(
                        label: 'Sample Data',
                        tone: BadgeTone.info,
                        dense: true,
                      ),
                  ],
                ),
              ),
              IconButton(
                tooltip: record.isSaved ? 'Remove bookmark' : 'Save entry',
                onPressed: onToggleSave,
                icon: Icon(
                  record.isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_outline_rounded,
                  color: record.isSaved
                      ? VernacColors.primary
                      : VernacColors.mutedText,
                ),
              ),
              IconButton(
                tooltip: 'Delete record',
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: VernacColors.mutedText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            record.sourceText,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: VernacColors.navy,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            record.targetText ??
                '[Santali (Ol Chiki) translation pending verified offline model]',
            style: textTheme.bodyMedium?.copyWith(
              fontStyle:
                  record.targetText == null ? FontStyle.italic : FontStyle.normal,
              color: record.targetText == null
                  ? VernacColors.mutedText
                  : VernacColors.slate,
            ),
          ),
          if (record.notes != null) ...<Widget>[
            const SizedBox(height: 6),
            Text(record.notes!, style: textTheme.bodySmall),
          ],
          const SizedBox(height: 8),
          Text(
            formattedTime,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: VernacColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
