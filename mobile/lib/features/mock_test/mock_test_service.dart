import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../../core/db/app_database.dart';
import '../auth/auth_controller.dart';
import '../content/content_models.dart';
import '../progress/readiness_repository.dart';
import '../study_guides/study_hub_repository.dart';

enum N5Section {
  vocabulary,
  grammarReading,
  listening;

  static N5Section fromSkill(SkillType skill) {
    switch (skill) {
      case SkillType.vocab:
        return N5Section.vocabulary;
      case SkillType.grammar:
      case SkillType.reading:
        return N5Section.grammarReading;
      case SkillType.listening:
        return N5Section.listening;
    }
  }
}

class MockQuestionReview {
  const MockQuestionReview({
    required this.question,
    required this.userAnswer,
    required this.correctAnswer,
    required this.isCorrect,
    required this.explanationMy,
    this.explanationEn = '',
    this.errorCause,
    this.conceptId,
    this.vocabIds = const [],
    this.choiceRationales = const {},
    this.elapsedSeconds,
  });

  final QuestionItem question;
  final String userAnswer;
  final String correctAnswer;
  final bool isCorrect;
  final String explanationMy;
  final String explanationEn;
  final String? errorCause;
  final String? conceptId;
  final List<String> vocabIds;
  final Map<String, String> choiceRationales;
  final int? elapsedSeconds;
}

class MockTestSessionData {
  const MockTestSessionData({
    required this.id,
    required this.durationSeconds,
    required this.questions,
    required this.isRemote,
    this.mode = 'standard',
  });

  final String? id;
  final int durationSeconds;
  final List<QuestionItem> questions;
  final bool isRemote;
  final String mode;
}

class MockSkillBreakdown {
  const MockSkillBreakdown({required this.correct, required this.total});

  final int correct;
  final int total;
}

class MockTestResultData {
  const MockTestResultData({
    required this.score,
    required this.total,
    required this.breakdown,
    this.reviews = const [],
    this.timeSpentSeconds = const {},
    this.passProbability,
    this.causeBreakdown = const {},
    this.weakConcepts = const [],
    this.paywallRequired = false,
  });

  final int score;
  final int total;
  final Map<SkillType, MockSkillBreakdown> breakdown;
  final List<MockQuestionReview> reviews;
  final Map<String, int> timeSpentSeconds;
  final int? passProbability;
  final Map<String, int> causeBreakdown;
  final List<WeakConceptItem> weakConcepts;
  final bool paywallRequired;

  int get effectivePassProbability =>
      passProbability ??
      (total == 0 ? 0 : ((score / total) * 100).round().clamp(5, 99));

  int get averageSecondsPerQuestion {
    if (timeSpentSeconds.isEmpty) return 0;
    final sum = timeSpentSeconds.values.fold<int>(0, (a, b) => a + b);
    return (sum / timeSpentSeconds.length).round();
  }

  List<String> get slowQuestionIds => [
    for (final entry in timeSpentSeconds.entries)
      if (entry.value > 45) entry.key,
  ];

  MockTestResultData withTimeSpent(Map<String, int> pacing) =>
      MockTestResultData(
        score: score,
        total: total,
        breakdown: breakdown,
        reviews: reviews,
        timeSpentSeconds: pacing,
        passProbability: passProbability,
        causeBreakdown: causeBreakdown,
        weakConcepts: weakConcepts,
        paywallRequired: paywallRequired,
      );

  int get percent => total == 0 ? 0 : ((score / total) * 100).round();

  List<MockQuestionReview> get missedReviews =>
      reviews.where((r) => !r.isCorrect).toList();

  Map<N5Section, MockSkillBreakdown> get sectionBreakdown {
    final result = <N5Section, ({int correct, int total})>{
      for (final s in N5Section.values) s: (correct: 0, total: 0),
    };
    for (final entry in breakdown.entries) {
      final section = N5Section.fromSkill(entry.key);
      final prev = result[section]!;
      result[section] = (
        correct: prev.correct + entry.value.correct,
        total: prev.total + entry.value.total,
      );
    }
    return {
      for (final entry in result.entries)
        entry.key: MockSkillBreakdown(
          correct: entry.value.correct,
          total: entry.value.total,
        ),
    };
  }
}

