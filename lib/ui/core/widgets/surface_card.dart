import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Rounded white surface card with hairline border and subtle navy shadow.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = VernacRadii.lg,
    this.color = VernacColors.surface,
    this.borderColor = VernacColors.border,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color color;
  final Color borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    final decoration = BoxDecoration(
      color: color,
      borderRadius: radius,
      border: Border.all(color: borderColor),
      boxShadow: VernacColors.cardShadow,
    );

    if (onTap == null) {
      return Container(
        decoration: decoration,
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      );
    }

    return Container(
      decoration: decoration,
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          hoverColor: VernacColors.primarySoft.withValues(alpha: 0.45),
          splashColor: VernacColors.primarySoft,
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}
