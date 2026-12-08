import 'dart:ui' show ImageFilter, SemanticsRole;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/bottom_nav_geometry.dart';
import '../../core/widgets/ios_feedback.dart';
import '../mistakes/mistake_bank_screen.dart';
import '../mock_test/mock_test_screen.dart';
import '../profile/profile_screen.dart';
import '../study_guides/study_hub_screen.dart';
import 'practice_hub_screen.dart';

enum HomeTab { practice, review, mock, study, profile }

class MainTabShell extends StatefulWidget {
  const MainTabShell({super.key, this.initialTab = HomeTab.practice});

  final HomeTab initialTab;

  @override
  State<MainTabShell> createState() => _MainTabShellState();
}

class _MainTabShellState extends State<MainTabShell> {
  late HomeTab _currentTab = widget.initialTab;
  late final Set<HomeTab> _visitedTabs = {_currentTab};
  bool _mockActive = false;

  @override
  void didUpdateWidget(covariant MainTabShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialTab != oldWidget.initialTab && !_mockActive) {
      _currentTab = widget.initialTab;
      _visitedTabs.add(_currentTab);
    }
  }

  void _selectTab(HomeTab tab) {
    if (_mockActive || tab == _currentTab) return;
    setState(() {
      _currentTab = tab;
      _visitedTabs.add(tab);
    });
  }

  Widget _buildTab(HomeTab tab) {
    if (!_visitedTabs.contains(tab)) return const SizedBox.shrink();
    return switch (tab) {
      HomeTab.practice => PracticeHubScreen(isActive: _currentTab == tab),
      HomeTab.review => const MistakeBankScreen(),
      HomeTab.mock => SafeArea(
        top: false,
        child: MockTestScreen(
          onActiveChanged: (active) => setState(() => _mockActive = active),
          onOpenPractice: () => _selectTab(HomeTab.practice),
          onOpenReview: () => _selectTab(HomeTab.review),
        ),
      ),
      HomeTab.study => const StudyHubScreen(),
      HomeTab.profile => const ProfileScreen(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);

    final highContrast = MediaQuery.highContrastOf(context);
    final tabs = [
      (l10n.tabPractice, CupertinoIcons.bolt, CupertinoIcons.bolt_fill),
      (
        l10n.tabReview,
        CupertinoIcons.arrow_2_circlepath,
        CupertinoIcons.arrow_2_circlepath_circle_fill,
      ),
      (
        l10n.tabMockTest,
        CupertinoIcons.checkmark_shield,
        CupertinoIcons.checkmark_shield_fill,
      ),
      (l10n.tabStudyHub, CupertinoIcons.book, CupertinoIcons.book_fill),
      (l10n.tabProfile, CupertinoIcons.person, CupertinoIcons.person_fill),
    ];
    final dockItems = Semantics(
      role: SemanticsRole.tabBar,
      child: SizedBox(
        height: BottomNavGeometry.barHeight(context),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (index, (label, icon, selectedIcon)) in tabs.indexed)
              _TabItem(
                icon: _currentTab.index == index ? selectedIcon : icon,
                label: label,
                selected: _currentTab.index == index,
                onTap: () => _selectTab(HomeTab.values[index]),
              ),
          ],
        ),
      ),
    );

    return Scaffold(
      extendBody: true,
      body: PopScope(
        canPop: _mockActive || _currentTab == HomeTab.practice,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && !_mockActive) _selectTab(HomeTab.practice);
        },
        child: IndexedStack(
          index: _currentTab.index,
          children: [for (final tab in HomeTab.values) _buildTab(tab)],
        ),
      ),
      bottomNavigationBar: _mockActive
          ? null
          : SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                0,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  heightFactor: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.13),
                            blurRadius: 18,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                          enabled: !highContrast,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: colors.surfaceLow.withValues(
                                alpha: highContrast ? 1 : 0.88,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppRadius.pill,
                              ),
                              border: Border.all(color: colors.border),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.xs),
                              child: dockItems,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final fgColor = selected ? colors.primary : colors.textMuted;

    final radius = BorderRadius.circular(AppRadius.pill);

    return Expanded(
      child: Semantics(
        role: SemanticsRole.tab,
        selected: selected,
        inMutuallyExclusiveGroup: true,
        child: AnimatedContainer(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 160),
          decoration: BoxDecoration(
            color: selected ? colors.primaryContainer : Colors.transparent,
            borderRadius: radius,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: radius,
              onTap: () {
                if (selected) return;
                IosHaptics.selection();
                onTap();
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: fgColor, size: 20),
                  const SizedBox(height: 2),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypeScale.caption1(
                        context,
                        color: fgColor,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ).copyWith(fontSize: BottomNavGeometry.labelSize),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
