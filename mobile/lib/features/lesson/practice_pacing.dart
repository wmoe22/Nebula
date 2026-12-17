import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../content/content_models.dart';

final practiceClockProvider = Provider<DateTime Function()>(
  (_) => DateTime.now,
);

int practiceTargetSeconds(QuestionItem question) => switch (question.type) {
  ExerciseType.kanjiDraw => 60,
  _ => switch (question.skill) {
    SkillType.vocab => 30,
    SkillType.grammar => 45,
    SkillType.reading => 90,
    SkillType.listening => 60,
  },
};

int pacingSeconds(Duration duration) =>
    (duration.inMilliseconds / Duration.millisecondsPerSecond).ceil();

int practiceTimeLimitSeconds(List<QuestionItem> questions) => questions.fold(
  0,
  (total, question) => total + practiceTargetSeconds(question),
);

class PracticeQuestionTiming {
  const PracticeQuestionTiming({
    required this.question,
    required this.duration,
    required this.correct,
  });

  final QuestionItem question;
  final Duration duration;
  final bool? correct;

  bool get overTarget =>
      duration > Duration(seconds: practiceTargetSeconds(question));
}

class PracticePacing {
  PracticePacing(this._now);

  final DateTime Function() _now;
  final List<PracticeQuestionTiming> _answers = [];
  DateTime? _startedAt;
  Duration _currentTime = Duration.zero;
  Duration _completedTime = Duration.zero;

  List<PracticeQuestionTiming> get answers => List.unmodifiable(_answers);

  Duration get _runningTime {
    final startedAt = _startedAt;
    if (startedAt == null) return Duration.zero;
    final duration = _now().difference(startedAt);
    return duration.isNegative ? Duration.zero : duration;
  }

  Duration get total => _completedTime + _currentTime + _runningTime;

  void resume() => _startedAt ??= _now();

  void pause() {
    _currentTime += _runningTime;
    _startedAt = null;
  }

  void record(
    QuestionItem question, {
    required bool? correct,
    Duration? limit,
  }) {
    pause();
    final remaining = limit == null ? _currentTime : limit - _completedTime;
    final duration = remaining.isNegative
        ? Duration.zero
        : _currentTime <= remaining
        ? _currentTime
        : remaining;
    _answers.add(
      PracticeQuestionTiming(
        question: question,
        duration: duration,
        correct: correct,
      ),
    );
    _completedTime += duration;
    _currentTime = Duration.zero;
  }
}
