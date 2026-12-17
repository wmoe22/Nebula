import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app_database.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/bottom_nav_geometry.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../auth/auth_controller.dart';
import '../content/content_models.dart';
import '../entitlements/entitlement_repository.dart';
import '../lesson/kanji_writing_questions.dart';
import '../lesson/lesson_screen.dart';
import '../lesson/practice_pacing.dart';
import '../mistakes/mistake_bank_repository.dart';
import '../mock_test/mock_test_screen.dart';
import '../onboarding/onboarding_controller.dart';
import '../progress/readiness_repository.dart';
import '../question_bank/question_bank_repository.dart';
import 'progress_repository.dart';
import 'today_plan.dart';

enum _PracticeIssue { empty, loadFailed }

const _secondsPerQuestion = 45;
const _focusQuestionCount = 5;

class PracticeHubScreen extends ConsumerStatefulWidget {
  const PracticeHubScreen({super.key, this.isActive = true});

  final bool isActive;

  @override
  ConsumerState<PracticeHubScreen> createState() => _PracticeHubScreenState();
}

class _PracticeHubScreenState extends ConsumerState<PracticeHubScreen> {
  SkillType? _selectedSkill;
  int _questionCount = 5;
  bool _timedMode = false;
  bool _launchingPractice = false;
  bool _launchingPlan = false;
  _PracticeIssue? _practiceIssue;

  Future<void> _refresh() async {
    ref.invalidate(readinessProvider);
    ref.invalidate(mistakeBankProvider);
    ref.invalidate(questionBankProvider);
    setState(() => _practiceIssue = null);
    await ref.read(homeProgressProvider.notifier).refresh(syncContent: true);
  }

  Future<void> _pickExamDate(DateTime? current) async {
    final now = DateTime.now();
    final initial = current != null && current.isAfter(now)
        ? current
        : now.add(const Duration(days: 60));
    final picked = await showIosDatePicker(
      context,
      initialDate: initial,
      minimumDate: now,
      maximumDate: now.add(const Duration(days: 730)),
    );
    if (picked != null) {
      await ref
          .read(onboardingProvider.notifier)
          .updateStudyPlan(examDate: picked);
    }
  }

