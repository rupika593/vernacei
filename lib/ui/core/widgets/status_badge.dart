import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum BadgeTone { primary, success, warning, info, neutral }

/// Compact pill badge used for offline status, sample-data labels, and model readiness.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.icon,
    this.tone = BadgeTone.primary,
    this.dense = false,
  });

  final String label;
  final IconData? icon;
  final BadgeTone tone;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (tone) {
      BadgeTone.primary => (
          VernacColors.primarySoft,
          VernacColors.primaryDark,
          const Color(0xFFB5DEE2),
        ),
      BadgeTone.success => (
          VernacColors.successSoft,
          VernacColors.success,
          const Color(0xFFA7F3D0),
        ),
      BadgeTone.warning => (
          VernacColors.warningSoft,
          VernacColors.warning,
          const Color(0xFFFDE68A),
        ),
      BadgeTone.info => (
          VernacColors.infoSoft,
          VernacColors.info,
          const Color(0xFFA5F3FC),
        ),
      BadgeTone.neutral => (
          VernacColors.surfaceAlt,
          VernacColors.slate,
          VernacColors.border,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 9 : 12,
        vertical: dense ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(VernacRadii.pill),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: dense ? 13 : 15, color: fg),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: fg,
                fontSize: dense ? 11.5 : 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
