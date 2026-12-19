import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_models.dart';
import '../../state/app_view_model.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';
import '../widgets/vernacai_logo.dart';

IconData iconForSection(VernacSection section) {
  return switch (section) {
    VernacSection.dashboard => Icons.dashboard_rounded,
    VernacSection.textTranslator => Icons.translate_rounded,
    VernacSection.voiceTranslator => Icons.mic_rounded,
    VernacSection.worksheets => Icons.description_rounded,
    VernacSection.flashcards => Icons.style_rounded,
    VernacSection.lessonLibrary => Icons.menu_book_rounded,
    VernacSection.translationHistory => Icons.history_rounded,
    VernacSection.settings => Icons.settings_rounded,
  };
}

/// Adaptive navigation shell:
/// - Desktop (>= 1080px): Permanent dark-navy left sidebar + top utility bar.
/// - Tablet (700px - 1079px): Compact dark-navy NavigationRail + top utility bar.
/// - Mobile (< 700px): AppBar + Drawer with all 8 modules + Bottom NavigationBar.
class ResponsiveShell extends StatelessWidget {
  const ResponsiveShell({
    super.key,
    required this.viewModel,
    required this.body,
  });

  final AppViewModel viewModel;
  final Widget body;

  static const double desktopBreakpoint = 1080;
  static const double tabletBreakpoint = 700;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width >= desktopBreakpoint) {
          return _DesktopScaffold(viewModel: viewModel, body: body);
        }
        if (width >= tabletBreakpoint) {
          return _TabletScaffold(viewModel: viewModel, body: body);
        }
        return _MobileScaffold(viewModel: viewModel, body: body);
      },
    );
  }
}

class _DesktopScaffold extends StatelessWidget {
  const _DesktopScaffold({
    required this.viewModel,
    required this.body,
  });