  Future<void> _openStudyPlanSheet(
    OnboardingState onboarding,
    int remainingLessons,
  ) async {
    final l10n = AppLocalizations.of(context);
    final daysLeft = daysUntilExam(onboarding.examDate, DateTime.now());
    final rec = computeStudyPlanRecommendation(
      daysLeft: daysLeft,
      remainingLessons: remainingLessons,
    );
    const goalOptions = [5, 10, 15, 20, 30];
    const goalScoreOptions = [90, 100, 120, 140, 160, 180];

    await showIosSheet<void>(
      context,
      title: l10n.studyPlanHeader,
      builder: (sheetContext) {
        final colors = AppColors.of(sheetContext);
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${rec.lessonsPerDay} ${l10n.lessonsPerDayLabel} · ${rec.minutesPerDay} ${l10n.minutesUnit}',
                style: AppTypeScale.footnote(context, color: colors.textMuted),
              ),
              const SizedBox(height: 12),
              IosGroupedSection(
                children: [
                  IosGroupedRow(
                    title: Text(l10n.examDateLabel),
                    subtitle: Text(
                      onboarding.examDate != null
                          ? AppDatabase.formatDateKey(onboarding.examDate!)
                          : l10n.notSetLabel,
                    ),
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      _pickExamDate(onboarding.examDate);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              IosGroupedSection(
                header: l10n.dailyGoalLabel,
                children: [
                  for (final mins in goalOptions)
                    IosGroupedRow(
                      title: Text('$mins ${l10n.minutesUnit}'),
                      trailing: onboarding.dailyGoalMinutes == mins
                          ? Icon(
                              CupertinoIcons.checkmark,
                              size: 18,
                              color: colors.primary,
                            )
                          : null,
                      onTap: () async {
                        await ref
                            .read(onboardingProvider.notifier)
                            .updateStudyPlan(dailyGoalMinutes: mins);
                        if (sheetContext.mounted) {
                          Navigator.of(sheetContext).pop();
                        }
                      },
                    ),
                ],
              ),
              const SizedBox(height: 16),
              IosGroupedSection(
                header: l10n.goalScoreLabel,
                children: [
                  for (final score in goalScoreOptions)
                    IosGroupedRow(
                      title: Text('$score / $kN5MaxScore'),
                      trailing: onboarding.goalScore == score
                          ? Icon(
                              CupertinoIcons.checkmark,
                              size: 18,
                              color: colors.primary,
                            )
                          : null,
                      onTap: () async {
                        await ref
                            .read(onboardingProvider.notifier)
                            .updateStudyPlan(goalScore: score);
                        if (sheetContext.mounted) {
                          Navigator.of(sheetContext).pop();
                        }
                      },
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _launchPractice({
    required String lessonId,
    required SkillType? skill,
    required int count,
    bool timed = false,
    VoidCallback? onFinished,
  }) async {
    if (_launchingPractice) return;
    final retryBank = _practiceIssue != null;
    setState(() {
      _launchingPractice = true;
      _practiceIssue = null;
    });
    try {
      if (retryBank) ref.invalidate(questionBankProvider);
      final req = PracticeRequest(skill: skill, count: count);
      final questions = await ref.refresh(
        customPracticeQuestionsProvider(req).future,
      );
      if (!mounted ||
          !widget.isActive ||
          ModalRoute.of(context)?.isCurrent == false) {
        return;
      }
      if (questions.isEmpty) {
        setState(() => _practiceIssue = _PracticeIssue.empty);
        return;
      }
      final trackPacing = !AppLocalizations.of(context).isBurmese;
      final timeLimit = !timed
          ? null
          : trackPacing
          ? practiceTimeLimitSeconds(questions)
          : questions.length * _secondsPerQuestion;
      await Navigator.of(context).push(
        CupertinoPageRoute<void>(
          builder: (_) => LessonScreen(
            lessonId: lessonId,
            initialQuestions: questions,
            onFinished: onFinished,
            trackPacing: trackPacing,
            timeLimitSeconds: timeLimit,
          ),
        ),
      );
    } catch (_) {
      if (mounted && widget.isActive) {
        setState(() => _practiceIssue = _PracticeIssue.loadFailed);
      }
    } finally {
      if (mounted) {
        setState(() => _launchingPractice = false);
      }
    }
  }

  Future<void> _recordPlanCompletion(String? accountId, DateTime now) async {
    try {
      await recordTodayPlanCompletion(accountId, now);
      if (mounted) ref.invalidate(todayPlanCompletionProvider);
    } catch (_) {
      if (mounted) {
        IosFeedback.show(
          context,
          message: 'Could not save today’s progress.',
          tone: IosFeedbackTone.error,
        );
      }
    }
  }

  Widget _buildQuickPractice() {
    final disabled = _launchingPractice || _launchingPlan;
    const skills = [
      (SkillType.vocab, 'Vocab practice', CupertinoIcons.book),
      (SkillType.grammar, 'Grammar', CupertinoIcons.textformat),
      (SkillType.reading, 'Reading', CupertinoIcons.doc_text),
      (SkillType.listening, 'Listening', CupertinoIcons.headphones),
    ];
    return IosGroupedSection(
      children: [
        for (final (skill, title, icon) in skills)
          IosGroupedRow(
            leading: Icon(icon, color: AppColors.of(context).primary),
            title: Text(title),
            onTap: disabled
                ? null
                : () => _launchPractice(
                    lessonId: '${skill.name}_practice',
                    skill: skill,
                    count: _questionCount,
                    timed: _timedMode,
                  ),
          ),
        IosGroupedRow(
          leading: Icon(
            CupertinoIcons.pencil,
            color: AppColors.of(context).primary,
          ),
          title: const Text('Kanji writing'),
          onTap: disabled ? null : _openKanjiWriting,
        ),
        IosGroupedRow(
          leading: Icon(
            CupertinoIcons.square_grid_2x2,
            color: AppColors.of(context).primary,
          ),
          title: const Text('Mixed practice'),
          onTap: disabled
              ? null
              : () => _launchPractice(
                  lessonId: 'custom_practice',
                  skill: null,
                  count: _questionCount,
                  timed: _timedMode,
                ),
        ),
      ],
    );
  }

  Widget _buildEnglishPractice({
    required AppLocalizations l10n,
    required OnboardingState onboarding,
    required SkillType? focusSkill,
    required ReadinessSummary readiness,
    required bool readinessLoading,
    required int? countdownDays,
    required HomeProgressState? progress,
    required VoidCallback openPlan,
  }) {
    final colors = AppColors.of(context);
    final canStart = !_launchingPlan && !_launchingPractice;
    final compact = MediaQuery.sizeOf(context).width < 375;
    final message = switch (_practiceIssue) {
      _ when _launchingPractice => l10n.practicePreparingLabel,
      _PracticeIssue.empty => l10n.practiceNoQuestions,
      _PracticeIssue.loadFailed => l10n.loadFailedLabel,
      null => null,
    };
    final plan = _buildTodayPlan(
      weakSkill: focusSkill,
      readinessLoading: readinessLoading,
      minutes: onboarding.dailyGoalMinutes,
      l10n: l10n,
    );
    final quickPractice = _buildQuickPractice();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            IosHeader(
              title: l10n.tabPractice,
              largeTitle: true,
              trailing: CircleIconButton(
                icon: CupertinoIcons.flag,
                tooltip: 'Adjust study plan',
                onTap: openPlan,
              ),
            ),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  CupertinoSliverRefreshControl(onRefresh: _refresh),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.screenHorizontal,
                      AppSpacing.xs,
                      AppSpacing.screenHorizontal,
                      BottomNavGeometry.contentBottomClearance(context),
                    ),
                    sliver: SliverList.list(
                      children: [
                        _buildRecentProgress(l10n, readiness, progress),
                        const SizedBox(height: AppSpacing.sm),
                        if (countdownDays != null) ...[
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: _PlanStat(
                              icon: CupertinoIcons.calendar,
                              label:
                                  '$countdownDays ${l10n.daysUntilExamShort}',
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                        ],
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Practice by skill',
                                    style: AppTypeScale.headline(context),
                                  ),
                                ),
                                TextButton(
                                  onPressed: canStart
                                      ? _pickQuestionCount
                                      : null,
                                  child: Text('$_questionCount questions'),
                                ),
                              ],
                            ),
                            _PracticeSegments<bool>(
                              label: 'Practice pace',
                              value: _timedMode,
                              enabled: canStart,
                              choices: const {
                                false: 'Free time',
                                true: 'Timed',
                              },
                              onChanged: (timed) => _updatePracticeOptions(
                                () => _timedMode = timed,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              _timedMode
                                  ? 'The countdown pauses while you review feedback.'
                                  : 'No time limit. See your pace when you finish.',
                              style: AppTypeScale.footnote(
                                context,
                                color: colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        if (message != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Semantics(liveRegion: true, child: Text(message)),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (compact) quickPractice else plan,
                            const SizedBox(height: AppSpacing.sm),
                            if (compact) plan else quickPractice,
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentProgress(
    AppLocalizations l10n,
    ReadinessSummary readiness,
    HomeProgressState? progress,
  ) {
    final colors = AppColors.of(context);
    final hasAttempts = readiness.skills.any((skill) => skill.attempts > 0);
    const radius = BorderRadius.all(Radius.circular(AppRadius.card));
    final studyTime = _ProgressStat(
      label: l10n.todayStudyLabel,
      value: progress == null
          ? '—'
          : '${progress.todayMinutes}/${progress.dailyGoalMinutes} ${l10n.minutesUnit}',
    );
    final streak = _ProgressStat(
      label: l10n.streakDays,
      value: progress == null ? '—' : '${progress.currentStreak}',
    );

    final skillPercent = {
      for (final skill in readiness.skills)
        if (skill.attempts > 0) skill.skill: '${skill.accuracyPercent}%',
    };

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [colors.primaryContainer, colors.surfaceLow],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.recentProgressLabel, style: AppTypeScale.headline(context)),
          const SizedBox(height: AppSpacing.xs),
          LayoutBuilder(
            builder: (context, constraints) {
              final largeText = MediaQuery.textScalerOf(context).scale(16) > 22;
              final stacked = constraints.maxWidth < 250 || largeText;
              final ringSize = stacked ? 120.0 : 92.0;
              final accuracy = SizedBox.square(
                dimension: ringSize,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: ExcludeSemantics(
                        child: CircularProgressIndicator(
                          value: hasAttempts
                              ? readiness.overallPercent / 100
                              : 0,
                          strokeWidth: 4,
                          strokeCap: StrokeCap.round,
                          backgroundColor: colors.controlBorder.withValues(
                            alpha: 0.45,
                          ),
                          color: colors.primary,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: _ProgressStat(
                          label: l10n.accuracyLabel,
                          value: hasAttempts
                              ? '${readiness.overallPercent}%'
                              : '—',
                          prominent: true,
                        ),
                      ),
                    ),
                  ],
                ),
              );
              final activity = Row(
                children: [
                  Expanded(child: studyTime),
                  if (!stacked) ...[
                    const SizedBox(width: AppSpacing.xs),
                    accuracy,
                    const SizedBox(width: AppSpacing.xs),
                  ],
                  Expanded(child: streak),
                ],
              );
              final columns = largeText ? 2 : 4;
              final statWidth =
                  (constraints.maxWidth - AppSpacing.xs * (columns - 1)) /
                  columns;
              return Column(
                children: [
                  if (stacked) ...[
                    accuracy,
                    const SizedBox(height: AppSpacing.sm),
                  ],
                  activity,
                  const SizedBox(height: AppSpacing.sm),
                  Divider(
                    height: 1,
                    color: colors.controlBorder.withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final skill in SkillType.values)
                        SizedBox(
                          width: statWidth,
                          child: _ProgressStat(
                            label: _skillLabel(skill, l10n),
                            value: skillPercent[skill] ?? '—',
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _pickQuestionCount() async {
    final count = await showIosSheet<int>(
      context,
      title: 'Questions per session',
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: IosGroupedSection(
          children: [
            for (final count in [5, 10, 15])
              IosGroupedRow(
                title: Text('$count questions'),
                trailing: _questionCount == count
                    ? const Icon(CupertinoIcons.checkmark)
                    : null,
                onTap: () => Navigator.of(sheetContext).pop(count),
              ),
          ],
        ),
      ),
    );
    if (mounted && count != null) {
      _updatePracticeOptions(() => _questionCount = count);
    }
  }

  Future<void> _openKanjiWriting() {
    final questions = kanjiWritingQuestions(_questionCount);
    return Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => LessonScreen(
          lessonId: 'kanji_writing',
          initialQuestions: questions,
          isLocalPractice: true,
          trackPacing: true,
          timeLimitSeconds: _timedMode
              ? practiceTimeLimitSeconds(questions)
              : null,
        ),
      ),
    );
  }

  Widget _buildTodayPlan({
    required SkillType? weakSkill,
    required bool readinessLoading,
    required int minutes,
    required AppLocalizations l10n,
  }) {
    final entitlement = ref.watch(entitlementProvider);
    final mistakes = ref.watch(mistakeBankProvider);
    final completion = ref.watch(todayPlanCompletionProvider);
    final accountId = ref.watch(currentAccountIdProvider);
    final now = DateTime.now();
    final due = mistakes.asData?.value.dueItems ?? const <MistakeEntry>[];
    final questionCount = minutes.clamp(5, 20);
    final reviews = due
        .take(questionCount)
        .map((item) => item.question)
        .toList();
    final task = recommendTodayTask(
      diagnosticCompleted: entitlement.diagnosticCompleted,
      completedToday:
          completion.asData?.value == AppDatabase.formatDateKey(now),
      reviewsDue: reviews.length,
      weakSkill: weakSkill,
    );
    final isLoading =
        entitlement.isLoading ||
        (entitlement.diagnosticCompleted &&
            (completion.isLoading ||
                (task != TodayPlanTask.done &&
                    (mistakes.isLoading ||
                        (due.isEmpty && readinessLoading)))));
    final (title, reason, actionLabel) = switch (task) {
      TodayPlanTask.diagnostic => (
        'Start with your free diagnostic',
        'Take a baseline test to find out which JLPT N5 skills need work. Allow up to 15 minutes.',
        'Take free diagnostic',
      ),
      TodayPlanTask.review => (
        'Review past mistakes',
        '${l10n.practiceQuestionCount(reviews.length)} due. Retry them before starting new practice.',
        'Start review',
      ),
      TodayPlanTask.focusedPractice => (
        'Practice ${_skillLabel(weakSkill, l10n).toLowerCase()}',
        'Your recent answers show the most room to improve here. Start with up to $questionCount questions.',
        'Start focused practice',
      ),
      TodayPlanTask.mixedPractice => (
        'Practice across the N5 skills',
        'Answer up to $questionCount questions to build a broader picture of your progress.',
        'Start mixed practice',
      ),
      TodayPlanTask.done => (
        'Today’s plan complete',
        'You can keep practicing below or return tomorrow for a new recommendation.',
        null,
      ),
    };

    void finishTask() =>
        unawaited(_recordPlanCompletion(accountId, DateTime.now()));

    Future<void> startTask() async {
      if (_launchingPlan || _launchingPractice) return;
      setState(() => _launchingPlan = true);
      try {
        switch (task) {
          case TodayPlanTask.diagnostic:
            await Navigator.of(context).push(
              CupertinoPageRoute<void>(
                builder: (_) => const MockTestScreen(diagnostic: true),
              ),
            );
          case TodayPlanTask.review:
            await Navigator.of(context).push(
              CupertinoPageRoute<void>(
                builder: (_) => LessonScreen(
                  lessonId: 'mistake_review',
                  initialQuestions: reviews,
                  isReviewSession: true,
                  trackPacing: true,
                  timeLimitSeconds: _timedMode
                      ? practiceTimeLimitSeconds(reviews)
                      : null,
                  onFinished: finishTask,
                ),
              ),
            );
          case TodayPlanTask.focusedPractice:
          case TodayPlanTask.mixedPractice:
            await _launchPractice(
              lessonId: 'today_practice',
              skill: weakSkill,
              count: questionCount,
              timed: _timedMode,
              onFinished: finishTask,
            );
          case TodayPlanTask.done:
            return;
        }
      } finally {
        if (mounted) setState(() => _launchingPlan = false);
      }
    }

    final colors = AppColors.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Today’s plan',
              style: AppTypeScale.footnote(
                context,
                fontWeight: FontWeight.w600,
                color: colors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              isLoading ? l10n.practicePreparingLabel : title,
              style: AppTypeScale.headline(context),
            ),
            if (!isLoading) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(reason, style: AppTypeScale.subheadline(context)),
              if (actionLabel != null) ...[
                const SizedBox(height: AppSpacing.md),
                ElevatedButton(
                  onPressed: _launchingPractice || _launchingPlan
                      ? null
                      : startTask,
                  child: Text(actionLabel),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  String _skillLabel(SkillType? skill, AppLocalizations l10n) {
    return switch (skill) {
      null => l10n.practiceAllSkillsLabel,
      SkillType.vocab => l10n.vocabSkill,
      SkillType.grammar => l10n.grammarSkill,
      SkillType.reading => l10n.readingSkill,
      SkillType.listening => l10n.listeningSkill,
    };
  }

  void _updatePracticeOptions(VoidCallback update) {
    IosHaptics.selection();
    setState(() {
      _practiceIssue = null;
      update();
    });
  }

  Future<void> _pickSkill(AppLocalizations l10n) async {
    IosHaptics.selection();
    await showIosSheet<void>(
      context,
      title: l10n.skillSectionLabel,
      builder: (sheetContext) {
        final colors = AppColors.of(sheetContext);
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenHorizontal,
            AppSpacing.xs,
            AppSpacing.screenHorizontal,
            AppSpacing.xxl,
          ),
          child: IosGroupedSection(
            children: [
              for (final skill in <SkillType?>[null, ...SkillType.values])
                Semantics(
                  selected: _selectedSkill == skill,
                  inMutuallyExclusiveGroup: true,
                  child: IosGroupedRow(
                    title: Text(_skillLabel(skill, l10n)),
                    trailing: _selectedSkill == skill
                        ? Icon(
                            CupertinoIcons.checkmark,
                            size: 18,
                            color: colors.primary,
                          )
                        : const SizedBox(width: 18),
                    onTap: () {
                      if (_selectedSkill != skill) {
                        _updatePracticeOptions(() => _selectedSkill = skill);
                      }
                      Navigator.of(sheetContext).pop();
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPracticePicker(AppLocalizations l10n) {
    final colors = AppColors.of(context);
    return IosGroupedSection(
      children: [
        IosGroupedRow(
          title: Row(
            children: [
              Expanded(child: Text(l10n.skillSectionLabel)),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  _skillLabel(_selectedSkill, l10n),
                  textAlign: TextAlign.end,
                  style: AppTypeScale.callout(
                    context,
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          onTap: _launchingPractice ? null : () => _pickSkill(l10n),
        ),
        _PracticeSetting<int>(
          label: l10n.questionNavigatorLabel,
          value: _questionCount,
          enabled: !_launchingPractice,
          choices: const {5: '5', 10: '10', 15: '15'},
          onChanged: (count) =>
              _updatePracticeOptions(() => _questionCount = count),
        ),
        _PracticeSetting<bool>(
          label: l10n.modeSectionLabel,
          value: _timedMode,
          enabled: !_launchingPractice,
          choices: {false: l10n.modeInstantExplain, true: l10n.modeTimedDrill},
          onChanged: (timed) =>
              _updatePracticeOptions(() => _timedMode = timed),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final onboarding = ref.watch(onboardingProvider);
    final readinessAsync = ref.watch(readinessProvider);
    final progressAsync = ref.watch(homeProgressProvider);
    final progress = progressAsync.asData?.value;

    final readiness =
        readinessAsync.asData?.value ??
        const ReadinessSummary(overallPercent: 0, skills: []);
    final remainingLessons = progress?.remainingLessonsCount ?? 100;
    final countdownDays = onboarding.examDate != null
        ? daysUntilExam(onboarding.examDate, DateTime.now())
        : null;
    final streak = progress?.currentStreak ?? 0;
    final todayLessons = progress?.todayLessonsCompleted ?? 0;

    void openPlan() => _openStudyPlanSheet(onboarding, remainingLessons);

    final focusSkill = readiness.hasMinimumConfidence
        ? readiness.primaryWeakSkill
        : null;
    if (!l10n.isBurmese) {
      return _buildEnglishPractice(
        l10n: l10n,
        onboarding: onboarding,
        focusSkill: focusSkill,
        readiness: readiness,
        readinessLoading: readinessAsync.isLoading,
        countdownDays: countdownDays,
        progress: progress,
        openPlan: openPlan,
      );
    }
    final topFocus = focusSkill == null ? null : readiness.topFocusArea;
    final topFocusSubtitle = [
      l10n.practiceQuestionCount(_focusQuestionCount),
      if (topFocus != null)
        '${topFocus.accuracyPercent}% ${l10n.accuracyLabel}',
    ].join(' · ');
    final timeLimit = _questionCount * _secondsPerQuestion;
    final practiceMessage = switch (_practiceIssue) {
      _ when _launchingPractice => l10n.practicePreparingLabel,
      _PracticeIssue.empty => l10n.practiceNoQuestions,
      _PracticeIssue.loadFailed => l10n.loadFailedLabel,
      null when _timedMode => l10n.practiceTimeLimit(
        timeLimit ~/ 60,
        timeLimit % 60,
      ),
      null => null,
    };

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            IosHeader(title: l10n.tabPractice, largeTitle: true),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  CupertinoSliverRefreshControl(onRefresh: _refresh),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenHorizontal,
                      AppSpacing.xs,
                      AppSpacing.screenHorizontal,
                      AppSpacing.sectionGap,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildRecentProgress(l10n, readiness, progress),
                          const SizedBox(height: AppSpacing.sectionGap),
                          _buildPracticePicker(l10n),
                          const SizedBox(height: AppSpacing.sectionGap),
                          IosGroupedSection(
                            header: l10n.topFocusAreaTitle,
                            children: [
                              IosGroupedRow(
                                leading: Icon(
                                  CupertinoIcons.scope,
                                  color: colors.primary,
                                ),
                                title: Text(
                                  focusSkill == null
                                      ? l10n.practiceAllSkillsLabel
                                      : l10n.practiceFocusAction(
                                          _skillLabel(focusSkill, l10n),
                                        ),
                                ),
                                subtitle: Text(topFocusSubtitle),
                                onTap: _launchingPractice
                                    ? null
                                    : () => _launchPractice(
                                        lessonId: 'weak_spot_sprint',
                                        skill: focusSkill,
                                        count: _focusQuestionCount,
                                      ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sectionGap),
                          SurfaceCard(
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Wrap(
                                  alignment: WrapAlignment.spaceBetween,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  spacing: AppSpacing.md,
                                  runSpacing: AppSpacing.xs,
                                  children: [
                                    Text(
                                      l10n.predictedN5ScoreLabel,
                                      style: AppTypeScale.subheadline(
                                        context,
                                        color: colors.textSecondary,
                                      ),
                                    ),
                                    CupertinoButton(
                                      padding: EdgeInsets.zero,
                                      onPressed: () {
                                        IosHaptics.selection();
                                        openPlan();
                                      },
                                      child: Text(
                                        l10n.adjustPlanLabel,
                                        style: AppTypeScale.footnote(
                                          context,
                                          color: colors.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        readiness.hasMinimumConfidence
                                            ? '${readiness.predictedN5Score}'
                                            : '—',
                                        style: AppTypeScale.largeTitle(
                                          context,
                                          color: colors.textPrimary,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.xs),
                                    Flexible(
                                      child: Text(
                                        '/ $kN5MaxScore',
                                        style: AppTypeScale.headline(
                                          context,
                                          color: colors.textSecondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (readinessAsync.hasValue &&
                                    !readiness.hasMinimumConfidence)
                                  Text(
                                    l10n.practiceScoreNeedsAnswers,
                                    style: AppTypeScale.footnote(
                                      context,
                                      color: colors.textSecondary,
                                    ),
                                  ),
                                const SizedBox(height: AppSpacing.sm),
                                Wrap(
                                  spacing: AppSpacing.md,
                                  runSpacing: AppSpacing.sm,
                                  children: [
                                    _PlanStat(
                                      icon: CupertinoIcons.flag,
                                      label:
                                          '${l10n.goalScoreLabel} ${onboarding.goalScore}',
                                    ),
                                    if (countdownDays != null)
                                      _PlanStat(
                                        icon: CupertinoIcons.calendar,
                                        label:
                                            '$countdownDays ${l10n.daysUntilExamShort}',
                                      ),
                                    if (streak > 0)
                                      _PlanStat(
                                        icon: CupertinoIcons.flame,
                                        label: '$streak ${l10n.streakDays}',
                                      ),
                                    _PlanStat(
                                      icon: CupertinoIcons.book,
                                      label:
                                          '$todayLessons/${onboarding.dailyLessonsGoal} ${l10n.lessonsCompletedLabel}',
                                    ),
                                  ],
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
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surface,
                border: Border(
                  top: BorderSide(color: colors.border, width: 0.5),
                ),
              ),
              child: SafeArea(
                top: false,
                minimum: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                  vertical: AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (practiceMessage != null) ...[
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          practiceMessage,
                          textAlign: TextAlign.center,
                          style: AppTypeScale.footnote(
                            context,
                            color: _practiceIssue == _PracticeIssue.loadFailed
                                ? colors.error
                                : colors.textSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                    ],
                    ElevatedButton(
                      onPressed: _launchingPractice
                          ? null
                          : () {
                              IosHaptics.light();
                              _launchPractice(
                                lessonId: 'custom_practice',
                                skill: _selectedSkill,
                                count: _questionCount,
                                timed: _timedMode,
                              );
                            },
                      child: _launchingPractice
                          ? const CupertinoActivityIndicator()
                          : Text(l10n.startPracticeCta),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PracticeSetting<T extends Object> extends StatelessWidget {
  const _PracticeSetting({
    required this.label,
    required this.value,
    required this.enabled,
    required this.choices,
    required this.onChanged,
  });

  final String label;
  final T value;
  final bool enabled;
  final Map<T, String> choices;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: AppTypeScale.callout(context, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            flex: 3,
            child: _PracticeSegments<T>(
              label: label,
              value: value,
              enabled: enabled,
              choices: choices,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _PracticeSegments<T extends Object> extends StatelessWidget {
  const _PracticeSegments({
    required this.label,
    required this.value,
    required this.enabled,
    required this.choices,
    required this.onChanged,
  });

  final String label;
  final T value;
  final bool enabled;
  final Map<T, String> choices;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Semantics(
      label: label,
      child: CupertinoSlidingSegmentedControl<T>(
        groupValue: value,
        backgroundColor: colors.surfaceHigh,
        thumbColor: colors.surfaceLow,
        disabledChildren: enabled ? const {} : choices.keys.toSet(),
        children: {
          for (final entry in choices.entries)
            entry.key: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppSpacing.minTouchTarget,
              ),
              child: Center(
                heightFactor: 1,
                child: Text(
                  entry.value,
                  textAlign: TextAlign.center,
                  style: AppTypeScale.footnote(
                    context,
                    color: enabled ? colors.textPrimary : colors.disabledFg,
                  ),
                ),
              ),
            ),
        },
        onValueChanged: (next) {
          if (next != null && next != value) onChanged(next);
        },
      ),
    );
  }
}

class _PlanStat extends StatelessWidget {
  const _PlanStat({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: colors.secondary),
        const SizedBox(width: AppSpacing.xs),
        Flexible(
          child: Text(
            label,
            style: AppTypeScale.footnote(context, color: colors.textSecondary),
          ),
        ),
      ],
    );
  }
}

class _ProgressStat extends StatelessWidget {
  const _ProgressStat({
    required this.label,
    required this.value,
    this.prominent = false,
  });

  final String label;
  final String value;
  final bool prominent;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: prominent
              ? AppTypeScale.title2(context, fontWeight: FontWeight.w700)
              : AppTypeScale.callout(context, fontWeight: FontWeight.w600),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTypeScale.caption1(context, color: colors.textMuted),
        ),
      ],
    );
  }
}
