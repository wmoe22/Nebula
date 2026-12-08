import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app_database.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../content/content_models.dart';
import '../lesson/lesson_screen.dart';
import '../mistakes/mistake_bank_repository.dart';
import '../onboarding/onboarding_controller.dart';
import '../progress/readiness_repository.dart';
import '../question_bank/question_bank_repository.dart';
import 'progress_repository.dart';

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
                style: TextStyle(fontSize: 13, color: colors.textMuted),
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
      await Navigator.of(context).push(
        CupertinoPageRoute<void>(
          builder: (_) => LessonScreen(
            lessonId: lessonId,
            initialQuestions: questions,
            timeLimitSeconds: timed
                ? questions.length * _secondsPerQuestion
                : null,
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
                          if (readiness.skills.isNotEmpty) ...[
                            const SizedBox(height: AppSpacing.sectionGap),
                            IosGroupedSection(
                              header: l10n.accuracyLabel,
                              children: [
                                for (final skill in readiness.skills)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.lg,
                                      vertical: AppSpacing.sm,
                                    ),
                                    child: _SkillMasteryBar(
                                      label: _skillLabel(skill.skill, l10n),
                                      percent: skill.accuracyPercent,
                                      attempts: skill.attempts,
                                    ),
                                  ),
                              ],
                            ),
                          ],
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
    final colors = AppColors.of(context);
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
            child: Semantics(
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
                            color: enabled
                                ? colors.textPrimary
                                : colors.disabledFg,
                          ),
                        ),
                      ),
                    ),
                },
                onValueChanged: (next) {
                  if (next != null && next != value) onChanged(next);
                },
              ),
            ),
          ),
        ],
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

class _SkillMasteryBar extends StatelessWidget {
  const _SkillMasteryBar({
    required this.label,
    required this.percent,
    required this.attempts,
  });

  final String label;
  final int percent;
  final int attempts;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isWeak = attempts > 0 && percent < kN5PassingThresholdPercent;
    final barColor = attempts == 0
        ? colors.border
        : isWeak
        ? colors.streakOrange
        : colors.success;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: colors.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              attempts == 0 ? '-' : '$percent%',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: LinearProgressIndicator(
            value: attempts == 0 ? 0.0 : (percent / 100.0).clamp(0.0, 1.0),
            minHeight: 5,
            backgroundColor: colors.surfaceHigh,
            valueColor: AlwaysStoppedAnimation<Color>(barColor),
          ),
        ),
      ],
    );
  }
}
