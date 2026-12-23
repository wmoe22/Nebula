import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/bottom_nav_geometry.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../content/content_models.dart';
import '../entitlements/entitlement_repository.dart';
import '../entitlements/paywall_sheet.dart';
import '../lesson/concept_coaching.dart';
import '../lesson/lesson_screen.dart';
import '../lesson/question_report_service.dart';
import '../lesson/widgets/exercise_widgets.dart';
import '../lesson/widgets/reading_text_size.dart';
import '../mistakes/mistake_bank_repository.dart';
import '../progress/readiness_repository.dart';
import '../study_guides/study_hub_repository.dart';
import 'mock_test_service.dart';

enum _MockLoadFailure { unavailable, noQuestions, upgradeRequired }

class MockTestScreen extends ConsumerStatefulWidget {
  const MockTestScreen({
    super.key,
    this.initialSession,
    this.diagnostic = false,
    this.onActiveChanged,
    this.onOpenPractice,
    this.onOpenReview,
  });

  final MockTestSessionData? initialSession;
  final bool diagnostic;
  final ValueChanged<bool>? onActiveChanged;
  final VoidCallback? onOpenPractice;
  final VoidCallback? onOpenReview;

  @override
  ConsumerState<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends ConsumerState<MockTestScreen> {
  MockTestSessionData? _session;
  MockTestResultData? _result;
  bool _loading = true;
  bool _started = false;
  bool _submitting = false;
  bool _submissionFrozen = false;
  _MockLoadFailure? _loadFailure;
  bool _submitFailed = false;
  bool _confirmingAction = false;
  bool _fullExamMode = false;
  int _currentIndex = 0;
  int _remainingSeconds = 900;
  final Map<String, String> _answers = {};
  final Map<String, List<int>> _wordSelections = {};
  final Map<String, Set<String>> _eliminatedByQuestion = {};
  final Map<String, int> _questionSeconds = {};
  DateTime? _questionEnteredAt;
  final Set<String> _flaggedIds = {};
  final Set<String> _conceptRetryIds = {};
  Timer? _timer;
  DateTime? _deadline;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadSession() async {
    if (widget.initialSession != null) {
      setState(() {
        _session = widget.initialSession;
        _remainingSeconds = widget.initialSession!.durationSeconds;
        _loading = false;
      });
      return;
    }

    try {
      final session = await ref
          .read(mockTestRepositoryProvider)
          .generate(
            questionCount: _fullExamMode ? 91 : 20,
            durationSeconds: _fullExamMode ? 5400 : 900,
            mode: widget.diagnostic ? 'diagnostic' : 'standard',
          );
      if (!mounted) return;
      setState(() {
        _session = session;
        _remainingSeconds = session.durationSeconds;
        _loading = false;
      });
    } catch (error, stackTrace) {
      if (error is! MockTestUpgradeRequired) {
        debugPrint(
          'Could not load mock test: ${error is MockTestRequestFailed ? error : error.runtimeType}\n$stackTrace',
        );
      }
      if (!mounted) return;
      setState(() {
        _session = null;
        _loadFailure = switch (error) {
          MockTestUpgradeRequired() => _MockLoadFailure.upgradeRequired,
          MockTestRequestFailed(statusCode: 404) =>
            _MockLoadFailure.noQuestions,
          _ => _MockLoadFailure.unavailable,
        };
        _loading = false;
      });
    }
  }

  Future<void> _switchExamMode(bool fullMode) async {
    if (_fullExamMode == fullMode || _loading) return;
    IosHaptics.selection();
    _fullExamMode = fullMode;
    await _retryLoad();
  }

  Future<void> _retryLoad() async {
    if (_loading) return;
    setState(() {
      _loadFailure = null;
      _loading = true;
    });
    await _loadSession();
  }

  void _flushCurrentQuestionTime() {
    final session = _session;
    final enteredAt = _questionEnteredAt;
    if (session == null || enteredAt == null) return;
    if (_currentIndex < 0 || _currentIndex >= session.questions.length) return;
    final qId = session.questions[_currentIndex].id;
    final now = DateTime.now();
    final deadline = _deadline;
    final end = deadline != null && now.isAfter(deadline) ? deadline : now;
    final elapsed = end.difference(enteredAt).inSeconds;
    _questionSeconds[qId] =
        (_questionSeconds[qId] ?? 0) + (elapsed > 0 ? elapsed : 0);
    _questionEnteredAt = end;
  }

  void _goToIndex(int nextIndex) {
    if (_submissionFrozen) return;
    _flushCurrentQuestionTime();
    setState(() => _currentIndex = nextIndex);
  }

  void _startExam() {
    final session = _session;
    if (session == null || _started) return;
    final now = DateTime.now();
    _questionEnteredAt = now;
    final deadline = now.add(Duration(seconds: session.durationSeconds));
    _deadline = deadline;
    setState(() => _started = true);
    widget.onActiveChanged?.call(true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      final remaining =
          (deadline.difference(DateTime.now()).inMilliseconds /
                  Duration.millisecondsPerSecond)
              .ceil()
              .clamp(0, session.durationSeconds);
      if (_remainingSeconds != remaining) {
        setState(() => _remainingSeconds = remaining);
      }
      if (remaining == 0) unawaited(_submitExam());
    });
  }

