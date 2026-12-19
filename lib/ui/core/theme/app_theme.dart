import 'package:material_ui/material_ui.dart';

/// VERNACAI design system built around the requested teal, cyan, navy, and white palette.
abstract final class VernacColors {
  static const Color primary = Color(0xFF087F8C);
  static const Color primaryDark = Color(0xFF06626D);
  static const Color primarySoft = Color(0xFFE0F4F6);
  static const Color cyanAccent = Color(0xFF14B8C4);
  static const Color cyanSoft = Color(0xFFCCF5F7);

  static const Color background = Color(0xFFF4FAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFECF5F6);

  static const Color navy = Color(0xFF102A43);
  static const Color navyElevated = Color(0xFF183B5B);
  static const Color slate = Color(0xFF334E68);
  static const Color mutedText = Color(0xFF627D98);
  static const Color border = Color(0xFFD5E6E8);

  static const Color success = Color(0xFF047857);
  static const Color successSoft = Color(0xFFD1FAE5);
  static const Color warning = Color(0xFFB45309);
  static const Color warningSoft = Color(0xFFFEF3C7);
  static const Color info = Color(0xFF0E7490);
  static const Color infoSoft = Color(0xFFCFFAFE);
  static const Color error = Color(0xFFB91C1C);
  static const Color errorSoft = Color(0xFFFEE2E2);

  static const List<BoxShadow> cardShadow = <BoxShadow>[
    BoxShadow(
      color: Color(0x0D102A43),
      blurRadius: 18,
      offset: Offset(0, 6),
    ),
    BoxShadow(
      color: Color(0x05102A43),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> elevatedShadow = <BoxShadow>[
    BoxShadow(
      color: Color(0x18102A43),
      blurRadius: 28,
      offset: Offset(0, 12),
    ),
  ];
}

abstract final class VernacRadii {
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 24;
  static const double pill = 999;
}

abstract final class VernacTheme {
  /// System font fallbacks tuned for Latin, Devanagari (Hindi), and Ol Chiki (Santali).
  static const List<String> fontFallbacks = <String>[
    'Nirmala UI',
    'Noto Sans Ol Chiki',
    'Noto Sans Devanagari',
    'Roboto',
    'Segoe UI',
    'sans-serif',
  ];

  static ThemeData buildLightTheme({bool largeClassroomText = false}) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: VernacColors.primary,
      primary: VernacColors.primary,
      onPrimary: Colors.white,
      primaryContainer: VernacColors.primarySoft,
      onPrimaryContainer: VernacColors.navy,
      secondary: VernacColors.cyanAccent,
      onSecondary: VernacColors.navy,
      secondaryContainer: VernacColors.cyanSoft,
      onSecondaryContainer: VernacColors.navy,
      surface: VernacColors.surface,
      onSurface: VernacColors.navy,
      error: VernacColors.error,
      outline: VernacColors.border,
      brightness: Brightness.light,
    );

    final baseText = Typography.blackMountainView.apply(
      bodyColor: VernacColors.navy,
      displayColor: VernacColors.navy,
      fontFamilyFallback: fontFallbacks,
    );

    final scale = largeClassroomText ? 1.12 : 1.0;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: VernacColors.background,
      fontFamilyFallback: fontFallbacks,
      textTheme: baseText.copyWith(
        displaySmall: baseText.displaySmall?.copyWith(
          fontSize: 32 * scale,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.7,
          color: VernacColors.navy,
        ),
        headlineMedium: baseText.headlineMedium?.copyWith(
          fontSize: 26 * scale,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
          color: VernacColors.navy,
        ),
        headlineSmall: baseText.headlineSmall?.copyWith(
          fontSize: 21 * scale,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: VernacColors.navy,
        ),
        titleLarge: baseText.titleLarge?.copyWith(
          fontSize: 18 * scale,
          fontWeight: FontWeight.w700,
          color: VernacColors.navy,
        ),
        titleMedium: baseText.titleMedium?.copyWith(
          fontSize: 15.5 * scale,
          fontWeight: FontWeight.w600,
          color: VernacColors.navy,
        ),
        titleSmall: baseText.titleSmall?.copyWith(
          fontSize: 13.5 * scale,
          fontWeight: FontWeight.w600,
          color: VernacColors.slate,
        ),
        bodyLarge: baseText.bodyLarge?.copyWith(
          fontSize: 15 * scale,
          height: 1.48,
          color: VernacColors.slate,
        ),
        bodyMedium: baseText.bodyMedium?.copyWith(
          fontSize: 13.5 * scale,
          height: 1.45,
          color: VernacColors.slate,
        ),
        bodySmall: baseText.bodySmall?.copyWith(
          fontSize: 12 * scale,
          height: 1.4,
          color: VernacColors.mutedText,
        ),
        labelLarge: baseText.labelLarge?.copyWith(
          fontSize: 13.5 * scale,
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: VernacColors.border,
        thickness: 1,
        space: 1,
      ),
      cardTheme: CardThemeData(
        color: VernacColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VernacRadii.lg),
          side: const BorderSide(color: VernacColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: VernacColors.background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VernacRadii.md),
          borderSide: const BorderSide(color: VernacColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VernacRadii.md),
          borderSide: const BorderSide(color: VernacColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VernacRadii.md),
          borderSide: const BorderSide(color: VernacColors.primary, width: 1.8),
        ),
        hintStyle: const TextStyle(color: VernacColors.mutedText),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: VernacColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VernacRadii.md),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: VernacColors.navy,
          side: const BorderSide(color: VernacColors.border, width: 1.2),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VernacRadii.md),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: VernacColors.navy,
        contentTextStyle: const TextStyle(color: Colors.white, fontSize: 13.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VernacRadii.md),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: VernacColors.primarySoft,
        selectedColor: VernacColors.primary,
        side: const BorderSide(color: Colors.transparent),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VernacRadii.pill),
        ),
        labelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: VernacColors.navy,
        ),
      ),
    );
  }
}
