import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/auth_controller.dart';
import '../home/progress_repository.dart';
import '../sync/sync_service.dart';

const onboardingCompletedPrefKey = 'onboarding_completed';
const examDatePrefKey = 'exam_date_iso';
const goalScorePrefKey = 'n5_goal_score';
const int kDefaultN5GoalScore = 120;

int daysUntilExam(DateTime? examDate, DateTime now) {
  if (examDate == null) return 0;
  final start = DateTime(now.year, now.month, now.day);
  final target = DateTime(examDate.year, examDate.month, examDate.day);
  final diff = target.difference(start).inDays;
  return diff < 0 ? 0 : diff;
}

class StudyPlanRecommendation {
  const StudyPlanRecommendation({
    required this.lessonsPerDay,
    required this.minutesPerDay,
    required this.intensityLabel,
  });

  final int lessonsPerDay;
  final int minutesPerDay;
  final String intensityLabel;
}

/// Suggests daily lessons and minutes based on days left until the exam.
/// Defaults to full N5 scope (100 micro-lessons) when remainingLessons is 0.
StudyPlanRecommendation computeStudyPlanRecommendation({
  required int daysLeft,
  int remainingLessons = 100,
}) {
  final targetLessons = remainingLessons > 0 ? remainingLessons : 100;
  final safeDays = daysLeft > 0 ? daysLeft : 1;
  final lessonsPerDay = (targetLessons / safeDays).ceil().clamp(1, 5);
  final rawMins = lessonsPerDay * 5;
  final minutesPerDay = rawMins <= 5
      ? 5
      : rawMins <= 10
      ? 10
      : rawMins <= 15
      ? 15
      : rawMins <= 20
      ? 20
      : 30;
  final intensityLabel = switch (lessonsPerDay) {
    1 => 'Relaxed',
    2 => 'Steady',
    3 || 4 => 'Focused',
    _ => 'Intensive',
  };
  return StudyPlanRecommendation(
    lessonsPerDay: lessonsPerDay,
    minutesPerDay: minutesPerDay,
    intensityLabel: intensityLabel,
  );
}

class OnboardingState {
  const OnboardingState({
    required this.isLoading,
    required this.completed,
    required this.dailyGoalMinutes,
    required this.dailyLessonsGoal,
    this.goalScore = kDefaultN5GoalScore,
    this.examDate,
  });

  const OnboardingState.loading()
    : this(
        isLoading: true,
        completed: false,
        dailyGoalMinutes: 10,
        dailyLessonsGoal: 2,
        goalScore: kDefaultN5GoalScore,
        examDate: null,
      );

  final bool isLoading;
  final bool completed;
  final int dailyGoalMinutes;
  final int dailyLessonsGoal;
  final int goalScore;
  final DateTime? examDate;
}

class OnboardingController extends Notifier<OnboardingState> {
  @override
  OnboardingState build() {
    _load(ref, ref.watch(currentAccountIdProvider));
    return const OnboardingState.loading();
  }

  Future<void> _load(Ref operationRef, String? accountId) async {
    final prefs = await SharedPreferences.getInstance();
    if (!operationRef.mounted) return;
    final completedKey = accountPreferenceKey(
      onboardingCompletedPrefKey,
      accountId,
    );
    final goalKey = accountPreferenceKey(dailyGoalMinutesPrefKey, accountId);
    final dateKey = accountPreferenceKey(examDatePrefKey, accountId);
    if (accountId != null) {
      final restored = await operationRef
          .read(syncServiceProvider)
          .restoreIfAuthenticated();
      if (!operationRef.mounted) return;
      if (restored != null && prefs.getBool(completedKey) != true) {
        final examDate = restored.examDate;
        final dailyGoal = restored.dailyGoal;
        if (examDate != null && dailyGoal != null) {
          await prefs.setString(dateKey, examDate);
          await prefs.setInt(goalKey, dailyGoal);
          await prefs.setBool(completedKey, true);
        }
      }
    }
    final completed = prefs.getBool(completedKey) ?? false;
    final goal = prefs.getInt(goalKey) ?? 10;
    final lessonsGoal =
        prefs.getInt(
          accountPreferenceKey(dailyLessonsGoalPrefKey, accountId),
        ) ??
        2;
    final goalScore =
        prefs.getInt(accountPreferenceKey(goalScorePrefKey, accountId)) ??
        kDefaultN5GoalScore;
    final rawDate = prefs.getString(dateKey);
    if (!operationRef.mounted) return;
    final parsedDate = rawDate != null ? DateTime.tryParse(rawDate) : null;
    state = OnboardingState(
      isLoading: false,
      completed: completed,
      dailyGoalMinutes: goal,
      dailyLessonsGoal: lessonsGoal,
      goalScore: goalScore,
      examDate: parsedDate,
    );
  }

