import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/bottom_nav_geometry.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../auth/auth_controller.dart';
import '../auth/auth_state.dart';
import '../onboarding/onboarding_controller.dart';
import 'profile_sections.dart';
import 'settings_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _pickLanguage(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    IosHaptics.selection();
    await showIosSheet<void>(
      context,
      title: l10n.languageLabel,
      builder: (sheetContext) {
        final colors = AppColors.of(sheetContext);
        void select(bool burmese) {
          Navigator.of(sheetContext).pop();
          if (l10n.isBurmese != burmese) {
            ref.read(localeProvider.notifier).toggle();
          }
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: IosGroupedSection(
            children: [
              IosGroupedRow(
                title: const Text('မြန်မာ'),
                trailing: l10n.isBurmese
                    ? Icon(
                        CupertinoIcons.checkmark,
                        size: 18,
                        color: colors.primary,
                      )
                    : null,
                onTap: () => select(true),
              ),
              IosGroupedRow(
                title: const Text('English'),
                trailing: !l10n.isBurmese
                    ? Icon(
                        CupertinoIcons.checkmark,
                        size: 18,
                        color: colors.primary,
                      )
                    : null,
                onTap: () => select(false),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final auth = ref.watch(authControllerProvider);
    final onboarding = ref.watch(onboardingProvider);
    final displayName = auth.email ?? l10n.guestAccount;
    final accountStatus = auth.status == AuthStatus.authenticated
        ? l10n.authenticatedAccount
        : l10n.guestAccount;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            IosHeader(title: l10n.profileTitle, largeTitle: true),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.screenHorizontal,
                  12,
                  AppSpacing.screenHorizontal,
                  BottomNavGeometry.contentBottomClearance(context),
                ),
                children: [
                  ProfileIdentityCard(
                    displayName: displayName,
                    accountStatus: accountStatus,
                    email: auth.email,
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  ProfileStudyPlanSection(
                    examDate: onboarding.examDate,
                    dailyGoalMinutes: onboarding.dailyGoalMinutes,
                    onExamDateChanged: (date) => ref
                        .read(onboardingProvider.notifier)
                        .updateStudyPlan(examDate: date),
                    onDailyGoalChanged: (minutes) => ref
                        .read(onboardingProvider.notifier)
                        .updateStudyPlan(dailyGoalMinutes: minutes),
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  IosGroupedSection(
                    header: l10n.languageLabel,
                    children: [
                      IosGroupedRow(
                        leading: Icon(
                          CupertinoIcons.globe,
                          color: colors.primary,
                          size: 20,
                        ),
                        title: Text(
                          l10n.languageLabel,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        trailing: Text(
                          l10n.currentLanguageName,
                          style: TextStyle(color: colors.textMuted),
                        ),
                        onTap: () => _pickLanguage(context, ref),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  IosGroupedSection(
                    header: l10n.accountHeader,
                    children: [
                      IosGroupedRow(
                        leading: Icon(
                          CupertinoIcons.gear,
                          color: colors.primary,
                          size: 20,
                        ),
                        title: Text(l10n.preferencesHeader),
                        onTap: () => Navigator.of(context).push<void>(
                          MaterialPageRoute(
                            builder: (_) => const SettingsScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
