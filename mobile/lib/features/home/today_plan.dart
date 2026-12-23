import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/db/app_database.dart';
import '../auth/auth_controller.dart';
import '../content/content_models.dart';

enum TodayPlanTask { diagnostic, review, focusedPractice, mixedPractice, done }

TodayPlanTask recommendTodayTask({
  required bool diagnosticCompleted,
  required bool completedToday,
  required int reviewsDue,
  required SkillType? weakSkill,
}) {
  if (!diagnosticCompleted) return TodayPlanTask.diagnostic;
  if (completedToday) return TodayPlanTask.done;
  if (reviewsDue > 0) return TodayPlanTask.review;
  if (weakSkill != null) return TodayPlanTask.focusedPractice;
  return TodayPlanTask.mixedPractice;
}

String _completionKey(String? accountId) =>
    accountPreferenceKey('today_plan_completed_date', accountId);

final todayPlanCompletionProvider = FutureProvider<String?>((ref) async {
  final accountId = ref.watch(currentAccountIdProvider);
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(_completionKey(accountId));
});

Future<void> recordTodayPlanCompletion(
  String? accountId,
  DateTime completedAt,
) async {
  final prefs = await SharedPreferences.getInstance();
  final saved = await prefs.setString(
    _completionKey(accountId),
    AppDatabase.formatDateKey(completedAt),
  );
  if (!saved) throw StateError('Could not save today’s progress.');
}