List<QuestionItem> sampleLocalMockQuestions(
  List<QuestionItem> pool, {
  int limit = 20,
}) {
  final bySkill = <SkillType, List<QuestionItem>>{
    for (final s in SkillType.values) s: <QuestionItem>[],
  };
  for (final q in pool) {
    if (q.type == ExerciseType.kanjiDraw) continue;
    bySkill[q.skill]!.add(q);
  }

  final ordered = <SkillType, List<QuestionItem>>{};
  for (final entry in bySkill.entries) {
    final seenTags = <String>{};
    final primary = <QuestionItem>[];
    final secondary = <QuestionItem>[];
    for (final q in entry.value) {
      if (q.grammarTag.isNotEmpty && seenTags.add(q.grammarTag)) {
        primary.add(q);
      } else {
        secondary.add(q);
      }
    }
    ordered[entry.key] = [...primary, ...secondary];
  }

  final selected = <QuestionItem>[];
  while (selected.length < limit) {
    var added = false;
    for (final skill in SkillType.values) {
      final bucket = ordered[skill]!;
      if (bucket.isNotEmpty && selected.length < limit) {
        selected.add(bucket.removeAt(0));
        added = true;
      }
    }
    if (!added) break;
  }
  selected.sort(
    (a, b) => N5Section.fromSkill(
      a.skill,
    ).index.compareTo(N5Section.fromSkill(b.skill).index),
  );
  return selected;
}

MockTestResultData scoreLocalMockTest(
  List<QuestionItem> questions,
  Map<String, String> answers,
) {
  final counts = <SkillType, ({int correct, int total})>{
    for (final s in SkillType.values) s: (correct: 0, total: 0),
  };

  final reviews = <MockQuestionReview>[];
  var score = 0;
  for (final q in questions) {
    final submitted = (answers[q.id] ?? '').trim();
    final ok = submitted.isNotEmpty && submitted == q.correctAnswer.trim();
    final prev = counts[q.skill]!;
    counts[q.skill] = (
      correct: prev.correct + (ok ? 1 : 0),
      total: prev.total + 1,
    );
    if (ok) score += 1;
    reviews.add(
      MockQuestionReview(
        question: q,
        userAnswer: submitted,
        correctAnswer: q.correctAnswer,
        isCorrect: ok,
        explanationMy: q.explanationMy,
      ),
    );
  }

  return MockTestResultData(
    score: score,
    total: questions.length,
    breakdown: {
      for (final entry in counts.entries)
        entry.key: MockSkillBreakdown(
          correct: entry.value.correct,
          total: entry.value.total,
        ),
    },
    reviews: reviews,
  );
}

class MockTestUpgradeRequired implements Exception {
  const MockTestUpgradeRequired();
}

class MockTestRequestFailed implements Exception {
  const MockTestRequestFailed(this.statusCode);

  final int statusCode;

  @override
  String toString() => 'Mock test request failed (HTTP $statusCode)';
}

class MockTestRepository {
  MockTestRepository({required this.db, http.Client? httpClient})
    : _http = httpClient ?? http.Client();

  final AppDatabase db;
  final http.Client _http;

  String? get _accessToken => AppConfig.hasSupabase
      ? Supabase.instance.client.auth.currentSession?.accessToken
      : null;

