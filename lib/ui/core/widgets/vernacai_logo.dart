import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Custom geometric brand mark and wordmark for VERNACAI.
class VernacAiLogo extends StatelessWidget {
  const VernacAiLogo({
    super.key,
    this.darkSurface = false,
    this.compact = false,
  });

  final bool darkSurface;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final titleColor = darkSurface ? Colors.white : VernacColors.navy;
    final accentColor = darkSurface ? VernacColors.cyanAccent : VernacColors.primary;
    final subtitleColor = darkSurface
        ? const Color(0xFFB5CBD8)
        : VernacColors.mutedText;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: compact ? 38 : 44,
          height: compact ? 38 : 44,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[VernacColors.cyanAccent, VernacColors.primary],
            ),
            borderRadius: BorderRadius.circular(13),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x33087F8C),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: const Stack(
            alignment: Alignment.center,
            children: <Widget>[
              Icon(
                Icons.translate_rounded,
                color: Colors.white,
                size: 22,
              ),
              Positioned(
                right: 5,
                top: 5,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: Color(0xFFCCF5F7),
                  size: 10,
                ),
              ),
            ],
          ),
        ),
        if (!compact) ...<Widget>[
          const SizedBox(width: 12),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                      color: titleColor,
                      fontFamilyFallback: VernacTheme.fontFallbacks,
                    ),
                    children: <TextSpan>[
                      const TextSpan(text: 'VERNAC'),
                      TextSpan(
                        text: 'AI',
                        style: TextStyle(color: accentColor),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Classroom Bridge',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: subtitleColor,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
