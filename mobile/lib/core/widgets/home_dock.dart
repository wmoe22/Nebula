import 'dart:ui' show ImageFilter, SemanticsRole;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'bottom_nav_geometry.dart';
import 'ios_feedback.dart';

enum HomeDockTab {
  practice(CupertinoIcons.bolt, CupertinoIcons.bolt_fill),
  review(
    CupertinoIcons.arrow_2_circlepath,
    CupertinoIcons.arrow_2_circlepath_circle_fill,
  ),
  test(CupertinoIcons.checkmark_shield, CupertinoIcons.checkmark_shield_fill),
  study(CupertinoIcons.book, CupertinoIcons.book_fill),
  profile(CupertinoIcons.person, CupertinoIcons.person_fill);

  const HomeDockTab(this.icon, this.selectedIcon);

  final IconData icon;
  final IconData selectedIcon;
}

class HomeDock extends StatelessWidget {
  const HomeDock({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<({HomeDockTab tab, String label})> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final highContrast = MediaQuery.highContrastOf(context);
    final dockItems = Semantics(
      role: SemanticsRole.tabBar,
      child: SizedBox(
        height: BottomNavGeometry.barHeight(context),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (index, (:tab, :label)) in tabs.indexed)
              _TabItem(
                icon: selectedIndex == index ? tab.selectedIcon : tab.icon,
                label: label,
                selected: selectedIndex == index,
                onTap: () => onSelected(index),
              ),
          ],
        ),
      ),
    );

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, 0),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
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
                      borderRadius: BorderRadius.circular(AppRadius.pill),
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
    final fgColor = selected ? NebulaTheme.onBanner : colors.textMuted;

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
            gradient: selected ? NebulaTheme.banner : null,
            border: selected && Theme.of(context).brightness == Brightness.dark
                ? Border.all(color: NebulaTheme.mint.withValues(alpha: 0.65))
                : null,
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
                  Icon(
                    icon,
                    color: selected ? NebulaTheme.mint : fgColor,
                    size: 20,
                  ),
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
