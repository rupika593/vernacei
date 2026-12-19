import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'status_badge.dart';
import 'surface_card.dart';

/// Dashboard feature card linking directly to one of VERNACAI's modules.
class ModuleCard extends StatelessWidget {
  const ModuleCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.badgeLabel,
    required this.badgeTone,
    required this.onTap,
    this.accentColor = VernacColors.primary,
  });

  final String title;
  final String description;
  final IconData icon;
  final String badgeLabel;
  final BadgeTone badgeTone;
  final VoidCallback onTap;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accentColor, size: 24),
              ),
              const Spacer(),
              Flexible(
                child: StatusBadge(
                  label: badgeLabel,
                  tone: badgeTone,
                  dense: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodySmall?.copyWith(
                color: VernacColors.slate,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Text(
                'Open module',
                style: TextStyle(
                  color: accentColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.arrow_forward_rounded, size: 16, color: accentColor),
            ],
          ),
        ],
      ),
    );
  }
}
