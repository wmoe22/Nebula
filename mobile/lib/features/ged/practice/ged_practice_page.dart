part of '../ged_app.dart';

typedef _PracticeFocus = ({
  GedSet set,
  String topic,
  int misses,
  GedQuestion? retry,
});

_PracticeFocus? _practiceFocus(List<GedSet> sets, GedProgress progress) {
  if (progress.responses.isEmpty && progress.answered.isEmpty) return null;
  final counts = <(GedSet, String), int>{};
  final missed = <(GedSet, String), GedQuestion>{};
  for (final set in sets) {
    for (final question in set.questions) {
      if (progress.outcomeFor(question) == GedAnswerOutcome.incorrect) {
        final key = (set, question.topic);
        counts.update(key, (n) => n + 1, ifAbsent: () => 1);
        missed[key] = question;
      }
    }
  }
  final assigned = {for (final run in progress.runs.values) ...run.assignedIds};
  final freshBySubject = <GedSet, Set<String>>{};
  Set<String> freshTopics(GedSet set) => freshBySubject.putIfAbsent(
    set,
    () => {
      for (final q in selectGedSet(
        set,
        exposed: progress.exposed,
        assigned: assigned,
        limit: set.questions.length,
        random: Random(0),
      ))
        q.topic,
    },
  );
  if (counts.isNotEmpty) {
    final top = counts.entries.reduce((a, b) => a.value >= b.value ? a : b);
    final (set, topic) = top.key;
    return (
      set: set,
      topic: topic,
      misses: top.value,
      retry: freshTopics(set).contains(topic) ? null : missed[top.key],
    );
  }
  final latestSubject = progress.history.firstOrNull?.subject;
  for (final set in [
    ...sets.where((s) => s.subject == latestSubject),
    ...sets.where((s) => s.subject != latestSubject),
  ]) {
    final topics = freshTopics(set);
    final next = set.questions
        .where((q) => topics.contains(q.topic))
        .firstOrNull;
    if (next != null) {
      return (set: set, topic: next.topic, misses: 0, retry: null);
    }
  }

  return null;
}

String _focusReason(_PracticeFocus focus, AppLocalizations l10n) =>
    focus.misses == 0
    ? l10n._gedCopy(
        'Continue with a question you have yet to answer.',
        'မဖြေရသေးသော မေးခွန်းဖြင့် ဆက်လေ့ကျင့်ပါ။',
      )
    : l10n._gedCopy(
        focus.misses == 1
            ? 'You missed one question on this topic.'
            : 'You missed ${focus.misses} questions on this topic.',
        'ဤခေါင်းစဉ်တွင် ${focus.misses} ခု မှားခဲ့သည်။',
      );

class _GedPracticePage extends StatelessWidget {
  final GedSubject? subject;
  final ValueChanged<GedSubject?> onSubject;

  const _GedPracticePage({
    required this.subject,
    required this.onSubject,
    required this.sets,
    required this.progress,
    required this.onPractice,
    required this.onRetryQuestion,
    required this.onSkillCheck,
    required this.onReviewDiagnostic,
    required this.onFullTest,
    required this.onRetrySave,
  });

  final List<GedSet> sets;
  final GedProgress progress;
  final void Function(GedSet, String?, {BuildContext? fromTopic}) onPractice;
  final void Function(GedSet, GedQuestion) onRetryQuestion;
  final _StartSkillCheck onSkillCheck;
  final VoidCallback? onReviewDiagnostic;
  final VoidCallback onFullTest;
  final VoidCallback? onRetrySave;

