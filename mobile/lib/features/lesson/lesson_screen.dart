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
import 'concept_coaching.dart';
import 'lesson_controller.dart';
import 'practice_pacing.dart';
import 'question_report_service.dart';
import 'widgets/exercise_widgets.dart';
import 'widgets/reading_text_size.dart';

class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({
    super.key,
    required this.lessonId,
    this.initialQuestions,
    this.isReviewSession = false,
    this.isLocalPractice = false,
    this.allowConceptCoaching = true,
    this.trackPacing = false,
    this.timeLimitSeconds,
    this.onFinished,
  });

  final String lessonId;
  final List<QuestionItem>? initialQuestions;
  final bool isReviewSession;
  final bool isLocalPractice;
  final bool allowConceptCoaching;
  final bool trackPacing;
  final int? timeLimitSeconds;
  final VoidCallback? onFinished;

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
  bool _reportingQuestion = false;
  bool _savingResult = false;
  bool _savedResult = false;
  bool _saveFailed = false;
  final DateTime _startedAt = DateTime.now();
  Timer? _timer;
  int? _remainingSeconds;
  final Map<String, Set<String>> _eliminatedByQuestion = {};
  final Set<String> _conceptRetryIds = {};
  PracticePacing? _pacing;
  AppLifecycleListener? _appLifecycle;
  bool _appInForeground = true;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.timeLimitSeconds;
    if (widget.trackPacing) {
      _pacing = PracticePacing(ref.read(practiceClockProvider));
      _appInForeground =
          WidgetsBinding.instance.lifecycleState == null ||
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
      _appLifecycle = AppLifecycleListener(
        onStateChange: (state) {
          _appInForeground = state == AppLifecycleState.resumed;
          if (_appInForeground) {
            _resumeAnswerClock();
          } else {
            _pacing?.pause();
          }
        },
      );
    }
    _loadQuestions();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _appLifecycle?.dispose();
    super.dispose();
  }

  void _resumeAnswerClock() {
    final session = _session;
    if (_appInForeground &&
        !_confirmingExit &&
        !_reportingQuestion &&
        !_inLearnPhase &&
        session != null &&
        !session.hasChecked &&
        !session.isFinished &&
        session.currentQuestion != null) {
      _pacing?.resume();
    }
  }

  Future<void> _reportQuestion(String questionId) async {
    _reportingQuestion = true;
    _pacing?.pause();
    try {
      await showReportProblemSheet(context, questionId: questionId);
    } finally {
      _reportingQuestion = false;
      if (mounted) _resumeAnswerClock();
    }
  }

  Duration? get _practiceLimit {
    final seconds = widget.timeLimitSeconds;
    return seconds == null ? null : Duration(seconds: seconds);
  }

  void _startTimerIfNeeded() {
    _resumeAnswerClock();
    final duration = widget.timeLimitSeconds;
    if (_timer != null || duration == null) return;
    if (_inLearnPhase || _session == null || _session!.questions.isEmpty) {
      return;
    }
    if (_session!.isFinished) return;
    final deadline = DateTime.now().add(Duration(seconds: duration));
    final tick = widget.trackPacing
        ? const Duration(milliseconds: 250)
        : const Duration(seconds: 1);
    _timer = Timer.periodic(tick, (timer) {
      if (!mounted || _session == null || _session!.isFinished) {
        timer.cancel();
        return;
      }
      final previous = _remainingSeconds ?? duration;
      final pacing = _pacing;
      final remaining = pacingSeconds(
        pacing == null
            ? deadline.difference(DateTime.now())
            : Duration(seconds: duration) - pacing.total,
      ).clamp(0, duration);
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
    var next = updater(prev);
    final pacing = _pacing;
    final question = prev.currentQuestion;
    if (pacing != null && question != null && !prev.hasChecked) {
      final limit = _practiceLimit;
      if (next.hasChecked && limit != null && pacing.total >= limit) {
        next = prev.finishForTimeout();
      }
      if (next.hasChecked || next.timedOut) {
        pacing.record(
          question,
          correct: next.timedOut ? null : next.isCorrect,
          limit: limit,
        );
      }
    }
    setState(() {
      _session = next;
    });
    if (next.currentIndex != prev.currentIndex) _resumeAnswerClock();

    if (!prev.hasChecked && next.hasChecked && next.currentQuestion != null) {
      if (next.isCorrect) {
        IosHaptics.success();
      } else {
        IosHaptics.error();
      }
      if (!widget.isLocalPractice) {
        _recordAttempt(next.currentQuestion!, next.isCorrect);
      }
    }

    if (next.isFinished) {
      _timer?.cancel();
      if (!prev.isFinished && !next.timedOut) widget.onFinished?.call();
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
      _pacing?.pause();
      final confirmed = await showIosConfirmDialog(
        context,
        title: l10n.leaveLessonTitle,
        message: l10n.leaveSessionMessage,
        confirmLabel: l10n.leaveSessionAction,
        cancelLabel: l10n.cancelLabel,
        isDestructive: true,
      );
      _confirmingExit = false;
      if (!mounted) return;
      if (confirmed != true) {
        _resumeAnswerClock();
        return;
      }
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
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.of(context).surfaceLow,
                      borderRadius: BorderRadius.circular(AppRadius.md),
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
                          style: AppTypeScale.title2(
                            context,
                            fontWeight: FontWeight.w700,
                            color: AppColors.of(context).textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          card.titleMy,
                          style: AppTypeScale.subheadline(
                            context,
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
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                            child: Text(
                              card.grammarPattern!,
                              style: AppTypeScale.subheadline(
                                context,
                                fontWeight: FontWeight.w600,
                                color: AppColors.of(context).textPrimary,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 14),
                        Text(
                          card.bodyMy,
                          style: AppTypeScale.subheadline(
                            context,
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
                                    style: AppTypeScale.subheadline(
                                      context,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.of(context).textPrimary,
                                    ),
                                  ),
                                  Text(
                                    ex.my,
                                    style: AppTypeScale.footnote(
                                      context,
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
                                      style: AppTypeScale.subheadline(
                                        context,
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
                                      style: AppTypeScale.footnote(
                                        context,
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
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
                      if (!widget.isLocalPractice) ...[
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
                      ],
                      _StatColumn(
                        label: l10n.accuracyLabel,
                        value: '${session.accuracyPercent}%',
                        color: AppColors.of(context).primary,
                      ),
                    ],
                  ),
                ),
                if (_pacing case final pacing?
                    when pacing.answers.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _PracticePacingSummary(timings: pacing.answers),
                ],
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
    final isReading = question.skill == SkillType.reading;
    final textSizeFactor = isReading
        ? ref.watch(readingTextSizeProvider).factor
        : 1.0;
    final explanation = l10n.isBurmese
        ? question.explanationMy
        : question.explanationEn ?? question.explanationMy;
    final colors = AppColors.of(context);

    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: colors.background.withValues(alpha: 0.92),
        border: Border(bottom: BorderSide(color: colors.border, width: 0.5)),
        leading: _buildExitButton(l10n),
        middle: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: LinearProgressIndicator(
            value: session.progress,
            semanticsLabel: l10n.questionPosition(
              session.currentIndex + 1,
              session.questions.length,
            ),
            minHeight: 5,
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
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  widget.trackPacing && session.hasChecked
                      ? 'Paused'
                      : _formatRemaining(_remainingSeconds!),
                  style: AppTypeScale.footnote(
                    context,
                    fontWeight: FontWeight.w700,
                    color: _remainingSeconds! <= 30
                        ? colors.error
                        : colors.primary,
                  ),
                ),
              ),
            if (!widget.isLocalPractice)
              CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                onPressed: () => _reportQuestion(question.id),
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
            if (isReading) const ReadingTextSizeControl(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SurfaceCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            question.promptJa,
                            style: AppTypeScale.title2(
                              context,
                              scale: textSizeFactor,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            question.promptMy,
                            style: AppTypeScale.subheadline(
                              context,
                              scale: textSizeFactor,
                              color: colors.textMuted,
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
                        textSizeFactor: textSizeFactor,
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
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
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
                          top: Radius.circular(AppRadius.sheet),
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
                              Semantics(
                                liveRegion: true,
                                child: Text(
                                  session.isCorrect
                                      ? l10n.correctFeedback
                                      : l10n.wrongFeedback,
                                  style: AppTypeScale.callout(
                                    context,
                                    fontWeight: FontWeight.w700,
                                    color: session.isCorrect
                                        ? colors.primaryDark
                                        : colors.error,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (explanation.trim().isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              explanation,
                              style: AppTypeScale.subheadline(context),
                            ),
                          ],
                          if (!session.isCorrect &&
                              widget.allowConceptCoaching &&
                              !l10n.isBurmese &&
                              teachableConcept(question) != null)
                            ConceptCoachingButton(
                              question: question,
                              sessionQuestionIds: {
                                ...session.questions.map((item) => item.id),
                                ..._conceptRetryIds,
                              },
                              onPractice: (retry) {
                                setState(() => _conceptRetryIds.add(retry.id));
                                openConceptPractice(context, retry);
                              },
                            ),
                          const SizedBox(height: 14),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: session.isCorrect
                                  ? AppColors.of(context).primary
                                  : AppColors.of(context).error,
                              foregroundColor: session.isCorrect
                                  ? colors.onPrimary
                                  : colors.background,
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

Future<void> openConceptPractice(BuildContext context, QuestionItem question) {
  return Navigator.of(context).push(
    CupertinoPageRoute<void>(
      builder: (_) => LessonScreen(
        lessonId: 'concept_practice',
        initialQuestions: [question],
        allowConceptCoaching: false,
      ),
    ),
  );
}

class _PracticePacingSummary extends StatelessWidget {
  const _PracticePacingSummary({required this.timings});

  final List<PracticeQuestionTiming> timings;

  @override
  Widget build(BuildContext context) {
    final correctOnPace = timings
        .where((timing) => timing.correct == true && !timing.overTarget)
        .length;
    final overTarget = timings.where((timing) => timing.overTarget).length;
    final total = timings.fold(
      Duration.zero,
      (duration, timing) => duration + timing.duration,
    );
    final totalSeconds = pacingSeconds(total);
    final totalLabel = totalSeconds < 60
        ? '${totalSeconds}s'
        : '${totalSeconds ~/ 60}m ${totalSeconds % 60}s';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Pacing', style: AppTypeScale.headline(context)),
        const SizedBox(height: AppSpacing.xs),
        Text('$totalLabel answering'),
        Text('$correctOnPace correct within target · $overTarget over target'),
        const Text('Tap a question to review the answer.'),
        for (final (index, timing) in timings.indexed)
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            childrenPadding: const EdgeInsets.only(bottom: AppSpacing.sm),
            title: Text(
              'Q${index + 1} · ${switch (timing.correct) {
                true => 'Correct',
                false => 'Incorrect',
                null => 'Time ran out',
              }}',
            ),
            subtitle: Text(
              '${pacingSeconds(timing.duration)}s · '
              '${practiceTargetSeconds(timing.question)}s practice target'
              '${timing.overTarget ? ' · Over target' : ''}',
            ),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(timing.question.promptJa),
              const SizedBox(height: AppSpacing.xs),
              Text('Answer: ${timing.question.correctAnswer}'),
              if (timing.question.explanationEn case final explanation?
                  when explanation.trim().isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(explanation),
              ],
            ],
          ),
      ],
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
          style: AppTypeScale.largeTitle(
            context,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypeScale.footnote(
            context,
            color: AppColors.of(context).textMuted,
          ),
        ),
      ],
    );
  }
}
