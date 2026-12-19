import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'status_badge.dart';

/// Honest placeholder panel shown anywhere verified Santali or offline AI output
/// is not yet connected. Prevents fabricating translations during UI previews.
class PendingModelPanel extends StatelessWidget {
  const PendingModelPanel({
    super.key,
    required this.title,
    required this.message,
    this.interfaceHint,
    this.icon = Icons.memory_rounded,
    this.compact = false,
  });

  final String title;
  final String message;
  final String? interfaceHint;
  final IconData icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 14 : 20),
      decoration: BoxDecoration(
        color: VernacColors.surfaceAlt,
        borderRadius: BorderRadius.circular(VernacRadii.md),
        border: Border.all(
          color: VernacColors.border,
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              Icon(icon, color: VernacColors.primary, size: compact ? 18 : 22),
              Text(
                title,
                style: (compact ? textTheme.titleSmall : textTheme.titleMedium)
                    ?.copyWith(color: VernacColors.navy),
              ),
              const StatusBadge(
                label: 'Awaiting Model',
                tone: BadgeTone.warning,
                dense: true,
              ),
            ],
          ),
          SizedBox(height: compact ? 6 : 10),
          Text(
            message,
            style: textTheme.bodySmall?.copyWith(
              color: VernacColors.slate,
              fontSize: compact ? 12 : 13,
              height: 1.45,
            ),
          ),
          if (interfaceHint != null) ...<Widget>[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: VernacColors.border),
              ),
              child: Text(
                interfaceHint!,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: VernacColors.primaryDark,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