  Future<void> _confirmSubmit() async {
    final session = _session;
    if (session == null || _submitting || _confirmingAction) return;
    final unanswered = session.questions
        .where((q) => _answers[q.id]?.trim().isNotEmpty != true)
        .length;
    if (!_submissionFrozen && unanswered > 0) {
      final l10n = AppLocalizations.of(context);
      _confirmingAction = true;
      final confirmed = await showIosConfirmDialog(
        context,
        title: l10n.submitConfirmTitle,
        message: '$unanswered ${l10n.unansweredLabel}',
        confirmLabel: l10n.submitMockTest,
        cancelLabel: l10n.cancelLabel,
      );
      _confirmingAction = false;
      if (confirmed != true || !mounted) return;
    }
    await _submitExam();
  }

  Future<void> _confirmExit() async {
    if (_submitting || _confirmingAction || _result != null) return;
    final l10n = AppLocalizations.of(context);
    _confirmingAction = true;
    final confirmed = await showIosConfirmDialog(
      context,
      title: l10n.leaveMockTitle,
      message: l10n.leaveSessionMessage,
      confirmLabel: l10n.leaveSessionAction,
      cancelLabel: l10n.cancelLabel,
      isDestructive: true,
    );
    _confirmingAction = false;
    if (confirmed != true || !mounted || _submitting || _result != null) return;
    _timer?.cancel();
    if (widget.onActiveChanged == null && Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _started = false;
      _submitFailed = false;
      _submissionFrozen = false;
      _currentIndex = 0;
      _deadline = null;
      _questionEnteredAt = null;
      _answers.clear();
      _wordSelections.clear();
      _eliminatedByQuestion.clear();
      _questionSeconds.clear();
      _flaggedIds.clear();
    });
    widget.onActiveChanged?.call(false);
    await _retryLoad();
  }

  Future<void> _submitExam() async {
    final session = _session;
    if (_submitting || session == null || _result != null) return;
    if (!_submissionFrozen) {
      _flushCurrentQuestionTime();
      _questionEnteredAt = null;
    }
    _timer?.cancel();
    setState(() {
      _submitting = true;
      _submissionFrozen = true;
      _submitFailed = false;
    });
    final timings = Map<String, int>.of(_questionSeconds);
    final MockTestResultData result;
    try {
      final rawResult = await ref
          .read(mockTestRepositoryProvider)
          .submit(
            session,
            Map<String, String>.of(_answers),
            timingsSeconds: timings,
          );
      result = rawResult.withTimeSpent(timings);
    } catch (error, stackTrace) {
      debugPrint(
        'Could not submit mock test: ${error.runtimeType}\n$stackTrace',
      );
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _submitFailed = true;
      });
      return;
    }
    if (!mounted) return;
    if (session.isRemote &&
        (result.paywallRequired || session.mode == 'diagnostic')) {
      ref.read(entitlementProvider.notifier).markDiagnosticCompleted();
    }
    if (!mounted) return;
    try {
      await ref
          .read(mockTestHistoryProvider.notifier)
          .addEntry(result)
          .timeout(const Duration(milliseconds: 200), onTimeout: () {});
    } catch (_) {}
    if (!mounted) return;
    ref.invalidate(mistakeBankProvider);
    ref.invalidate(readinessProvider);
    ref.invalidate(coachInsightsProvider);
    setState(() {
      _result = result;
      _submitting = false;
    });
    widget.onActiveChanged?.call(false);
    IosHaptics.success();
  }

  String _formatClock(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  String _skillLabel(SkillType skill, AppLocalizations l10n) {
    return switch (skill) {
      SkillType.vocab => l10n.vocabSkill,
      SkillType.grammar => l10n.grammarSkill,
      SkillType.reading => l10n.readingSkill,
      SkillType.listening => l10n.listeningSkill,
    };
  }

  String _sectionLabel(N5Section section, AppLocalizations l10n) {
    return switch (section) {
      N5Section.vocabulary => l10n.n5SectionVocab,
      N5Section.grammarReading => l10n.n5SectionGrammarReading,
      N5Section.listening => l10n.n5SectionListening,
    };
  }

  void _openQuestionNavigator(
    MockTestSessionData session,
    AppLocalizations l10n,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.of(context).surfaceLow,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.sheet),
        ),
      ),
      builder: (sheetContext) {
        final colors = AppColors.of(sheetContext);
        final grouped = <N5Section, List<int>>{
          for (final s in N5Section.values) s: [],
        };
        for (var i = 0; i < session.questions.length; i++) {
          grouped[N5Section.fromSkill(session.questions[i].skill)]!.add(i);
        }

        return SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: AppSpacing.sm),
              Center(
                child: Container(
                  width: 36,
                  height: 5,
                  decoration: BoxDecoration(
                    color: colors.border,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ),
              Flexible(
                child: DraggableScrollableSheet(
                  expand: false,
                  initialChildSize: 0.6,
                  maxChildSize: 0.9,
                  minChildSize: 0.35,
                  builder: (_, scrollController) {
                    return ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                      children: [
                        Text(
                          l10n.questionNavigatorLabel,
                          style: Theme.of(sheetContext).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 12,
                          runSpacing: 6,
                          children: [
                            _LegendDot(
                              color: colors.primary,
                              label: l10n.currentLabel,
                            ),
                            _LegendDot(
                              color: colors.streakOrange,
                              label: l10n.flaggedLabel,
                            ),
                            _LegendDot(
                              color: colors.success,
                              label: l10n.answeredLabel,
                            ),
                            _LegendDot(
                              color: colors.border,
                              label: l10n.unansweredLabel,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        for (final section in N5Section.values)
                          if (grouped[section]!.isNotEmpty) ...[
                            Text(
                              _sectionLabel(section, l10n),
                              style: AppTypeScale.footnote(
                                context,
                                fontWeight: FontWeight.w700,
                                color: colors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final idx in grouped[section]!)
                                  Builder(
                                    builder: (_) {
                                      final qId = session.questions[idx].id;
                                      final isCurrent = idx == _currentIndex;
                                      final isFlagged = _flaggedIds.contains(
                                        qId,
                                      );
                                      final isAnswered =
                                          (_answers[qId]?.isNotEmpty ?? false);

                                      final Color bg;
                                      final Color fg;
                                      if (isCurrent) {
                                        bg = colors.primary;
                                        fg = colors.onPrimary;
                                      } else if (isFlagged) {
                                        bg = colors.streakOrange.withValues(
                                          alpha: 0.2,
                                        );
                                        fg = colors.streakOrange;
                                      } else if (isAnswered) {
                                        bg = colors.success.withValues(
                                          alpha: 0.16,
                                        );
                                        fg = colors.success;
                                      } else {
                                        bg = colors.surfaceHigh;
                                        fg = colors.textMuted;
                                      }

                                      return InkWell(
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.sm,
                                        ),
                                        onTap: () {
                                          IosHaptics.selection();
                                          _goToIndex(idx);
                                          Navigator.of(sheetContext).pop();
                                        },
                                        child: Container(
                                          width: 44,
                                          height: 44,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: bg,
                                            borderRadius: BorderRadius.circular(
                                              AppRadius.sm,
                                            ),
                                            border: isFlagged && !isCurrent
                                                ? Border.all(
                                                    color: colors.streakOrange,
                                                    width: 1.2,
                                                  )
                                                : null,
                                          ),
                                          child: Text(
                                            '${idx + 1}',
                                            semanticsLabel: [
                                              l10n.questionPosition(
                                                idx + 1,
                                                session.questions.length,
                                              ),
                                              if (isCurrent) l10n.currentLabel,
                                              if (isFlagged) l10n.flaggedLabel,
                                              isAnswered
                                                  ? l10n.answeredLabel
                                                  : l10n.unansweredLabel,
                                            ].join(', '),
                                            style: AppTypeScale.footnote(
                                              context,
                                              fontWeight: FontWeight.w700,
                                              color: fg,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                              ],
                            ),
                            const SizedBox(height: 16),
                          ],
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openPractice() {
    final open = widget.onOpenPractice;
    if (open != null) {
      open();
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      context.go('/home');
    }
  }

  void _openReview() {
    final open = widget.onOpenReview;
    if (open != null) {
      open();
    } else {
      context.go('/mistakes');
    }
  }

  Widget _buildModeControl(AppLocalizations l10n) {
    return SizedBox(
      width: double.infinity,
      child: CupertinoSlidingSegmentedControl<bool>(
        groupValue: _fullExamMode,
        children: {
          false: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              l10n.quickMockLabel,
              style: AppTypeScale.footnote(context),
            ),
          ),
          true: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              l10n.fullMockLabel,
              style: AppTypeScale.footnote(context),
            ),
          ),
        },
        onValueChanged: (val) {
          if (val != null) _switchExamMode(val);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final active = _started && _result == null;
    return PopScope(
      canPop: !active,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && active) unawaited(_confirmExit());
      },
      child: _buildScreen(context),
    );
  }

  Widget _buildScreen(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);

    if (_loading) {
      return Scaffold(
        body: Column(
          children: [
            IosHeader(
              title: l10n.mockTestTitle,
              showBack: Navigator.of(context).canPop(),
            ),
            Expanded(
              child: IosStateView.loading(message: l10n.practicePreparingLabel),
            ),
          ],
        ),
      );
    }

    final session = _session;
    final failure = _loadFailure;
    if (session == null || session.questions.isEmpty) {
      return Scaffold(
        body: Column(
          children: [
            IosHeader(
              title: l10n.mockTestTitle,
              showBack: Navigator.of(context).canPop(),
            ),
            if (widget.initialSession == null && !widget.diagnostic)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                ),
                child: _buildModeControl(l10n),
              ),
            Expanded(
              child: switch (failure) {
                _MockLoadFailure.upgradeRequired => IosStateView.empty(
                  title: l10n.paywallHeadlineUnlockMocks,
                  icon: CupertinoIcons.lock,
                  actionLabel: l10n.paywallDefaultHeadline,
                  onAction: () async {
                    final unlocked = await showPaywallSheet(
                      context,
                      ref,
                      headline: l10n.paywallHeadlineUnlockMocks,
                    );
                    if (unlocked && mounted) await _retryLoad();
                  },
                ),
                _MockLoadFailure.unavailable => IosStateView.error(
                  title: l10n.mockTestTitle,
                  message: l10n.loadFailedLabel,
                  retryLabel: l10n.retryAction,
                  onRetry: _retryLoad,
                ),
                _MockLoadFailure.noQuestions || null => IosStateView.empty(
                  title: l10n.noCachedQuestionsForMock,
                  actionLabel: l10n.retryAction,
                  onAction: widget.initialSession == null ? _retryLoad : null,
                ),
              },
            ),
          ],
        ),
      );
    }

    if (_result != null) {
      final result = _result!;
      final englishDiagnostic = !l10n.isBurmese && session.mode == 'diagnostic';
      final metPracticeTarget = result.percent >= kN5PassingThresholdPercent;
      final missedReviews = result.missedReviews;

      return Scaffold(
        body: Column(
          children: [
            IosHeader(
              title: l10n.mockTestResult,
              showBack: Navigator.of(context).canPop(),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  BottomNavGeometry.contentBottomClearance(context),
                ),
                children: [
                  SurfaceCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Text(
                          englishDiagnostic
                              ? '${result.percent}%'
                              : '${((result.percent / 100.0) * 180).round()} / 180',
                          style: AppTypeScale.largeTitle(
                            context,
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          englishDiagnostic
                              ? '${result.score} / ${result.total} correct'
                              : '${result.score} / ${result.total} · ${metPracticeTarget ? l10n.mockPracticeTargetMet : l10n.mockBelowPracticeTarget}',
                          textAlign: TextAlign.center,
                          style: AppTypeScale.subheadline(
                            context,
                            fontWeight: FontWeight.w500,
                            color: colors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          englishDiagnostic
                              ? 'Use the skill breakdown to see what to practice next.'
                              : l10n.mockEstimateNote,
                          textAlign: TextAlign.center,
                          style: AppTypeScale.footnote(
                            context,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (result.weakConcepts.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    SurfaceCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.weakConceptsGuidesTitle,
                            style: AppTypeScale.headline(
                              context,
                              fontWeight: FontWeight.w700,
                              color: colors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              for (final wc in result.weakConcepts)
                                ActionChip(
                                  label: Text(
                                    '${l10n.isBurmese && wc.titleMy.isNotEmpty ? wc.titleMy : wc.titleEn} · ${wc.missedCount}',
                                    style: AppTypeScale.caption1(context),
                                  ),
                                  onPressed: () => showMiniLessonSheet(
                                    context,
                                    ref,
                                    wc.conceptId,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (result.paywallRequired) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.diagnosticCompleteTitle,
                            style: AppTypeScale.headline(
                              context,
                              fontWeight: FontWeight.w700,
                              color: colors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (englishDiagnostic) ...[
                            ElevatedButton(
                              onPressed: _openPractice,
                              child: const Text('Open today’s plan'),
                            ),
                            TextButton(
                              onPressed: () => showPaywallSheet(
                                context,
                                ref,
                                headline: l10n.paywallHeadlineUnlockMocks,
                              ),
                              child: Text(l10n.upgradeToPro),
                            ),
                          ] else
                            ElevatedButton(
                              onPressed: () => showPaywallSheet(
                                context,
                                ref,
                                headline: l10n.paywallHeadlineUnlockMocks,
                              ),
                              child: Text(l10n.upgradeToPro),
                            ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SurfaceCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    child: Column(
                      children: [
                        for (final (index, skill) in SkillType.values.indexed)
                          Builder(
                            builder: (context) {
                              final b = result.breakdown[skill];
                              final correct = b?.correct ?? 0;
                              final total = b?.total ?? 0;
                              final pct = total == 0
                                  ? 100
                                  : ((correct / total) * 100).round();
                              final isWeak = total > 0 && pct < 60;
                              final scoreColor = isWeak
                                  ? colors.streakOrange
                                  : colors.textPrimary;
                              return Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            _skillLabel(skill, l10n),
                                            style: AppTypeScale.subheadline(
                                              context,
                                              color: colors.textPrimary,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '$correct / $total',
                                          style: AppTypeScale.callout(
                                            context,
                                            fontWeight: FontWeight.w700,
                                            color: scoreColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (index < SkillType.values.length - 1)
                                    Divider(
                                      height: 0.5,
                                      thickness: 0.5,
                                      color: colors.border,
                                    ),
                                ],
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (result.timeSpentSeconds.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SurfaceCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Icon(CupertinoIcons.timer, color: colors.primary),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.pacingLabel,
                                    style: AppTypeScale.subheadline(
                                      context,
                                      color: colors.textPrimary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${l10n.pacingAvgPrefix} ${result.averageSecondsPerQuestion} ${l10n.pacingAvgSuffix}',
                                    style: AppTypeScale.footnote(
                                      context,
                                      color: colors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            result.slowQuestionIds.isNotEmpty
                                ? Text(
                                    '${result.slowQuestionIds.length} ${l10n.slowLabel}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: colors.streakOrange,
                                    ),
                                  )
                                : Text(
                                    l10n.onPaceLabel,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: colors.success,
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (missedReviews.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      l10n.missedQuestionsTitle,
                      style: AppTypeScale.headline(
                        context,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (final review in missedReviews)
                      Builder(
                        builder: (context) {
                          final elapsed =
                              result.timeSpentSeconds[review.question.id];
                          final isSlow = elapsed != null && elapsed > 45;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: SurfaceCard(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          review.question.promptJa,
                                          style: AppTypeScale.callout(
                                            context,
                                            fontWeight: FontWeight.w700,
                                            color: colors.textPrimary,
                                          ),
                                        ),
                                      ),
                                      if (elapsed != null) ...[
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                (isSlow
                                                        ? colors.streakOrange
                                                        : colors.textMuted)
                                                    .withValues(alpha: 0.14),
                                            borderRadius: BorderRadius.circular(
                                              AppRadius.sm,
                                            ),
                                          ),
                                          child: Text(
                                            '${elapsed}s',
                                            style: AppTypeScale.caption1(
                                              context,
                                              fontWeight: FontWeight.w700,
                                              color: isSlow
                                                  ? colors.streakOrange
                                                  : colors.textMuted,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  if (review.question.promptMy.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      review.question.promptMy,
                                      style: AppTypeScale.footnote(
                                        context,
                                        color: colors.textMuted,
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 8),
                                  Text(
                                    '${l10n.yourAnswerLabel}: ${review.userAnswer.isEmpty ? '-' : review.userAnswer}',
                                    style: AppTypeScale.footnote(
                                      context,
                                      fontWeight: FontWeight.w600,
                                      color: colors.error,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${l10n.correctAnswerLabel}: ${review.correctAnswer}',
                                    style: AppTypeScale.footnote(
                                      context,
                                      fontWeight: FontWeight.w700,
                                      color: colors.success,
                                    ),
                                  ),
                                  if (review.explanationMy.isNotEmpty) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      '${l10n.whyExplanationLabel}: ${review.explanationMy}',
                                      style: AppTypeScale.footnote(
                                        context,
                                        color: colors.textSecondary,
                                      ),
                                    ),
                                  ],
                                  if (review.userAnswer.isNotEmpty &&
                                      review.choiceRationales[review
                                              .userAnswer] !=
                                          null) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      '${review.choiceRationales[review.userAnswer]}',
                                      style: AppTypeScale.caption1(
                                        context,
                                        fontWeight: FontWeight.w600,
                                        color: colors.streakOrange,
                                      ),
                                    ),
                                  ],
                                  if (!l10n.isBurmese)
                                    ConceptCoachingButton(
                                      question: review.question,
                                      conceptId: review.conceptId,
                                      sessionQuestionIds: {
                                        ...session.questions.map((q) => q.id),
                                        ..._conceptRetryIds,
                                      },
                                      onPractice: (retry) {
                                        setState(
                                          () => _conceptRetryIds.add(retry.id),
                                        );
                                        openConceptPractice(context, retry);
                                      },
                                    )
                                  else if (review.conceptId != null &&
                                      review.conceptId!.isNotEmpty) ...[
                                    const SizedBox(height: 8),
                                    ActionChip(
                                      label: Text(
                                        l10n.studyConceptLabel,
                                        style: AppTypeScale.caption1(context),
                                      ),
                                      onPressed: () => showMiniLessonSheet(
                                        context,
                                        ref,
                                        review.conceptId!,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                  if (missedReviews.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        IosHaptics.light();
                        final missedQuestions = [
                          for (final r in missedReviews) r.question,
                        ];
                        Navigator.of(context).push(
                          CupertinoPageRoute<void>(
                            builder: (_) => LessonScreen(
                              lessonId: 'mock_missed_review',
                              initialQuestions: missedQuestions,
                              isReviewSession: true,
                            ),
                          ),
                        );
                      },
                      child: Text(
                        '${l10n.practiceMissedLabel} (${missedReviews.length})',
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: _openReview,
                      child: Text(l10n.openMistakeBankCta),
                    ),
                    TextButton(
                      onPressed: _openPractice,
                      child: Text(l10n.backToHome),
                    ),
                  ] else ...[
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _openPractice,
                      child: Text(l10n.backToHome),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: _openReview,
                      child: Text(l10n.openMistakeBankCta),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    }

    if (!_started) {
      final entitlement = ref.watch(entitlementProvider);
      final history = ref.watch(mockTestHistoryProvider);
      final isDiagnostic = session.mode == 'diagnostic';
      final sectionCounts = <N5Section, int>{
        for (final s in N5Section.values) s: 0,
      };
      for (final q in session.questions) {
        final sec = N5Section.fromSkill(q.skill);
        sectionCounts[sec] = (sectionCounts[sec] ?? 0) + 1;
      }

      return Scaffold(
        body: Column(
          children: [
            IosHeader(
              title: isDiagnostic && !l10n.isBurmese
                  ? 'Baseline diagnostic'
                  : l10n.mockTestTitle,
              largeTitle: true,
              showBack: Navigator.of(context).canPop(),
            ),
            Expanded(
              child: SafeArea(
                top: false,
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal,
                    20,
                    AppSpacing.screenHorizontal,
                    BottomNavGeometry.contentBottomClearance(context),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        CupertinoIcons.doc_checkmark_fill,
                        size: 48,
                        color: colors.secondary,
                      ),
                      if (!entitlement.isLoading &&
                          !entitlement.isPro &&
                          !entitlement.diagnosticCompleted &&
                          session.isRemote) ...[
                        const SizedBox(height: 10),
                        Text(
                          isDiagnostic && !l10n.isBurmese
                              ? 'Your free baseline test shows where to focus first.'
                              : l10n.firstMockFreeBadge,
                          textAlign: TextAlign.center,
                          style: AppTypeScale.footnote(
                            context,
                            fontWeight: FontWeight.w500,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      if (widget.initialSession == null && !isDiagnostic) ...[
                        _buildModeControl(l10n),
                        const SizedBox(height: 12),
                      ],
                      SurfaceCard(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            for (final section in N5Section.values)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        _sectionLabel(section, l10n),
                                        style: AppTypeScale.footnote(
                                          context,
                                          fontWeight: FontWeight.w600,
                                          color: colors.textPrimary,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${sectionCounts[section] ?? 0}Q',
                                      style: AppTypeScale.footnote(
                                        context,
                                        fontWeight: FontWeight.w700,
                                        color: colors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            const Divider(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${session.questions.length} ${l10n.questionsLabel}',
                                  style: AppTypeScale.callout(
                                    context,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  _formatClock(session.durationSeconds),
                                  style: AppTypeScale.callout(
                                    context,
                                    fontWeight: FontWeight.w700,
                                    color: colors.streakOrange,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (history.isNotEmpty) ...[
                        IosGroupedSection(
                          header: l10n.mockHistoryTitle,
                          children: [
                            for (final entry in history.take(3))
                              IosGroupedRow(
                                title: Text(
                                  '${entry.predictedN5Score} / 180',
                                  style: AppTypeScale.subheadline(
                                    context,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                trailing: Text(
                                  '${entry.percent}%',
                                  style: AppTypeScale.subheadline(
                                    context,
                                    color: colors.textSecondary,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _startExam,
                        child: Text(
                          isDiagnostic && !l10n.isBurmese
                              ? 'Start diagnostic'
                              : l10n.startMockTest,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final question = session.questions[_currentIndex];
    final isReading = question.skill == SkillType.reading;
    final textSizeFactor = isReading
        ? ref.watch(readingTextSizeProvider).factor
        : 1.0;
    final currentSection = N5Section.fromSkill(question.skill);
    final selectedIndexes = _wordSelections[question.id] ?? const [];
    final isFlagged = _flaggedIds.contains(question.id);

    return Scaffold(
      body: Column(
        children: [
          IosHeader(
            title: '${_currentIndex + 1} / ${session.questions.length}',
            showBack: true,
            onBack: _confirmExit,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: l10n.flagForReviewLabel,
                  onPressed: _submissionFrozen
                      ? null
                      : () {
                          IosHaptics.selection();
                          setState(() {
                            if (isFlagged) {
                              _flaggedIds.remove(question.id);
                            } else {
                              _flaggedIds.add(question.id);
                            }
                          });
                        },
                  icon: Icon(
                    isFlagged ? CupertinoIcons.flag_fill : CupertinoIcons.flag,
                    size: 20,
                    color: isFlagged ? colors.streakOrange : colors.textMuted,
                  ),
                ),
                IconButton(
                  tooltip: l10n.questionNavigatorLabel,
                  onPressed: _submissionFrozen
                      ? null
                      : () => _openQuestionNavigator(session, l10n),
                  icon: Icon(
                    CupertinoIcons.square_grid_2x2,
                    size: 20,
                    color: colors.textMuted,
                  ),
                ),
                IconButton(
                  tooltip: l10n.reportProblemTitle,
                  onPressed: _submissionFrozen
                      ? null
                      : () => showReportProblemSheet(
                          context,
                          questionId: question.id,
                        ),
                  icon: Icon(
                    CupertinoIcons.exclamationmark_bubble,
                    size: 20,
                    color: colors.textMuted,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.streakOrange.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    _formatClock(_remainingSeconds),
                    style: AppTypeScale.footnote(
                      context,
                      fontWeight: FontWeight.w700,
                      color: colors.streakOrange,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  if (isReading) const ReadingTextSizeControl(),
                  Expanded(
                    child: ExcludeFocus(
                      excluding: _submissionFrozen,
                      child: AbsorbPointer(
                        absorbing: _submissionFrozen,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                _sectionLabel(currentSection, l10n),
                                style: AppTypeScale.caption1(
                                  context,
                                  fontWeight: FontWeight.w500,
                                  color: colors.textMuted,
                                ),
                              ),
                              const SizedBox(height: 10),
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
                                    const SizedBox(height: AppSpacing.sm),
                                    Text(
                                      question.promptMy,
                                      style: AppTypeScale.subheadline(
                                        context,
                                        scale: textSizeFactor,
                                        color: colors.textMuted,
                                      ),
                                    ),
                                    if (question.type ==
                                        ExerciseType.listening) ...[
                                      const SizedBox(height: 14),
                                      ListeningAudioButton(question: question),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              if (question.type == ExerciseType.sentenceReorder)
                                SentenceReorderExercise(
                                  wordBank: question.options,
                                  selectedIndexes: selectedIndexes,
                                  hasChecked: false,
                                  onToggleWord: (w) {
                                    IosHaptics.selection();
                                    setState(() {
                                      final next = selectedIndexes.contains(w)
                                          ? selectedIndexes
                                                .where((x) => x != w)
                                                .toList()
                                          : [...selectedIndexes, w];
                                      _wordSelections[question.id] = next;
                                      if (next.isEmpty) {
                                        _answers.remove(question.id);
                                      } else {
                                        _answers[question.id] = next
                                            .map(
                                              (index) =>
                                                  question.options[index],
                                            )
                                            .join(' ');
                                      }
                                    });
                                  },
                                  onClear: () {
                                    IosHaptics.selection();
                                    setState(() {
                                      _wordSelections[question.id] = const [];
                                      _answers.remove(question.id);
                                    });
                                  },
                                )
                              else
                                OptionCardList(
                                  options: question.options,
                                  textSizeFactor: textSizeFactor,
                                  selectedOption: _answers[question.id] ?? '',
                                  correctAnswer: '',
                                  hasChecked: false,
                                  eliminatedOptions:
                                      _eliminatedByQuestion[question.id] ??
                                      const {},
                                  onToggleEliminate: (opt) {
                                    IosHaptics.selection();
                                    setState(() {
                                      final set = _eliminatedByQuestion
                                          .putIfAbsent(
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
                                      _eliminatedByQuestion[question.id]
                                          ?.remove(opt);
                                      _answers[question.id] = opt;
                                    });
                                  },
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_submitFailed)
                          Semantics(
                            liveRegion: true,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.sm,
                              ),
                              child: Text(
                                l10n.mockSubmitFailed,
                                textAlign: TextAlign.center,
                                style: AppTypeScale.footnote(
                                  context,
                                  color: colors.error,
                                ),
                              ),
                            ),
                          ),
                        if (!_submissionFrozen &&
                            session.questions.length > 1) ...[
                          Row(
                            children: [
                              if (_currentIndex > 0)
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () =>
                                        _goToIndex(_currentIndex - 1),
                                    child: Text(l10n.previousQuestion),
                                  ),
                                ),
                              if (_currentIndex > 0 &&
                                  _currentIndex + 1 < session.questions.length)
                                const SizedBox(width: AppSpacing.md),
                              if (_currentIndex + 1 < session.questions.length)
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () =>
                                        _goToIndex(_currentIndex + 1),
                                    child: Text(l10n.nextQuestion),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                        ],
                        ElevatedButton(
                          onPressed: _submitting ? null : _confirmSubmit,
                          child: _submitting
                              ? const CupertinoActivityIndicator()
                              : Text(
                                  _submitFailed
                                      ? l10n.retryAction
                                      : l10n.submitMockTest,
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTypeScale.caption1(
            context,
            color: AppColors.of(context).textMuted,
          ),
        ),
      ],
    );
  }
}
