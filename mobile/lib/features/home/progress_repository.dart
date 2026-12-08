import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/db/app_database.dart';
import '../auth/auth_controller.dart';
import '../content/content_models.dart';
import '../content/content_repository.dart';

const dailyGoalMinutesPrefKey = 'daily_goal_minutes';
const dailyLessonsGoalPrefKey = 'daily_lessons_goal';

enum LessonNodeState { locked, unlocked, completed }

class PathLessonNode {
  const PathLessonNode({
    required this.lesson,
    required this.state,
    this.bestAccuracy,
  });

  final LessonItem lesson;
  final LessonNodeState state;
  final double? bestAccuracy;
}

class PathUnitSection {
  const PathUnitSection({required this.unit, required this.lessons});

  final UnitSummary unit;
  final List<PathLessonNode> lessons;
}

class HomeProgressState {
  const HomeProgressState({
    required this.totalXp,
    required this.currentStreak,
    required this.todayMinutes,
    required this.dailyGoalMinutes,
    required this.todayLessonsCompleted,
    required this.dailyLessonsGoal,
    required this.totalLessonsCount,
    required this.completedLessonsCount,
    required this.units,
  });

  final int totalXp;
  final int currentStreak;
  final int todayMinutes;
  final int dailyGoalMinutes;
  final int todayLessonsCompleted;
  final int dailyLessonsGoal;
  final int totalLessonsCount;
  final int completedLessonsCount;
  final List<PathUnitSection> units;

  int get remainingLessonsCount =>
      (totalLessonsCount - completedLessonsCount).clamp(0, totalLessonsCount);

  double get dailyGoalProgress => dailyGoalMinutes <= 0
      ? 0
      : (todayMinutes / dailyGoalMinutes).clamp(0.0, 1.0);
}

int computeStreak(Set<String> activeDates, DateTime today) {
  final todayDate = DateTime(today.year, today.month, today.day);
  final todayKey = AppDatabase.formatDateKey(todayDate);
  final yesterdayDate = todayDate.subtract(const Duration(days: 1));
  final yesterdayKey = AppDatabase.formatDateKey(yesterdayDate);

  DateTime cursor;
  if (activeDates.contains(todayKey)) {
    cursor = todayDate;
  } else if (activeDates.contains(yesterdayKey)) {
    cursor = yesterdayDate;
  } else {
    return 0;
  }

  var streak = 0;
  while (activeDates.contains(AppDatabase.formatDateKey(cursor))) {
    streak += 1;
    cursor = cursor.subtract(const Duration(days: 1));
  }
  return streak;
}

class HomeProgressController extends AsyncNotifier<HomeProgressState> {
  @override
  Future<HomeProgressState> build() async {
    ref.watch(currentAccountIdProvider);
    ref.listen(_contentSyncProvider, (_, result) {
      if (!result.isLoading && result.value == true) unawaited(refresh());
    });
    return _load();
  }

  Future<void> refresh({bool syncContent = false}) async {
    final operationRef = ref;
    if (syncContent) {
      operationRef.invalidate(_contentSyncProvider);
      await operationRef.read(_contentSyncProvider.future);
    }
    if (!operationRef.mounted) return;
    final result = await AsyncValue.guard(_load);
    if (operationRef.mounted) state = result;
  }

  Future<HomeProgressState> _load() async {
    final db = ref.read(appDatabaseProvider);
    final accountId = ref.read(currentAccountIdProvider);
    final prefs = await SharedPreferences.getInstance();
    final dailyGoal =
        prefs.getInt(
          accountPreferenceKey(dailyGoalMinutesPrefKey, accountId),
        ) ??
        10;
    final dailyLessonsGoal =
        prefs.getInt(
          accountPreferenceKey(dailyLessonsGoalPrefKey, accountId),
        ) ??
        2;

    final units = await db.getCachedUnits();
    final bestAccuracy = await db.getBestAccuracyByLesson();
    final activities = await db.getAllDailyActivity();
    final lessonResults = await db.getAllLessonResults();

    final totalXp = activities.fold<int>(0, (sum, row) => sum + row.xp);
    final now = DateTime.now();
    final todayKey = AppDatabase.formatDateKey(now);
    final todayMinutes = activities
        .where((a) => a.activityDate == todayKey)
        .fold<int>(0, (sum, row) => sum + row.minutes);
    final todayLessonsCompleted = lessonResults
        .where(
          (r) => AppDatabase.formatDateKey(r.completedAt.toLocal()) == todayKey,
        )
        .map((r) => r.lessonId)
        .toSet()
        .length;
    final activeDates = activities
        .where((a) => a.xp > 0 || a.minutes > 0)
        .map((a) => a.activityDate)
        .toSet();
    final streak = computeStreak(activeDates, now);

    var previousCompleted = true;
    final sections = <PathUnitSection>[];
    for (final unit in units) {
      final lessons = await db.getCachedLessonsForUnit(unit.id);
      final nodes = <PathLessonNode>[];
      for (final lesson in lessons) {
        final accuracy = bestAccuracy[lesson.id];
        final isCompleted = accuracy != null;
        final LessonNodeState nodeState;
        if (isCompleted) {
          nodeState = LessonNodeState.completed;
          previousCompleted = true;
        } else if (previousCompleted) {
          nodeState = LessonNodeState.unlocked;
          previousCompleted = false;
        } else {
          nodeState = LessonNodeState.locked;
        }
        nodes.add(
          PathLessonNode(
            lesson: lesson,
            state: nodeState,
            bestAccuracy: accuracy,
          ),
        );
      }
      sections.add(PathUnitSection(unit: unit, lessons: nodes));
    }

    final totalLessonsCount = sections.fold<int>(
      0,
      (sum, s) => sum + s.lessons.length,
    );
    final completedLessonsCount = sections.fold<int>(
      0,
      (sum, s) =>
          sum +
          s.lessons.where((l) => l.state == LessonNodeState.completed).length,
    );

    return HomeProgressState(
      totalXp: totalXp,
      currentStreak: streak,
      todayMinutes: todayMinutes,
      dailyGoalMinutes: dailyGoal,
      todayLessonsCompleted: todayLessonsCompleted,
      dailyLessonsGoal: dailyLessonsGoal,
      totalLessonsCount: totalLessonsCount,
      completedLessonsCount: completedLessonsCount,
      units: sections,
    );
  }
}

final _contentSyncProvider = FutureProvider<bool>(
  (ref) => ref.watch(contentRepositoryProvider).syncPublishedContentOnline(),
);

final homeProgressProvider =
    AsyncNotifierProvider<HomeProgressController, HomeProgressState>(
      HomeProgressController.new,
    );
