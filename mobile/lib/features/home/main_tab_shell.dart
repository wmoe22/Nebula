import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/widgets/home_dock.dart';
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
          : HomeDock(
              tabs: [
                (tab: HomeDockTab.practice, label: l10n.tabPractice),
                (tab: HomeDockTab.review, label: l10n.tabReview),
                (tab: HomeDockTab.test, label: l10n.tabMockTest),
                (tab: HomeDockTab.study, label: l10n.tabStudyHub),
                (tab: HomeDockTab.profile, label: l10n.tabProfile),
              ],
              selectedIndex: _currentTab.index,
              onSelected: (index) => _selectTab(HomeTab.values[index]),
            ),
    );
  }
}