  Future<void> savePreferences({
    required DateTime examDate,
    required int dailyGoalMinutes,
    int? dailyLessonsGoal,
    int? goalScore,
  }) async {
    final operationRef = ref;
    final accountId = operationRef.read(currentAccountIdProvider);
    final lessons = dailyLessonsGoal ?? state.dailyLessonsGoal;
    final nextGoalScore = goalScore ?? state.goalScore;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      accountPreferenceKey(dailyGoalMinutesPrefKey, accountId),
      dailyGoalMinutes,
    );
    await prefs.setInt(
      accountPreferenceKey(dailyLessonsGoalPrefKey, accountId),
      lessons,
    );
    await prefs.setInt(
      accountPreferenceKey(goalScorePrefKey, accountId),
      nextGoalScore,
    );
    await prefs.setString(
      accountPreferenceKey(examDatePrefKey, accountId),
      examDate.toIso8601String().split('T').first,
    );
    await prefs.setBool(
      accountPreferenceKey(onboardingCompletedPrefKey, accountId),
      true,
    );
    if (!operationRef.mounted) return;
    state = OnboardingState(
      isLoading: false,
      completed: true,
      dailyGoalMinutes: dailyGoalMinutes,
      dailyLessonsGoal: lessons,
      goalScore: nextGoalScore,
      examDate: examDate,
    );
    ref.invalidate(homeProgressProvider);
  }

  Future<void> updateStudyPlan({
    DateTime? examDate,
    int? dailyGoalMinutes,
    int? dailyLessonsGoal,
    int? goalScore,
  }) async {
    final operationRef = ref;
    final accountId = operationRef.read(currentAccountIdProvider);
    final nextDate = examDate ?? state.examDate;
    final nextMinutes = dailyGoalMinutes ?? state.dailyGoalMinutes;
    final nextLessons = dailyLessonsGoal ?? state.dailyLessonsGoal;
    final nextGoalScore = goalScore ?? state.goalScore;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      accountPreferenceKey(dailyGoalMinutesPrefKey, accountId),
      nextMinutes,
    );
    await prefs.setInt(
      accountPreferenceKey(dailyLessonsGoalPrefKey, accountId),
      nextLessons,
    );
    await prefs.setInt(
      accountPreferenceKey(goalScorePrefKey, accountId),
      nextGoalScore,
    );
    if (nextDate != null) {
      await prefs.setString(
        accountPreferenceKey(examDatePrefKey, accountId),
        nextDate.toIso8601String().split('T').first,
      );
    }
    if (!operationRef.mounted) return;
    state = OnboardingState(
      isLoading: false,
      completed: state.completed,
      dailyGoalMinutes: nextMinutes,
      dailyLessonsGoal: nextLessons,
      goalScore: nextGoalScore,
      examDate: nextDate,
    );
    ref.invalidate(homeProgressProvider);
  }
}

final onboardingProvider =
    NotifierProvider<OnboardingController, OnboardingState>(
      OnboardingController.new,
    );
