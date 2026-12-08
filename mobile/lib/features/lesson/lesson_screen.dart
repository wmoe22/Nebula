import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/db/app_database.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../content/content_models.dart';
import '../home/progress_repository.dart';
import '../mistakes/mistake_bank_repository.dart';
import '../progress/readiness_repository.dart';
import '../sync/sync_service.dart';
import 'lesson_controller.dart';
import 'question_report_service.dart';
import 'widgets/exercise_widgets.dart';

class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({
    super.key,
    required this.lessonId,
    this.initialQuestions,
    this.isReviewSession = false,
    this.timeLimitSeconds,
  });

  final String lessonId;
  final List<QuestionItem>? initialQuestions;
  final bool isReviewSession;
  final int? timeLimitSeconds;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  LessonSessionState? _session;
  List<StudyCard> _studyCards = const [];
  bool _inLearnPhase = false;
  int _cardIndex = 0;
  bool _loading = true;
  bool _loadFailed = false;
  bool _confirmingExit = false;
  bool _savingResult = false;
  bool _savedResult = false;
  bool _saveFailed = false;
  final DateTime _startedAt = DateTime.now();
  Timer? _timer;
  int? _remainingSeconds;
  final Map<String, Set<String>> _eliminatedByQuestion = {};

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.timeLimitSeconds;
    _loadQuestions();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimerIfNeeded() {
    final duration = widget.timeLimitSeconds;
    if (_timer != null || duration == null) return;
    if (_inLearnPhase || _session == null || _session!.questions.isEmpty) {
      return;
    }
    if (_session!.isFinished) return;
    final deadline = DateTime.now().add(Duration(seconds: duration));
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _session == null || _session!.isFinished) {
        timer.cancel();
        return;
      }
      final previous = _remainingSeconds ?? duration;
      final remaining =
          (deadline.difference(DateTime.now()).inMilliseconds /
                  Duration.millisecondsPerSecond)
              .ceil()
              .clamp(0, duration);
      if (remaining != previous) {
        setState(() => _remainingSeconds = remaining);
      }
      if (remaining == 0) {
        _updateSession((prev) => prev.finishForTimeout());
      } else if ((previous > 10 && remaining <= 10) ||
          (previous > 60 && remaining <= 60)) {
        IosHaptics.warning();
        IosFeedback.show(
          context,
          message: AppLocalizations.of(context).lessonTimeRemaining(remaining),
          tone: IosFeedbackTone.warning,
        );
      }
    });
  }

  String _formatRemaining(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _updateSession(LessonSessionState Function(LessonSessionState) updater) {
    final prev = _session!;
    final next = updater(prev);
    setState(() {
      _session = next;
    });

    if (!prev.hasChecked && next.hasChecked && next.currentQuestion != null) {
      if (next.isCorrect) {
        IosHaptics.success();
      } else {
        IosHaptics.error();
      }
      _recordAttempt(next.currentQuestion!, next.isCorrect);
    }

    if (next.isFinished) {
      _timer?.cancel();
      unawaited(_persistCompletion(next));
    }
  }

  Future<void> _recordAttempt(QuestionItem question, bool correct) async {
    try {
      final db = ref.read(appDatabaseProvider);
      await db.transaction(() async {
        if (!correct) await db.upsertCachedQuestion(question);
        await db.recordQuestionAttempt(
          attemptId: '${question.id}_${DateTime.now().microsecondsSinceEpoch}',
          questionId: question.id,
          skill: question.skill.wireValue,
          correct: correct,
        );
      });
      if (!mounted) return;
      ref.invalidate(mistakeBankProvider);
      ref.invalidate(readinessProvider);
    } catch (error, stackTrace) {
      debugPrint(
        'Could not save question attempt: ${error.runtimeType}\n$stackTrace',
      );
      if (!mounted) return;
      IosFeedback.show(
        context,
        message: AppLocalizations.of(context).attemptSaveFailed,
        tone: IosFeedbackTone.error,
      );
    }
  }

  Future<void> _persistCompletion(LessonSessionState completed) async {
    if (widget.isReviewSession) {
      ref.invalidate(mistakeBankProvider);
      ref.invalidate(readinessProvider);
      return;
    }
    if (widget.initialQuestions != null || _savingResult || _savedResult) {
      return;
    }
    setState(() {
      _savingResult = true;
      _saveFailed = false;
    });
    final elapsedMinutes = DateTime.now()
        .difference(_startedAt)
        .inMinutes
        .clamp(1, 30);
    try {
      final db = ref.read(appDatabaseProvider);
      await db.recordLessonCompletion(
        resultId: '${widget.lessonId}_${_startedAt.microsecondsSinceEpoch}',
        lessonId: widget.lessonId,
        xp: completed.xpEarned,
        accuracy: completed.accuracyPercent.toDouble(),
        minutesSpent: elapsedMinutes,
      );
    } catch (error, stackTrace) {
      debugPrint(
        'Could not save lesson completion: ${error.runtimeType}\n$stackTrace',
      );
      if (mounted) {
        setState(() {
          _saveFailed = true;
          _savingResult = false;
        });
      }
      return;
    }
    if (!mounted) return;
    setState(() {
      _savingResult = false;
      _savedResult = true;
    });
    ref.invalidate(homeProgressProvider);
    ref.invalidate(readinessProvider);
    unawaited(ref.read(syncServiceProvider).syncIfAuthenticated());
  }

  Future<void> _loadQuestions() async {
    if (widget.initialQuestions != null) {
      setState(() {
        _session = LessonSessionState(questions: widget.initialQuestions!);
        _loading = false;
      });
      _startTimerIfNeeded();
      return;
    }

    try {
      final db = ref.read(appDatabaseProvider);
      final (questions, studyCards) = await (
        db.getCachedQuestionsForLesson(widget.lessonId),
        db.getCachedStudyCardsForLesson(widget.lessonId),
      ).wait;
      if (!mounted) return;
      setState(() {
        _session = LessonSessionState(questions: questions);
        _studyCards = studyCards;
        _inLearnPhase = !widget.isReviewSession && studyCards.isNotEmpty;
        _loading = false;
      });
      _startTimerIfNeeded();
    } catch (error, stackTrace) {
      debugPrint('Could not load lesson: ${error.runtimeType}\n$stackTrace');
      if (!mounted) return;
      setState(() {
        _loadFailed = true;
        _loading = false;
      });
    }
  }

  Future<void> _retryLoad() async {
    if (_loading) return;
    setState(() {
      _loadFailed = false;
      _loading = true;
    });
    await _loadQuestions();
  }

  bool get _hasUnfinishedSession =>
      _inLearnPhase ||
      (_session?.isFinished == false && _session!.questions.isNotEmpty);

  Future<void> _requestExit() async {
    if (_confirmingExit) return;
    if (_hasUnfinishedSession) {
      final l10n = AppLocalizations.of(context);
      _confirmingExit = true;
      final confirmed = await showIosConfirmDialog(
        context,
        title: l10n.leaveLessonTitle,
        message: l10n.leaveSessionMessage,
        confirmLabel: l10n.leaveSessionAction,
        cancelLabel: l10n.cancelLabel,
        isDestructive: true,
      );
      _confirmingExit = false;
      if (confirmed != true || !mounted) return;
    }
    _timer?.cancel();
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      context.go('/home');
    }
  }

  Widget _buildLearnPhase(BuildContext context) {
    final card = _studyCards[_cardIndex];
    final colors = AppColors.of(context);
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: colors.background.withValues(alpha: 0.92),
        border: Border(bottom: BorderSide(color: colors.border, width: 0.5)),
        leading: _buildExitButton(l10n),
        middle: Text(
          '${l10n.learnPhaseLabel} · ${_cardIndex + 1} / ${_studyCards.length}',
          style: TextStyle(
            color: colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                value: (_cardIndex + 1) / _studyCards.length,
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
                color: AppColors.of(context).primary,
                backgroundColor: AppColors.of(context).surfaceHigh,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.of(context).surfaceLow,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.of(context).border,
                        width: 0.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          card.titleJa,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppColors.of(context).textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          card.titleMy,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.of(context).primary,
                          ),
                        ),
                        if (card.grammarPattern != null &&
                            card.grammarPattern!.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.of(context).primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              card.grammarPattern!,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.of(context).textPrimary,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 14),
                        Text(
                          card.bodyMy,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.55,
                            color: AppColors.of(context).textPrimary,
                          ),
                        ),
                        if (card.examples.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          const Divider(),
                          const SizedBox(height: 8),
                          for (final ex in card.examples)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ex.ja,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.of(context).textPrimary,
                                    ),
                                  ),
                                  Text(
                                    ex.my,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColors.of(context).textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                        if (card.items.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          const Divider(),
                          const SizedBox(height: 8),
                          for (final item in card.items)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.ja} (${item.reading})',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.of(
                                          context,
                                        ).textPrimary,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      item.my,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: AppColors.of(context).textMuted,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  if (_cardIndex > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => setState(() => _cardIndex -= 1),
                        child: Text(l10n.learnPreviousCard),
                      ),
                    ),
                  if (_cardIndex > 0) const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: () {
                        if (_cardIndex + 1 < _studyCards.length) {
                          setState(() => _cardIndex += 1);
                        } else {
                          setState(() => _inLearnPhase = false);
                          _startTimerIfNeeded();
                        }
                      },
                      child: Text(
                        _cardIndex + 1 < _studyCards.length
                            ? l10n.learnNextCard
                            : l10n.startPracticeCta,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_hasUnfinishedSession,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _hasUnfinishedSession) unawaited(_requestExit());
      },
      child: _buildScreen(context),
    );
  }

  Widget _buildExitButton(AppLocalizations l10n) {
    return Tooltip(
      message: l10n.closeAction,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: _requestExit,
        child: const Icon(CupertinoIcons.xmark, size: 18),
      ),
    );
  }

  Widget _buildScreen(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (_loading) {
      return Scaffold(
        appBar: CupertinoNavigationBar(leading: _buildExitButton(l10n)),
        body: const IosStateView.loading(),
      );
    }

    if (_loadFailed) {
      return Scaffold(
        appBar: CupertinoNavigationBar(leading: _buildExitButton(l10n)),
        body: IosStateView.error(
          title: l10n.loadFailedLabel,
          retryLabel: l10n.retryAction,
          onRetry: _retryLoad,
        ),
      );
    }

    if (_inLearnPhase && _studyCards.isNotEmpty) {
      return _buildLearnPhase(context);
    }

    final session = _session!;
    if (session.questions.isEmpty) {
      final colors = AppColors.of(context);
      return Scaffold(
        appBar: CupertinoNavigationBar(
          backgroundColor: colors.background.withValues(alpha: 0.92),
          border: Border(bottom: BorderSide(color: colors.border, width: 0.5)),
          leading: _buildExitButton(l10n),
        ),
        body: IosStateView.empty(
          title: l10n.noQuestionsInLesson,
          actionLabel: l10n.backToHome,
          onAction: _requestExit,
        ),
      );
    }

    if (session.isFinished) {
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  CupertinoIcons.checkmark_circle_fill,
                  size: 44,
                  color: AppColors.of(context).success,
                ),
                const SizedBox(height: 16),
                Text(
                  session.timedOut ? l10n.lessonTimeUp : l10n.lessonComplete,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (session.timedOut)
                  Text(
                    '${session.unansweredCount} ${l10n.unansweredLabel}',
                    textAlign: TextAlign.center,
                    style: AppTypeScale.footnote(context),
                  ),
                const SizedBox(height: 24),
                SurfaceCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 24,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatColumn(
                        label: l10n.xpEarnedLabel,
                        value: '+${session.xpEarned}',
                        color: AppColors.of(context).textPrimary,
                      ),
                      Container(
                        width: 1,
                        height: 44,
                        color: AppColors.of(context).border,
                      ),
                      _StatColumn(
                        label: l10n.accuracyLabel,
                        value: '${session.accuracyPercent}%',
                        color: AppColors.of(context).primary,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                if (_saveFailed) ...[
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      l10n.lessonSaveFailed,
                      textAlign: TextAlign.center,
                      style: AppTypeScale.footnote(
                        context,
                        color: AppColors.of(context).error,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _persistCompletion(session),
                    child: Text(l10n.retryAction),
                  ),
                ],
                ElevatedButton(
                  onPressed: _savingResult ? null : _requestExit,
                  child: _savingResult
                      ? const CupertinoActivityIndicator()
                      : Text(l10n.backToHome),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final question = session.currentQuestion!;
    final colors = AppColors.of(context);

    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: colors.background.withValues(alpha: 0.92),
        border: Border(bottom: BorderSide(color: colors.border, width: 0.5)),
        leading: _buildExitButton(l10n),
        middle: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: session.progress,
              minHeight: 5,
              backgroundColor: colors.border,
              color: colors.primary,
            ),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_remainingSeconds != null)
              Container(
                margin: const EdgeInsets.only(right: 4),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color:
                      (_remainingSeconds! <= 30 ? colors.error : colors.primary)
                          .withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  _formatRemaining(_remainingSeconds!),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _remainingSeconds! <= 30
                        ? colors.error
                        : colors.primary,
                  ),
                ),
              ),
            CupertinoButton(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              onPressed: () =>
                  showReportProblemSheet(context, questionId: question.id),
              child: Icon(
                CupertinoIcons.flag,
                size: 18,
                color: colors.textMuted,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SurfaceCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            question.promptJa,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            question.promptMy,
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.5,
                              color: AppColors.of(context).textMuted,
                            ),
                          ),
                          if (question.type == ExerciseType.listening) ...[
                            const SizedBox(height: 14),
                            ListeningAudioButton(question: question),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (question.type == ExerciseType.kanjiDraw)
                      KanjiDrawExercise(
                        key: ValueKey(question.id),
                        targetKanji: question.correctAnswer,
                        hasChecked: session.hasChecked,
                        onResultChanged: (val) =>
                            _updateSession((s) => s.selectOption(val)),
                      )
                    else if (question.type == ExerciseType.sentenceReorder)
                      SentenceReorderExercise(
                        wordBank: question.options,
                        selectedIndexes: session.reorderedIndexes,
                        hasChecked: session.hasChecked,
                        onToggleWord: (w) {
                          IosHaptics.selection();
                          _updateSession((s) => s.toggleWord(w));
                        },
                        onClear: () {
                          IosHaptics.selection();
                          _updateSession((s) => s.clearWords());
                        },
                      )
                    else
                      OptionCardList(
                        options: question.options,
                        selectedOption: session.selectedAnswer,
                        correctAnswer: question.correctAnswer,
                        hasChecked: session.hasChecked,
                        eliminatedOptions:
                            _eliminatedByQuestion[question.id] ?? const {},
                        onToggleEliminate: (opt) {
                          IosHaptics.selection();
                          setState(() {
                            final set = _eliminatedByQuestion.putIfAbsent(
                              question.id,
                              () => <String>{},
                            );
                            if (!set.add(opt)) {
                              set.remove(opt);
                            }
                          });
                        },
                        onSelect: (opt) {
                          IosHaptics.selection();
                          setState(() {
                            _eliminatedByQuestion[question.id]?.remove(opt);
                          });
                          _updateSession((s) => s.selectOption(opt));
                        },
                      ),
                  ],
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: session.hasChecked
                  ? Container(
                      key: ValueKey('feedback_${session.currentIndex}'),
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: session.isCorrect
                            ? AppColors.of(context).primaryContainer
                            : AppColors.of(context).errorContainer,
                        border: Border(
                          top: BorderSide(
                            color:
                                (session.isCorrect
                                        ? AppColors.of(context).success
                                        : AppColors.of(context).error)
                                    .withValues(alpha: 0.5),
                          ),
                        ),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Icon(
                                session.isCorrect
                                    ? CupertinoIcons.checkmark_circle_fill
                                    : CupertinoIcons.xmark_circle_fill,
                                color: session.isCorrect
                                    ? AppColors.of(context).primaryDark
                                    : AppColors.of(context).error,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                session.isCorrect
                                    ? l10n.correctFeedback
                                    : l10n.wrongFeedback,
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                  color: session.isCorrect
                                      ? AppColors.of(context).primaryDark
                                      : AppColors.of(context).error,
                                ),
                              ),
                            ],
                          ),
                          if (question.explanationMy.trim().isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              question.explanationMy,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                          const SizedBox(height: 14),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: session.isCorrect
                                  ? AppColors.of(context).primary
                                  : AppColors.of(context).error,
                              foregroundColor: session.isCorrect
                                  ? AppColors.of(context).onPrimary
                                  : Colors.white,
                            ),
                            onPressed: () => _updateSession((s) => s.advance()),
                            child: Text(
                              session.currentIndex + 1 >=
                                      session.questions.length
                                  ? l10n.finishLesson
                                  : l10n.nextQuestion,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Padding(
                      key: const ValueKey('check_bar'),
                      padding: const EdgeInsets.all(20),
                      child: ElevatedButton(
                        onPressed: session.canCheck
                            ? () => _updateSession((s) => s.checkAnswer())
                            : null,
                        child: Text(l10n.checkAnswer),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: color,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: AppColors.of(context).textMuted,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
