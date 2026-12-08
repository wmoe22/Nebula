import '../content/content_models.dart';

class LessonSessionState {
  const LessonSessionState({
    required this.questions,
    this.currentIndex = 0,
    this.selectedAnswer = '',
    this.reorderedIndexes = const [],
    this.hasChecked = false,
    this.isCorrect = false,
    this.correctCount = 0,
    this.isFinished = false,
    this.timedOut = false,
  });

  final List<QuestionItem> questions;
  final int currentIndex;
  final String selectedAnswer;
  final List<int> reorderedIndexes;
  final bool hasChecked;
  final bool isCorrect;
  final int correctCount;
  final bool isFinished;
  final bool timedOut;

  QuestionItem? get currentQuestion =>
      currentIndex < questions.length ? questions[currentIndex] : null;

  bool get canCheck {
    final q = currentQuestion;
    if (q == null || hasChecked) return false;
    if (q.type == ExerciseType.sentenceReorder) {
      return reorderedIndexes.isNotEmpty;
    }
    return selectedAnswer.isNotEmpty;
  }

  double get progress =>
      questions.isEmpty ? 0 : (currentIndex + 1) / questions.length;

  int get accuracyPercent =>
      questions.isEmpty ? 0 : ((correctCount / questions.length) * 100).round();

  int get xpEarned => correctCount * 10 + (isFinished && !timedOut ? 20 : 0);

  int get unansweredCount =>
      questions.length - currentIndex - (hasChecked ? 1 : 0);

  LessonSessionState finishForTimeout() =>
      _copyWith(isFinished: true, timedOut: true);

  LessonSessionState selectOption(String option) {
    if (hasChecked) return this;
    return _copyWith(selectedAnswer: option);
  }

  LessonSessionState toggleWord(int index) {
    if (hasChecked) return this;
    final next = reorderedIndexes.contains(index)
        ? reorderedIndexes.where((selected) => selected != index).toList()
        : [...reorderedIndexes, index];
    return _copyWith(reorderedIndexes: next);
  }

  LessonSessionState clearWords() {
    if (hasChecked) return this;
    return _copyWith(reorderedIndexes: const []);
  }

  LessonSessionState checkAnswer() {
    final q = currentQuestion;
    if (q == null || hasChecked) return this;
    final submitted = q.type == ExerciseType.sentenceReorder
        ? reorderedIndexes.map((index) => q.options[index]).join(' ')
        : selectedAnswer;
    final ok = submitted.trim() == q.correctAnswer.trim();
    return _copyWith(
      hasChecked: true,
      isCorrect: ok,
      correctCount: ok ? correctCount + 1 : correctCount,
    );
  }

  LessonSessionState advance() {
    if (currentIndex + 1 >= questions.length) {
      return _copyWith(isFinished: true);
    }
    return _copyWith(
      currentIndex: currentIndex + 1,
      selectedAnswer: '',
      reorderedIndexes: const [],
      hasChecked: false,
      isCorrect: false,
    );
  }

  LessonSessionState _copyWith({
    int? currentIndex,
    String? selectedAnswer,
    List<int>? reorderedIndexes,
    bool? hasChecked,
    bool? isCorrect,
    int? correctCount,
    bool? isFinished,
    bool? timedOut,
  }) {
    return LessonSessionState(
      questions: questions,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
      reorderedIndexes: reorderedIndexes ?? this.reorderedIndexes,
      hasChecked: hasChecked ?? this.hasChecked,
      isCorrect: isCorrect ?? this.isCorrect,
      correctCount: correctCount ?? this.correctCount,
      isFinished: isFinished ?? this.isFinished,
      timedOut: timedOut ?? this.timedOut,
    );
  }
}
