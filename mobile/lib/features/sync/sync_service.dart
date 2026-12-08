import 'dart:convert';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../../core/db/app_database.dart';
import '../auth/auth_controller.dart';
import '../home/progress_repository.dart';
import '../onboarding/onboarding_controller.dart';

const _batchSize = 500;
final _uuid = RegExp(r'^[0-9a-fA-F]{8}-(?:[0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}$');

typedef AccessTokenProvider = Future<String?> Function();

class SyncService {
  SyncService({
    required this.db,
    http.Client? httpClient,
    AccessTokenProvider? tokenProvider,
    this.enabledOverride,
    this.accountId,
  }) : _http = httpClient ?? http.Client(),
       _tokenProvider = tokenProvider ?? _defaultAccessToken;

  final AppDatabase db;
  final http.Client _http;
  final AccessTokenProvider _tokenProvider;
  Future<bool>? _inFlight;

  /// Test seam: overrides the AppConfig.hasSupabase gate when set.
  final bool? enabledOverride;
  final String? accountId;

  static Future<String?> _defaultAccessToken() async {
    return Supabase.instance.client.auth.currentSession?.accessToken;
  }

  Future<bool> syncIfAuthenticated() {
    return _inFlight ??= _sync().whenComplete(() => _inFlight = null);
  }

  Future<bool> _sync() async {
    if (!(enabledOverride ?? AppConfig.hasSupabase)) return false;

    try {
      final token = await _tokenProvider();
      if (token == null) return false;
      final uri = Uri.parse('${AppConfig.apiBaseUrl}/progress/sync');
      final prefs = await SharedPreferences.getInstance();
      final examDate = prefs.getString(
        accountPreferenceKey(examDatePrefKey, accountId),
      );
      final dailyGoal = prefs.getInt(
        accountPreferenceKey(dailyGoalMinutesPrefKey, accountId),
      );

      final lessons = (await db.getAllLessonResults())
          .where((lesson) => _uuid.hasMatch(lesson.lessonId))
          .toList();
      final attempts = await db.getUnsyncedQuestionAttempts();
      final days = await db.getAllDailyActivity();
      final size = max(
        1,
        max(lessons.length, max(attempts.length, days.length)),
      );

      for (var start = 0; start < size; start += _batchSize) {
        final batchAttempts = _batch(attempts, start);
        final response = await _http
            .post(
              uri,
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
              body: jsonEncode({
                'exam_date': examDate,
                'daily_goal': dailyGoal,
                'lesson_results': [
                  for (final lesson in _batch(lessons, start))
                    {
                      'id': lesson.id,
                      'lesson_id': lesson.lessonId,
                      'xp': lesson.xp,
                      'accuracy': lesson.accuracy,
                      'completed_at': lesson.completedAt
                          .toUtc()
                          .toIso8601String(),
                    },
                ],
                'question_attempts': [
                  for (final attempt in batchAttempts)
                    {
                      'id': attempt.id,
                      'question_id': attempt.questionId,
                      'correct': attempt.correct,
                      'attempted_at': attempt.attemptedAt
                          .toUtc()
                          .toIso8601String(),
                      'next_review_at': attempt.nextReviewAt
                          ?.toUtc()
                          .toIso8601String(),
                      'review_stage': attempt.reviewStage,
                    },
                ],
                'daily_activity': [
                  for (final day in _batch(days, start))
                    {
                      'activity_date': day.activityDate,
                      'xp': day.xp,
                      'minutes': day.minutes,
                    },
                ],
              }),
            )
            .timeout(const Duration(seconds: 12));
        if (response.statusCode != 200) return false;
        await db.markQuestionAttemptsSynced(
          batchAttempts.map((attempt) => attempt.id).toList(),
        );
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  Iterable<T> _batch<T>(List<T> items, int start) =>
      items.skip(start).take(_batchSize);
}

final syncServiceProvider = Provider<SyncService>((ref) {
  return SyncService(
    db: ref.watch(appDatabaseProvider),
    accountId: ref.watch(currentAccountIdProvider),
  );
});
