import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../catalog/ged_catalog.dart';
import '../practice/ged_saved_run.dart';

enum GedSessionKind { practice, timedPractice }

const gedMinimumGoalScore = 580;
const gedMaximumGoalScore = 800;

enum GedScoreBand {
  belowPassing(100, 144),
  passing(145, 164),
  collegeReady(165, 174),
  collegeReadyCredit(175, 200);

  const GedScoreBand(this.minimum, this.maximum);

  final int minimum;
  final int maximum;

  static GedScoreBand forScore(int score) => values.firstWhere(
    (band) => score >= band.minimum && score <= band.maximum,
  );
}

class GedSessionAnswer {
  const GedSessionAnswer({
    required this.questionId,
    required this.response,
    required this.outcome,
    this.isScored,
    required this.time,
  });

  final String questionId;
  final String? response;
  final GedAnswerOutcome outcome;
  // Older reports did not distinguish skipped essays from skipped scored items.
  final bool? isScored;
  final Duration? time;

  Map<String, Object?> toJson() => {
    'questionId': questionId,
    'response': response,
    'outcome': outcome.name,
    if (isScored != null) 'isScored': isScored,
    'timeMicros': time?.inMicroseconds,
  };

  static GedSessionAnswer? _fromJson(Object? json) {
    if (json
        case {
          'questionId': final String questionId,
          'response': final Object? response,
          'outcome': final String name,
          'timeMicros': final Object? time,
        }
        when (response == null || response is String) &&
            (time == null || (time is int && time >= 0))) {
      final outcome = GedAnswerOutcome.values.asNameMap()[name];
      if (outcome == null) return null;
      return GedSessionAnswer(
        questionId: questionId,
        response: response as String?,
        outcome: outcome,
        isScored: json['isScored'] is bool ? json['isScored'] as bool : null,
        time: time is int ? Duration(microseconds: time) : null,
      );
    }
    return null;
  }
}

class GedSessionResult {
  GedSessionResult({
    required this.kind,
    required this.subject,
    required this.topic,
    required this.completedAt,
    required this.timeExpired,
    required List<GedSessionAnswer> answers,
  }) : answers = List.unmodifiable(answers);

  final GedSessionKind kind;
  final GedSubject subject;
  final String? topic;
  final DateTime completedAt;
  final bool timeExpired;
  final List<GedSessionAnswer> answers;

  int get correct => answers
      .where((answer) => answer.outcome == GedAnswerOutcome.correct)
      .length;

  int get scoredTotal => answers.where((answer) {
    switch (answer.outcome) {
      case GedAnswerOutcome.correct:
      case GedAnswerOutcome.incorrect:
        return true;
      case GedAnswerOutcome.unanswered:
        return kind == GedSessionKind.timedPractice && answer.isScored == true;
      case GedAnswerOutcome.selfReview:
        return false;
    }
  }).length;

  int? get scorePercent {
    final total = scoredTotal;
    return total == 0 ? null : (correct * 100 / total).round();
  }

  Map<String, Object?> toJson() => {
    'kind': kind.name,
    'subject': subject.name,
    'topic': topic,
    'completedAt': completedAt.toUtc().toIso8601String(),
    'timeExpired': timeExpired,
    'answers': answers,
  };

  static GedSessionResult? _fromJson(Object? json) {
    if (json case {
      'kind': final String kindName,
      'subject': final String subjectName,
      'topic': final Object? topic,
      'completedAt': final String date,
      'timeExpired': final bool timeExpired,
      'answers': final List<Object?> entries,
    } when topic == null || topic is String) {
      final kind = kindName == 'fullTest'
          ? GedSessionKind.timedPractice
          : GedSessionKind.values.asNameMap()[kindName];
      final subject = GedSubject.values.asNameMap()[subjectName];
      final completedAt = DateTime.tryParse(date);
      if (kind == null || subject == null || completedAt == null) return null;
      final answers = <GedSessionAnswer>[];
      for (final entry in entries) {
        final answer = GedSessionAnswer._fromJson(entry);
        if (answer == null) return null;
        answers.add(answer);
      }
      return GedSessionResult(
        kind: kind,
        subject: subject,
        topic: topic as String?,
        completedAt: completedAt,
        timeExpired: timeExpired,
        answers: answers,
      );
    }
    return null;
  }
}

