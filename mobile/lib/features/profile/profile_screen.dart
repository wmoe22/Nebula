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

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> _pickExamDate(
    BuildContext context,
    WidgetRef ref,
    DateTime? current,
  ) async {
    final now = DateTime.now();
    final initial = current != null && current.isAfter(now)
        ? current
        : now.add(const Duration(days: 60));
    final picked = await showIosDatePicker(
      context,
      initialDate: initial,
      minimumDate: now,
      maximumDate: now.add(const Duration(days: 730)),
    );
    if (picked != null) {
      await ref
          .read(onboardingProvider.notifier)
          .updateStudyPlan(examDate: picked);
    }
  }

  Future<void> _pickDailyGoal(
    BuildContext context,
    WidgetRef ref,
    int currentMinutes,
  ) async {
    final l10n = AppLocalizations.of(context);
    const options = [5, 10, 15, 20, 30];
    final selected = await showIosSheet<int>(
      context,
      title: l10n.dailyGoalLabel,
      builder: (sheetContext) {
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: IosGroupedSection(
            children: [
              for (final mins in options)
                IosGroupedRow(
                  title: Text('$mins ${l10n.minutesUnit}'),
                  trailing: mins == currentMinutes
                      ? Icon(
                          CupertinoIcons.checkmark,
                          size: 18,
                          color: AppColors.of(sheetContext).primary,
                        )
                      : null,
                  onTap: () {
                    IosHaptics.selection();
                    Navigator.of(sheetContext).pop(mins);
                  },
                ),
            ],
          ),
        );
      },
    );
    if (selected != null) {
      await ref
          .read(onboardingProvider.notifier)
          .updateStudyPlan(dailyGoalMinutes: selected);
    }
  }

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
    final initial = (auth.email?.isNotEmpty ?? false)
        ? auth.email!.trim()[0].toUpperCase()
        : null;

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
                  IosGroupedSection(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: colors.surfaceHigh,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: initial != null
                                  ? Text(
                                      initial,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: colors.primary,
                                      ),
                                    )
                                  : Icon(
                                      CupertinoIcons.person_fill,
                                      color: colors.primary,
                                      size: 20,
                                    ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    displayName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    accountStatus,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: colors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  IosGroupedSection(
                    header: l10n.studyPlanHeader,
                    children: [
                      IosGroupedRow(
                        leading: Icon(
                          CupertinoIcons.calendar,
                          color: colors.primary,
                          size: 20,
                        ),
                        title: Text(
                          l10n.examDateLabel,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        trailing: Text(
                          onboarding.examDate != null
                              ? _formatDate(onboarding.examDate!)
                              : l10n.notSetLabel,
                          style: TextStyle(color: colors.textMuted),
                        ),
                        onTap: () =>
                            _pickExamDate(context, ref, onboarding.examDate),
                      ),
                      IosGroupedRow(
                        leading: Icon(
                          CupertinoIcons.clock,
                          color: colors.primary,
                          size: 20,
                        ),
                        title: Text(
                          l10n.dailyGoalLabel,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        trailing: Text(
                          '${onboarding.dailyGoalMinutes} ${l10n.minutesUnit}',
                          style: TextStyle(color: colors.textMuted),
                        ),
                        onTap: () => _pickDailyGoal(
                          context,
                          ref,
                          onboarding.dailyGoalMinutes,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  IosGroupedSection(
                    header: l10n.preferencesHeader,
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
                          CupertinoIcons.square_arrow_right,
                          color: colors.error,
                          size: 20,
                        ),
                        title: Text(
                          l10n.signOut,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: colors.error,
                          ),
                        ),
                        onTap: () async {
                          final confirmed = await showIosConfirmDialog(
                            context,
                            title: l10n.signOutConfirmTitle,
                            message: l10n.signOutConfirmBody,
                            confirmLabel: l10n.signOut,
                            cancelLabel: l10n.cancelLabel,
                            isDestructive: true,
                          );
                          if (confirmed == true) {
                            await ref
                                .read(authControllerProvider.notifier)
                                .signOut();
                          }
                        },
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