  Future<MockTestSessionData> generate({
    int questionCount = 20,
    int durationSeconds = 900,
    String mode = 'standard',
  }) async {
    final token = _accessToken;
    if (token == null) {
      return MockTestSessionData(
        id: null,
        durationSeconds: durationSeconds,
        questions: const [],
        isRemote: false,
        mode: mode,
      );
    }

    final body = await _post('/mock-tests/generate', token, {
      'question_count': questionCount,
      'duration_seconds': durationSeconds,
      'mode': mode,
    });
    final questions = (body['questions'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map(
          (question) => QuestionItem.fromJson({
            ...question,
            'sort_order': 0,
            'correct_answer': '',
            'explanation_my': '',
          }),
        )
        .toList();
    return MockTestSessionData(
      id: body['id'] as String,
      durationSeconds: (body['duration_seconds'] as num).toInt(),
      questions: questions,
      isRemote: true,
      mode: (body['mode'] as String?) ?? mode,
    );
  }

  Future<MockTestResultData> submit(
    MockTestSessionData session,
    Map<String, String> answers, {
    Map<String, int> timingsSeconds = const {},
  }) async {
    final MockTestResultData result;
    final String attemptBatchId;
    if (!session.isRemote) {
      attemptBatchId = DateTime.now().microsecondsSinceEpoch.toString();
      result = scoreLocalMockTest(session.questions, answers);
    } else {
      final sessionId = session.id;
      final token = _accessToken;
      if (sessionId == null || token == null) {
        throw StateError(
          'An authenticated session is required to submit this mock.',
        );
      }
      attemptBatchId = sessionId;
      final body = await _post('/mock-tests/$sessionId/submit', token, {
        'answers': answers,
        'timings_seconds': timingsSeconds,
      });
      result = _resultFromServer(body, session.questions);
    }

    await _recordAttempts(
      attemptBatchId,
      result.reviews,
      synced: session.isRemote,
    );
    return result;
  }

  Future<Map<String, dynamic>> _post(
    String path,
    String token,
    Map<String, Object?> body,
  ) async {
    final response = await _http
        .post(
          Uri.parse('${AppConfig.apiBaseUrl}$path'),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 10));
    if (response.statusCode == 402) throw const MockTestUpgradeRequired();
    if (response.statusCode != 200) {
      throw MockTestRequestFailed(response.statusCode);
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  MockTestResultData _resultFromServer(
    Map<String, dynamic> body,
    List<QuestionItem> questions,
  ) {
    final questionById = {
      for (final question in questions) question.id: question,
    };
    final reviews = [
      for (final row
          in (body['review_items'] as List<dynamic>? ?? const [])
              .cast<Map<String, dynamic>>())
        if (questionById[row['question_id']] case final question?)
          _reviewFromServer(row, question),
    ];
    final rawBreakdown = body['skill_breakdown'] as Map<String, dynamic>;
    final rawCauses =
        body['cause_breakdown'] as Map<String, dynamic>? ?? const {};
    return MockTestResultData(
      score: (body['score'] as num).toInt(),
      total: (body['total'] as num).toInt(),
      breakdown: {
        for (final skill in SkillType.values)
          skill: MockSkillBreakdown(
            correct:
                (rawBreakdown[skill.wireValue]?['correct'] as num?)?.toInt() ??
                0,
            total:
                (rawBreakdown[skill.wireValue]?['total'] as num?)?.toInt() ?? 0,
          ),
      },
      reviews: reviews,
      passProbability: (body['pass_probability'] as num?)?.toInt(),
      causeBreakdown: {
        for (final entry in rawCauses.entries)
          entry.key: (entry.value as num).toInt(),
      },
      weakConcepts: [
        for (final entry
            in (body['weak_concepts'] as List<dynamic>? ?? const [])
                .cast<Map<String, dynamic>>())
          WeakConceptItem.fromJson(entry),
      ],
      paywallRequired: body['paywall_required'] == true,
    );
  }

  MockQuestionReview _reviewFromServer(
    Map<String, dynamic> row,
    QuestionItem question,
  ) {
    final correctAnswer = (row['correct_answer'] ?? '').toString();
    final explanationMy = (row['explanation_my'] ?? row['explanation'] ?? '')
        .toString();
    final explanationEn = (row['explanation_en'] ?? '').toString();
    final userAnswer = (row['submitted_choice'] ?? row['user_answer'] ?? '')
        .toString();
    final rationale = row['distractor_rationale']?.toString();
    return MockQuestionReview(
      question: question.withAnswer(
        correctAnswer,
        explanationMy,
        englishExplanation: explanationEn.isEmpty ? null : explanationEn,
      ),
      userAnswer: userAnswer,
      correctAnswer: correctAnswer,
      isCorrect: row['is_correct'] == true,
      explanationMy: explanationMy,
      explanationEn: explanationEn,
      errorCause: row['error_cause']?.toString(),
      conceptId: row['concept_id']?.toString(),
      vocabIds: [
        for (final value in (row['vocab_ids'] as List<dynamic>? ?? const []))
          value.toString(),
      ],
      choiceRationales: {
        if (rationale != null && userAnswer.isNotEmpty) userAnswer: rationale,
        for (final entry
            in (row['choice_rationales'] as Map<String, dynamic>? ?? const {})
                .entries)
          entry.key: entry.value.toString(),
      },
      elapsedSeconds: (row['elapsed_seconds'] as num?)?.toInt(),
    );
  }

  Future<void> _recordAttempts(
    String attemptBatchId,
    List<MockQuestionReview> reviews, {
    required bool synced,
  }) async {
    try {
      await db.transaction(() async {
        for (final review in reviews) {
          if (review.userAnswer.trim().isEmpty ||
              review.correctAnswer.isEmpty) {
            continue;
          }
          final question = review.question;
          if (!review.isCorrect) await db.upsertCachedQuestion(question);
          await db.recordQuestionAttempt(
            attemptId: 'mock_${attemptBatchId}_${question.id}',
            questionId: question.id,
            skill: question.skill.wireValue,
            correct: review.isCorrect,
            synced: synced,
          );
        }
      });
    } catch (error, stack) {
      // The server result stays available if the local progress store fails.
      developer.log(
        'Could not save mock attempts',
        name: 'mock_test',
        error: error,
        stackTrace: stack,
      );
    }
  }
}

final mockTestRepositoryProvider = Provider<MockTestRepository>((ref) {
  return MockTestRepository(db: ref.watch(appDatabaseProvider));
});

class MockTestHistoryEntry {
  const MockTestHistoryEntry({
    required this.completedAtIso,
    required this.score,
    required this.total,
    required this.percent,
    required this.predictedN5Score,
  });

  final String completedAtIso;
  final int score;
  final int total;
  final int percent;
  final int predictedN5Score;

  Map<String, dynamic> toJson() => {
    'completed_at_iso': completedAtIso,
    'score': score,
    'total': total,
    'percent': percent,
    'predicted_n5_score': predictedN5Score,
  };

  factory MockTestHistoryEntry.fromJson(Map<String, dynamic> json) {
    return MockTestHistoryEntry(
      completedAtIso: (json['completed_at_iso'] as String?) ?? '',
      score: (json['score'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
      percent: (json['percent'] as num?)?.toInt() ?? 0,
      predictedN5Score: (json['predicted_n5_score'] as num?)?.toInt() ?? 0,
    );
  }
}

const _mockHistoryKey = 'mock_test_history_v1';

class MockTestHistoryNotifier extends Notifier<List<MockTestHistoryEntry>> {
  @override
  List<MockTestHistoryEntry> build() {
    _restore(ref, ref.watch(currentAccountIdProvider));
    return const [];
  }

  Future<void> _restore(Ref operationRef, String? accountId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(
      accountPreferenceKey(_mockHistoryKey, accountId),
    );
    if (!operationRef.mounted || state.isNotEmpty) return;
    if (raw == null || raw.isEmpty) return;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      state = [
        for (final item in list.whereType<Map<String, dynamic>>())
          MockTestHistoryEntry.fromJson(item),
      ];
    } catch (_) {}
  }

  Future<void> addEntry(MockTestResultData result) async {
    final accountId = ref.read(currentAccountIdProvider);
    final entry = MockTestHistoryEntry(
      completedAtIso: DateTime.now().toUtc().toIso8601String(),
      score: result.score,
      total: result.total,
      percent: result.percent,
      predictedN5Score: ((result.percent / 100) * kN5MaxScore).round(),
    );
    final next = [entry, ...state].take(20).toList();
    state = next;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      accountPreferenceKey(_mockHistoryKey, accountId),
      jsonEncode([for (final e in next) e.toJson()]),
    );
  }
}

final mockTestHistoryProvider =
    NotifierProvider<MockTestHistoryNotifier, List<MockTestHistoryEntry>>(
      MockTestHistoryNotifier.new,
    );