  Future<void> _openTopic(
    BuildContext context,
    GedSet set,
    String topic,
  ) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (source) => _GedTopicFeedbackPage(
          onStart: () => onPractice(set, topic, fromTopic: source),
          set: set,
          topic: topic,
          progress: progress,
          onSkillCheck: onSkillCheck,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = AppColors.of(context);
    final ink = palette.textPrimary;
    final active = sets.where((set) => set.subject == subject).firstOrNull;
    if (active != null) {
      return _SubjectPractice(
        set: active,
        progress: progress,
        onBack: () => onSubject(null),
        onPractice: () => onPractice(active, null),
        onTopic: (topic) => _openTopic(context, active, topic),
      );
    }
    final focus = _practiceFocus(sets, progress);
    final subjects =
        <GedSubject, ({GedSet set, List<GedQuestion> questions, int tried})>{};
    for (final set in sets) {
      final questions = set.availableQuestions.toList(growable: false);
      subjects[set.subject] = (
        set: set,
        questions: questions,
        tried: questions
            .where((question) => progress.answered.contains(question.id))
            .length,
      );
    }
    final unfinished = [
      for (final data in subjects.values)
        for (final topic in <String?>{
          null,
          for (final q in data.questions) q.topic,
        })
          if (progress.runs[_practiceKey(data.set, topic)] case final run?)
            if (run.ids.every(data.questions.map((q) => q.id).toSet().contains))
              (set: data.set, topic: topic, run: run),
    ];
    final resume = unfinished.firstOrNull;
    final correctOnDiagnostic = progress.diagnosticCorrect;
    // The original diagnostic always had 12 items. Later catalogs can vary.
    final diagnosticTotal = progress.diagnosticTotal ?? 12;
    return ColoredBox(
      color: palette.background,
      child: SafeArea(
        bottom: false,
        child: _PageWidth(
          child: DefaultTextStyle.merge(
            style: TextStyle(color: ink),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.xxl,
                AppSpacing.screenHorizontal,
                AppSpacing.xxl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.tabPractice,
                      style: AppTypeScale.pageTitle(context),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  _PracticeAction(
                    primary: true,
                    icon: Icons.timer_outlined,
                    title: l10n._gedCopy('Full Test', 'စာမေးပွဲ အပြည့်အစုံ'),
                    description: l10n._gedCopy(
                      'Timed test in one subject.',
                      'ဘာသာရပ်ရွေးပြီး ကြာချိန်ကို ကြည့်ပါ။',
                    ),
                    onTap: onFullTest,
                  ),
                  if (resume != null) ...[
                    const SizedBox(height: AppSpacing.sectionGap),
                    SurfaceCard(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: AppSpacing.sm,
                        children: [
                          Text(
                            '${resume.set.subject.shortTitle} · ${l10n._gedCopy("Question ${resume.run.position + 1}", "မေးခွန်း ${resume.run.position + 1}")}',
                            style: AppTypeScale.subheadline(
                              context,
                              color: palette.textSecondary,
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: () =>
                                onPractice(resume.set, resume.topic),
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: Text(
                              resume.topic == null
                                  ? l10n._gedCopy(
                                      'Resume mixed practice',
                                      'ခေါင်းစဉ်စုံ ဆက်လေ့ကျင့်ရန်',
                                    )
                                  : l10n._gedCopy(
                                      'Resume ${gedTopicLabel(resume.topic!)}',
                                      '${gedTopicLabel(resume.topic!)} ဆက်လေ့ကျင့်ရန်',
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else if (focus != null) ...[
                    const SizedBox(height: AppSpacing.sectionGap),
                    SurfaceCard(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n._gedCopy(
                              'Recommended for you',
                              'သင့်အတွက် အကြံပြုချက်',
                            ),
                            style: AppTypeScale.headline(context),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            _focusReason(focus, l10n),
                            style: AppTypeScale.subheadline(
                              context,
                              color: palette.textSecondary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          FilledButton.icon(
                            onPressed: () {
                              if (focus.retry case final question?) {
                                onRetryQuestion(focus.set, question);
                              } else {
                                _openTopic(context, focus.set, focus.topic);
                              }
                            },
                            icon: const Icon(Icons.arrow_forward_rounded),
                            iconAlignment: IconAlignment.end,
                            label: Text(
                              focus.retry == null
                                  ? l10n._gedCopy(
                                      'Practice ${gedTopicLabel(focus.topic)}',
                                      '${gedTopicLabel(focus.topic)} လေ့ကျင့်ရန်',
                                    )
                                  : l10n._gedCopy(
                                      'Review ${gedTopicLabel(focus.topic)}',
                                      '${gedTopicLabel(focus.topic)} ပြန်လေ့ကျင့်ရန်',
                                    ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (correctOnDiagnostic != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    _BaselineCard(
                      correct: correctOnDiagnostic,
                      total: diagnosticTotal,
                    ),
                  ],
                  if (onReviewDiagnostic != null)
                    TextButton.icon(
                      onPressed: onReviewDiagnostic,
                      icon: const Icon(Icons.assignment_outlined),
                      label: Text(
                        l10n._gedCopy(
                          'Review answers',
                          'အဖြေများ ပြန်ကြည့်ရန်',
                        ),
                      ),
                    ),
                  if (onRetrySave != null)
                    TextButton(
                      onPressed: onRetrySave,
                      child: Text(
                        l10n._gedCopy(
                          'Retry saving progress',
                          'တိုးတက်မှုမှတ်တမ်း ပြန်သိမ်းမည်',
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.sm,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          l10n._gedCopy(
                            'Practice by subject',
                            'ဘာသာရပ်အလိုက် လေ့ကျင့်ရန်',
                          ),
                          style: AppTypeScale.title2(context, scale: 0.9),
                        ),
                      ),
                      Text(
                        l10n._gedCopy(
                          subjects.length == 1
                              ? '1 subject'
                              : '${subjects.length} subjects',
                          'ဘာသာရပ် ${subjects.length} ခု',
                        ),
                        style: AppTypeScale.footnote(
                          context,
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _StudyGrid(
                    minTileWidth: 130,
                    tiles: [
                      for (final MapEntry(key: subject, value: data)
                          in subjects.entries)
                        _PracticeButton(
                          onTap: () => onSubject(subject),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _SubjectBadge(subject),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    size: 18,
                                    color: palette.controlBorder,
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.xl),
                              Text(
                                subject.shortTitle,
                                semanticsLabel: subject.title,
                                style: AppTypeScale.headline(context),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                _subjectProgress(
                                  l10n,
                                  data.tried,
                                  data.questions.length,
                                ),
                                style: AppTypeScale.subheadline(
                                  context,
                                  color: palette.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _subjectProgress(AppLocalizations l10n, int tried, int total) {
  if (tried > 0) {
    return l10n._gedCopy('$tried/$total tried', '$tried/$total ဖြေပြီး');
  }
  return l10n._gedCopy(
    total == 1 ? '1 question' : '$total questions',
    'လေ့ကျင့်ရန် မေးခွန်း $total ခု',
  );
}

class _PracticeHeading extends StatelessWidget {
  const _PracticeHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(text, style: AppTypeScale.title2(context)),
  );
}

class _SubjectPractice extends StatelessWidget {
  const _SubjectPractice({
    required this.set,
    required this.progress,
    required this.onBack,
    required this.onPractice,
    required this.onTopic,
  });

  final GedSet set;
  final GedProgress progress;
  final VoidCallback onBack;
  final VoidCallback onPractice;
  final ValueChanged<String> onTopic;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = AppLocalizations.of(context);
    final questions = set.availableQuestions.toList();
    final tried = questions
        .where((q) => progress.answered.contains(q.id))
        .length;
    final topics = <String, List<GedQuestion>>{};
    for (final q in questions) {
      topics.putIfAbsent(q.topic, () => []).add(q);
    }
    final mixed = progress.runs[_practiceKey(set, null)];
    final multiple = topics.length > 1;
    return SafeArea(
      bottom: false,
      child: _PageWidth(
        child: SingleChildScrollView(
          key: PageStorageKey(set.subject),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenHorizontal,
            AppSpacing.sm,
            AppSpacing.screenHorizontal,
            AppSpacing.xxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: onBack,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, AppSpacing.minTouchTarget),
                  ),
                  icon: const Icon(CupertinoIcons.back, size: 22),
                  label: Text(
                    l10n._gedCopy('All subjects', 'ဘာသာရပ်အားလုံး'),
                    style: AppTypeScale.callout(context),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Semantics(
                header: true,
                child: Text(
                  set.subject.shortTitle,
                  style: AppTypeScale.largeTitle(context),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n._gedCopy(
                  '$tried of ${questions.length} tried',
                  '${questions.length} ခုတွင် $tried ခု ဖြေပြီး',
                ),
                style: AppTypeScale.subheadline(
                  context,
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              _PracticeAction(
                icon: mixed != null
                    ? Icons.play_arrow_rounded
                    : Icons.shuffle_rounded,
                primary: true,
                title: mixed != null
                    ? l10n._gedCopy('Resume practice', 'ဆက်လေ့ကျင့်ရန်')
                    : multiple
                    ? l10n._gedCopy(
                        'Practice across topics',
                        'ခေါင်းစဉ်စုံ လေ့ကျင့်ရန်',
                      )
                    : l10n._gedCopy('Start practice', 'စတင်လေ့ကျင့်ရန်'),
                description: mixed != null
                    ? l10n._gedCopy(
                        'Question ${mixed.position + 1}',
                        'မေးခွန်း ${mixed.position + 1}',
                      )
                    : multiple
                    ? l10n._gedCopy(
                        'See your time per question when you finish.',
                        'ပြီးဆုံးချိန်တွင် မေးခွန်းတစ်ခုစီအတွက် ဖြေဆိုချိန်ကို ကြည့်ပါ။',
                      )
                    : l10n._gedCopy(
                        'Get feedback after each answer.',
                        'အဖြေတိုင်းအတွက် ရှင်းလင်းချက်ကို ချက်ချင်းကြည့်ပါ။',
                      ),
                onTap: onPractice,
              ),
              const SizedBox(height: AppSpacing.xxl),
              _PracticeHeading(
                l10n._gedCopy(
                  multiple ? 'Focus on one topic' : 'Topic feedback',
                  'ခေါင်းစဉ်အလိုက် လေ့ကျင့်ရန်',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SurfaceCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    for (final entry in topics.entries) ...[
                      if (entry.key != topics.keys.first)
                        Divider(
                          height: 1,
                          indent: AppSpacing.lg,
                          endIndent: AppSpacing.lg,
                          color: colors.border,
                        ),
                      _TopicRow(
                        topic: entry.key,
                        questions: entry.value,
                        progress: progress,
                        run: progress.runs[_practiceKey(set, entry.key)],
                        onTap: () => onTopic(entry.key),
                      ),
                    ],
                  ],
                ),
              ),
              if (set.missingReferences.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xl),
                GedReferencePreview(set: set),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TopicRow extends StatelessWidget {
  const _TopicRow({
    required this.topic,
    required this.questions,
    required this.progress,
    required this.run,
    required this.onTap,
  });
  final String topic;
  final List<GedQuestion> questions;
  final GedProgress progress;
  final GedSavedRun? run;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final outcomes = [
      for (final q in questions)
        if (progress.responses.containsKey(q.id)) progress.outcomeFor(q),
    ];
    final correct = outcomes.where((o) => o == GedAnswerOutcome.correct).length;
    final missed = outcomes
        .where((o) => o == GedAnswerOutcome.incorrect)
        .length;
    final selfReview = outcomes
        .where((o) => o == GedAnswerOutcome.selfReview)
        .length;
    final detail = [
      if (run != null) l10n._gedCopy('In progress', 'လေ့ကျင့်နေဆဲ'),
      if (correct + missed > 0)
        l10n._gedCopy(
          '$correct of ${correct + missed} correct',
          '${correct + missed} ခုတွင် $correct ခု မှန်သည်',
        ),
      if (missed > 0) l10n._gedCopy('$missed missed', '$missed ခု မှားခဲ့သည်'),
      if (selfReview > 0)
        l10n._gedCopy(
          '$selfReview for self-review',
          '$selfReview ခု ကိုယ်တိုင် ပြန်သုံးသပ်ရန်',
        ),
    ];
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      title: Text(gedTopicLabel(topic), style: AppTypeScale.headline(context)),
      subtitle: Text(
        detail.isEmpty
            ? _subjectProgress(l10n, 0, questions.length)
            : detail.join(' · '),
        style: AppTypeScale.subheadline(context, color: colors.textSecondary),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: colors.textSecondary,
        size: 24,
      ),
    );
  }
}

Color _subjectAccent(BuildContext context, GedSubject subject) {
  final accents = NebulaTheme.accents(context);
  return switch (subject) {
    GedSubject.math => accents.violet,
    GedSubject.languageArts => accents.coral,
    GedSubject.science => accents.teal,
    GedSubject.socialStudies => accents.amber,
  };
}

class _SubjectBadge extends StatelessWidget {
  const _SubjectBadge(this.subject);
  final GedSubject subject;

  @override
  Widget build(BuildContext context) => AccentIcon(
    _subjectSymbol(subject),
    color: _subjectAccent(context, subject),
  );
}

class _PracticeAction extends StatelessWidget {
  const _PracticeAction({
    required this.title,
    required this.icon,
    required this.description,
    required this.onTap,
    this.primary = false,
  });
  final String title;
  final IconData icon;
  final String description;
  final VoidCallback? onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final ink = primary ? NebulaTheme.onBanner : colors.textPrimary;
    final inset = primary
        ? NebulaTheme.mint.withValues(alpha: 0.14)
        : colors.surfaceHigh;
    final largeText = MediaQuery.textScalerOf(context).scale(17) > 22;
    return _PracticeButton(
      onTap: onTap,
      primary: primary,
      child: Row(
        children: [
          if (!largeText) ...[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: inset,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(
                icon,
                size: 22,
                color: primary ? NebulaTheme.mint : ink,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  title,
                  style: AppTypeScale.title2(
                    context,
                    color: ink,
                    scale: 0.95,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: AppTypeScale.subheadline(
                    context,
                    color: primary
                        ? ink.withValues(alpha: 0.8)
                        : colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (!largeText &&
              MediaQuery.sizeOf(context).width >= 360 &&
              onTap != null) ...[
            const SizedBox(width: AppSpacing.sm),
            DecoratedBox(
              decoration: BoxDecoration(shape: BoxShape.circle, color: inset),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Icon(Icons.chevron_right_rounded, size: 18, color: ink),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PracticeButton extends StatelessWidget {
  const _PracticeButton({
    required this.onTap,
    required this.child,
    this.primary = false,
  });
  final VoidCallback? onTap;
  final Widget child;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final radius = BorderRadius.circular(AppRadius.card);
    final ink = primary ? NebulaTheme.onBanner : colors.primary;
    return SurfaceCard(
      featured: primary,
      padding: EdgeInsets.zero,
      child: TextButton(
        onPressed: onTap,
        style:
            TextButton.styleFrom(
              padding: EdgeInsets.all(
                MediaQuery.sizeOf(context).width < 360
                    ? AppSpacing.md
                    : AppSpacing.lg,
              ),
              alignment: Alignment.centerLeft,
              foregroundColor: ink,
              shape: RoundedRectangleBorder(borderRadius: radius),
            ).copyWith(
              side: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.focused)) {
                  return BorderSide(
                    color: primary ? ink : colors.focusRing,
                    width: 2,
                  );
                }
                return BorderSide.none;
              }),
            ),
        child: child,
      ),
    );
  }
}
