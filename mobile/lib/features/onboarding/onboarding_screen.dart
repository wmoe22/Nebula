import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app_database.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../sync/sync_service.dart';
import 'onboarding_controller.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  DateTime _examDate = DateTime.now().add(const Duration(days: 90));
  late int _dailyGoal;
  late int _dailyLessons;
  bool _saving = false;
  bool _minutesEdited = false;
  bool _lessonsEdited = false;

  @override
  void initState() {
    super.initState();
    final rec = computeStudyPlanRecommendation(
      daysLeft: daysUntilExam(_examDate, DateTime.now()),
    );
    _dailyGoal = rec.minutesPerDay;
    _dailyLessons = rec.lessonsPerDay;
  }

  Future<void> _pickExamDate() async {
    final now = DateTime.now();
    final picked = await showIosDatePicker(
      context,
      initialDate: _examDate,
      minimumDate: DateTime(now.year, now.month, now.day),
      maximumDate: now.add(const Duration(days: 730)),
    );
    if (picked != null && mounted) {
      final rec = computeStudyPlanRecommendation(
        daysLeft: daysUntilExam(picked, now),
      );
      setState(() {
        _examDate = picked;
        if (!_minutesEdited) _dailyGoal = rec.minutesPerDay;
        if (!_lessonsEdited) _dailyLessons = rec.lessonsPerDay;
      });
    }
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final syncService = ref.read(syncServiceProvider);
    try {
      await ref
          .read(onboardingProvider.notifier)
          .savePreferences(
            examDate: _examDate,
            dailyGoalMinutes: _dailyGoal,
            dailyLessonsGoal: _dailyLessons,
          );
      IosHaptics.success();
      unawaited(syncService.syncIfAuthenticated());
    } catch (error, stackTrace) {
      debugPrint(
        'Could not save study plan: ${error.runtimeType}\n$stackTrace',
      );
      if (!mounted) return;
      setState(() => _saving = false);
      IosFeedback.show(
        context,
        message: AppLocalizations.of(context).studyPlanSaveFailed,
        tone: IosFeedbackTone.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);

    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: colors.background.withValues(alpha: 0.92),
        border: Border(bottom: BorderSide(color: colors.border, width: 0.5)),
        middle: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppLogo(size: 32),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                l10n.onboardingTitle,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            IosGroupedSection(
              children: [
                IosGroupedRow(
                  leading: Icon(
                    CupertinoIcons.calendar,
                    color: AppColors.of(context).primary,
                  ),
                  title: Text(l10n.examDateLabel),
                  trailing: Text(
                    AppDatabase.formatDateKey(_examDate),
                    style: TextStyle(
                      color: AppColors.of(context).textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: _saving ? null : _pickExamDate,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Text(
                l10n.dailyGoalPrompt,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0,
                  color: colors.textMuted,
                ),
              ),
            ),
            CupertinoSlidingSegmentedControl<int>(
              groupValue: _dailyGoal,
              children: {
                for (final mins in const [5, 10, 15, 20, 30])
                  mins: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 4,
                    ),
                    child: Text(
                      '$mins ${l10n.minutesUnit}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _dailyGoal == mins
                            ? colors.primary
                            : colors.textMuted,
                      ),
                    ),
                  ),
              },
              onValueChanged: (val) {
                if (val != null && !_saving) {
                  IosHaptics.selection();
                  setState(() {
                    _dailyGoal = val;
                    _minutesEdited = true;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Text(
                l10n.dailyLessonsLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0,
                  color: colors.textMuted,
                ),
              ),
            ),
            CupertinoSlidingSegmentedControl<int>(
              groupValue: _dailyLessons,
              children: {
                for (final count in const [1, 2, 3, 4, 5])
                  count: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 6,
                    ),
                    child: Text(
                      '$count',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _dailyLessons == count
                            ? colors.primary
                            : colors.textMuted,
                      ),
                    ),
                  ),
              },
              onValueChanged: (val) {
                if (val != null && !_saving) {
                  IosHaptics.selection();
                  setState(() {
                    _dailyLessons = val;
                    _lessonsEdited = true;
                  });
                }
              },
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const CupertinoActivityIndicator()
                  : Text(l10n.saveAndContinue),
            ),
          ],
        ),
      ),
    );
  }
}