class GedProgress {
  const GedProgress({
    this.exposed = const {},
    this.runs = const {},
    this.answered = const {},
    this.responses = const {},
    this.outcomes = const {},
    this.diagnosticOffered = false,
    this.diagnosticCompleted = false,
    this.diagnosticCorrect,
    this.diagnosticTotal,
    this.diagnosticResult,
    this.examDate,
    this.remindersEnabled = false,
    this.reminderMinutes = 19 * 60,
    this.goalScore,
    this.officialScores = const {},
    this.history = const [],
  });

  final Set<String> exposed;
  final Map<String, GedSavedRun> runs;
  final Set<String> answered;
  final Map<String, String> responses;
  final Map<String, GedAnswerOutcome> outcomes;

  GedAnswerOutcome outcomeFor(GedQuestion question) {
    final response = responses[question.id];
    if (!question.needsContent) return question.solution.assess(response);
    return outcomes[question.id] ?? GedAnswerOutcome.unanswered;
  }

  final bool diagnosticOffered;
  final bool diagnosticCompleted;
  final int? diagnosticCorrect;
  final int? diagnosticTotal;
  final GedSavedRun? diagnosticResult;
  final DateTime? examDate;
  final bool remindersEnabled;
  final int reminderMinutes;
  final int? goalScore;
  final Map<GedSubject, int> officialScores;
  final List<GedSessionResult> history;

  GedSessionResult? get latestTimedPractice => history
      .where((result) => result.kind == GedSessionKind.timedPractice)
      .firstOrNull;

  GedProgress copyWith({
    Set<String>? exposed,
    Map<String, GedSavedRun>? runs,
    Set<String>? answered,
    Map<String, String>? responses,
    Map<String, GedAnswerOutcome>? outcomes,
    bool? diagnosticOffered,
    bool? diagnosticCompleted,
    int? diagnosticCorrect,
    int? diagnosticTotal,
    GedSavedRun? diagnosticResult,
    DateTime? examDate,
    bool? remindersEnabled,
    int? reminderMinutes,
    int? goalScore,
    Map<GedSubject, int>? officialScores,
    List<GedSessionResult>? history,
  }) => GedProgress(
    exposed: exposed == null ? this.exposed : Set.unmodifiable(exposed),
    runs: runs == null ? this.runs : Map.unmodifiable(runs),
    answered: answered == null ? this.answered : Set.unmodifiable(answered),
    outcomes: outcomes == null ? this.outcomes : Map.unmodifiable(outcomes),
    responses: responses == null ? this.responses : Map.unmodifiable(responses),
    diagnosticOffered: diagnosticOffered ?? this.diagnosticOffered,
    diagnosticCompleted: diagnosticCompleted ?? this.diagnosticCompleted,
    diagnosticCorrect: diagnosticCorrect ?? this.diagnosticCorrect,
    diagnosticTotal: diagnosticTotal ?? this.diagnosticTotal,
    diagnosticResult: diagnosticResult ?? this.diagnosticResult,
    examDate: examDate ?? this.examDate,
    remindersEnabled: remindersEnabled ?? this.remindersEnabled,
    reminderMinutes: reminderMinutes ?? this.reminderMinutes,
    goalScore: goalScore ?? this.goalScore,
    officialScores: officialScores == null
        ? this.officialScores
        : Map.unmodifiable(officialScores),
    history: history == null ? this.history : List.unmodifiable(history),
  );

  Future<void> save(String accountId) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _key(accountId),
      jsonEncode({
        'exposed': exposed.toList()..sort(),
        'runs': runs,
        'answered': answered.toList()..sort(),
        'responses': responses,
        'outcomes': outcomes.map((id, value) => MapEntry(id, value.name)),
        'diagnosticOffered': diagnosticOffered,
        'diagnosticCompleted': diagnosticCompleted,
        'diagnosticCorrect': diagnosticCorrect,
        'diagnosticTotal': diagnosticTotal,
        'diagnosticResult': diagnosticResult?.toJson(),
        'examDate': examDate?.toIso8601String(),
        'remindersEnabled': remindersEnabled,
        'reminderMinutes': reminderMinutes,
        'goalScore': goalScore,
        'officialScores': {
          for (final entry in officialScores.entries)
            entry.key.name: entry.value,
        },
        'history': history,
      }),
    );
    if (!saved) throw StateError('Could not save GED practice progress.');
  }
}