  final AppViewModel viewModel;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VernacColors.background,
      body: Row(
        children: <Widget>[
          _Sidebar(
            viewModel: viewModel,
            onDestinationSelected: viewModel.selectSection,
          ),
          Expanded(
            child: Column(
              children: <Widget>[
                _TopUtilityBar(viewModel: viewModel),
                Expanded(child: body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TabletScaffold extends StatelessWidget {
  const _TabletScaffold({
    required this.viewModel,
    required this.body,
  });

  final AppViewModel viewModel;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final sections = VernacSection.values;
    final selectedIndex = sections.indexOf(viewModel.selectedSection);

    return Scaffold(
      backgroundColor: VernacColors.background,
      body: Row(
        children: <Widget>[
          Container(
            color: VernacColors.navy,
            child: Column(
              children: <Widget>[
                const SizedBox(height: 18),
                const VernacAiLogo(darkSurface: true, compact: true),
                const SizedBox(height: 18),
                Expanded(
                  child: SingleChildScrollView(
                    child: IntrinsicHeight(
                      child: NavigationRail(
                        backgroundColor: VernacColors.navy,
                        selectedIndex: selectedIndex,
                        onDestinationSelected: (index) =>
                            viewModel.selectSection(sections[index]),
                        labelType: NavigationRailLabelType.selected,
                        indicatorColor: VernacColors.primary,
                        selectedIconTheme:
                            const IconThemeData(color: Colors.white),
                        unselectedIconTheme:
                            const IconThemeData(color: Color(0xFFA3BAC9)),
                        selectedLabelTextStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                        unselectedLabelTextStyle: const TextStyle(
                          color: Color(0xFFA3BAC9),
                          fontSize: 11,
                        ),
                        destinations: sections
                            .map(
                              (section) => NavigationRailDestination(
                                icon: Icon(iconForSection(section)),
                                label: Text(section.shortLabel),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: <Widget>[
                _TopUtilityBar(viewModel: viewModel),
                Expanded(child: body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileScaffold extends StatelessWidget {
  const _MobileScaffold({
    required this.viewModel,
    required this.body,
  });

  final AppViewModel viewModel;
  final Widget body;

  static const List<VernacSection> _primaryMobileSections = <VernacSection>[
    VernacSection.dashboard,
    VernacSection.textTranslator,
    VernacSection.voiceTranslator,
    VernacSection.worksheets,
    VernacSection.flashcards,
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex =
        _primaryMobileSections.indexOf(viewModel.selectedSection);

    return Scaffold(
      backgroundColor: VernacColors.background,
      appBar: AppBar(
        backgroundColor: VernacColors.navy,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: <Widget>[
            const VernacAiLogo(darkSurface: true, compact: true),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                viewModel.selectedSection.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Icon(
                viewModel.isOfflineMode
                    ? Icons.cloud_off_rounded
                    : Icons.cloud_done_rounded,
                color: VernacColors.cyanAccent,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: VernacColors.navy,
        child: SafeArea(
          child: _SidebarContent(
            viewModel: viewModel,
            onDestinationSelected: (section) {
              viewModel.selectSection(section);
              Navigator.of(context).pop();
            },
          ),
        ),
      ),
      body: body,
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: VernacColors.primarySoft,
        selectedIndex: currentIndex >= 0 ? currentIndex : 0,
        onDestinationSelected: (index) {
          viewModel.selectSection(_primaryMobileSections[index]);
        },
        destinations: _primaryMobileSections
            .map(
              (section) => NavigationDestination(
                icon: Icon(iconForSection(section)),
                selectedIcon: Icon(
                  iconForSection(section),
                  color: VernacColors.primary,
                ),
                label: section.shortLabel,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.viewModel,
    required this.onDestinationSelected,
  });

  final AppViewModel viewModel;
  final ValueChanged<VernacSection> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 268,
      decoration: const BoxDecoration(
        color: VernacColors.navy,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Color(0x1F102A43),
            blurRadius: 20,
            offset: Offset(4, 0),
          ),
        ],
      ),
      child: _SidebarContent(
        viewModel: viewModel,
        onDestinationSelected: onDestinationSelected,
      ),
    );
  }
}

class _SidebarContent extends StatelessWidget {
  const _SidebarContent({
    required this.viewModel,
    required this.onDestinationSelected,
  });

  final AppViewModel viewModel;
  final ValueChanged<VernacSection> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 24, 20, 10),
          child: VernacAiLogo(darkSurface: true),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 18),
          child: Text(
            'Breaking Language Barriers.\nEmpowering Every Classroom.',
            style: TextStyle(
              fontSize: 11.5,
              height: 1.4,
              color: Color(0xFF9FB3C8),
            ),
          ),
        ),
        const Divider(color: Color(0xFF24435E), height: 1),
        const SizedBox(height: 12),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: VernacSection.values.map((section) {
              final selected = viewModel.selectedSection == section;
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Material(
                  color: selected
                      ? VernacColors.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: () => onDestinationSelected(section),
                    borderRadius: BorderRadius.circular(12),
                    hoverColor: VernacColors.navyElevated,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11.5,
                      ),
                      child: Row(
                        children: <Widget>[
                          Icon(
                            iconForSection(section),
                            size: 20,
                            color: selected
                                ? Colors.white
                                : const Color(0xFFA9C0D1),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              section.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFFD6E4EE),
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          if (selected)
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: VernacColors.cyanSoft,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: VernacColors.navyElevated,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF285073)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Icon(
                      viewModel.isOfflineMode
                          ? Icons.offline_pin_rounded
                          : Icons.wifi_rounded,
                      color: VernacColors.cyanAccent,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        viewModel.isOfflineMode
                            ? 'Offline-First Mode'
                            : 'Online Mode Ready',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'UI Preview · AI model & SQLite interfaces ready for Phase 2.',
                  style: TextStyle(
                    color: Color(0xFFA9C0D1),
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TopUtilityBar extends StatelessWidget {
  const _TopUtilityBar({required this.viewModel});

  final AppViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: VernacColors.border),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showSampleBadge =
              viewModel.settings.showSampleDataLabels &&
                  constraints.maxWidth >= 820;
          final showLanguageBadge = constraints.maxWidth >= 680;

          return Row(
            children: <Widget>[
              Icon(
                iconForSection(viewModel.selectedSection),
                color: VernacColors.primary,
                size: 20,
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  viewModel.selectedSection.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              const Spacer(),
              if (showSampleBadge) ...<Widget>[
                const StatusBadge(
                  label: 'UI Preview · Sample Data',
                  icon: Icons.science_outlined,
                  tone: BadgeTone.warning,
                  dense: true,
                ),
                const SizedBox(width: 10),
              ],
              StatusBadge(
                label: viewModel.isOfflineMode ? 'Offline Mode' : 'Online Mode',
                icon: viewModel.isOfflineMode
                    ? Icons.cloud_off_rounded
                    : Icons.cloud_done_rounded,
                tone: viewModel.isOfflineMode
                    ? BadgeTone.primary
                    : BadgeTone.success,
                dense: true,
              ),
              if (showLanguageBadge) ...<Widget>[
                const SizedBox(width: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: VernacColors.background,
                    borderRadius: BorderRadius.circular(VernacRadii.pill),
                    border: Border.all(color: VernacColors.border),
                  ),
                  child: Text(
                    viewModel.languagePair.displayLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: VernacColors.navy,
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