Future<GedProgress> loadGedProgress(String accountId) async {
  final preferences = await SharedPreferences.getInstance();
  final stored = preferences.getString(_key(accountId));
  if (stored == null) return const GedProgress();
  final Object? decoded = jsonDecode(stored);
  if (decoded
      case {
        'answered': final List<Object?> answered,
        'diagnosticOffered': final bool offered,
        'diagnosticCompleted': final bool completed,
        'diagnosticCorrect': final Object? correct,
      }
      when answered.every((id) => id is String) &&
          (correct == null || (correct is int && correct >= 0))) {
    final responses = decoded['responses'] ?? const <String, String>{};
    if (responses is! Map<String, Object?> ||
        responses.values.any((response) => response is! String)) {
      throw const FormatException('Invalid saved GED responses.');
    }
    final diagnosticTotal = decoded['diagnosticTotal'];
    final examDate = decoded['examDate'];
    final reminderMinutes = decoded['reminderMinutes'];
    final goalScore = decoded['goalScore'];
    final storedScores = decoded['officialScores'];
    final officialScores = <GedSubject, int>{
      if (storedScores is Map<String, Object?>)
        for (final subject in GedSubject.values)
          if (storedScores[subject.name] case final int score
              when score >= GedScoreBand.belowPassing.minimum &&
                  score <= GedScoreBand.collegeReadyCredit.maximum)
            subject: score,
    };
    final history = decoded['history'];
    final savedHistory = history is List<Object?>
        ? history.map(GedSessionResult._fromJson).nonNulls.toList()
        : <GedSessionResult>[];
    final diagnostic = GedSavedRun.parse(decoded['diagnosticResult']);
    // Older saves have submission grades in reports and diagnostic results.
    final outcomes = <String, GedAnswerOutcome>{
      if (diagnostic != null && diagnostic.correctIds != null)
        for (final id in diagnostic.ids)
          if (diagnostic.responses[id] == responses[id] &&
              responses[id] != null)
            id: diagnostic.correctIds!.contains(id)
                ? GedAnswerOutcome.correct
                : GedAnswerOutcome.incorrect,
      for (final result in savedHistory.reversed)
        for (final answer in result.answers)
          if (answer.response != null &&
              answer.response == responses[answer.questionId])
            answer.questionId: answer.outcome,
      if (decoded['outcomes'] case final Map<String, Object?> stored)
        for (final entry in stored.entries)
          entry.key: ?GedAnswerOutcome.values.asNameMap()[entry.value],
    };
    return GedProgress(
      outcomes: outcomes,
      exposed: {
        ...answered.cast<String>(),
        if (decoded['exposed'] case final List<Object?> ids)
          ...ids.whereType<String>(),
        for (final result in savedHistory)
          for (final answer in result.answers)
            if (answer.response != null || answer.time != null)
              answer.questionId,
      },
      runs: {
        if (decoded['runs'] case final Map<String, Object?> runs)
          for (final entry in runs.entries)
            if (GedSavedRun.parse(entry.value) case final GedSavedRun run)
              entry.key: run,
      },
      answered: Set.unmodifiable(answered.cast<String>()),
      responses: Map.unmodifiable(responses.cast<String, String>()),
      diagnosticOffered: offered,
      diagnosticCompleted: completed,
      diagnosticResult: diagnostic,
      diagnosticCorrect: correct is int ? correct : null,
      diagnosticTotal: diagnosticTotal is int && diagnosticTotal > 0
          ? diagnosticTotal
          : null,
      examDate: examDate is String ? DateTime.tryParse(examDate) : null,
      remindersEnabled: decoded['remindersEnabled'] == true,
      reminderMinutes:
          reminderMinutes is int &&
              reminderMinutes >= 0 &&
              reminderMinutes < 1440
          ? reminderMinutes
          : 19 * 60,
      goalScore:
          goalScore is int &&
              goalScore >= gedMinimumGoalScore &&
              goalScore <= gedMaximumGoalScore
          ? goalScore
          : null,
      officialScores: Map.unmodifiable(officialScores),
      history: List.unmodifiable(savedHistory),
    );
  }
  throw const FormatException('Invalid saved GED practice progress.');
}

String _key(String accountId) => 'ged_practice_v1.$accountId';
