part of '../ged_app.dart';

String _goalScoreLabel(AppLocalizations l10n) =>
    l10n._gedCopy('Goal score', 'ရည်မှန်းရမှတ်');

String _passingScoreLabel(AppLocalizations l10n) {
  final passing = GedScoreBand.passing.minimum;
  return l10n._gedCopy('$passing to pass', 'အောင်ရန် $passing မှတ်');
}

extension on GedScoreBand {
  String title(AppLocalizations l10n) => switch (this) {
    GedScoreBand.belowPassing => l10n._gedCopy('Below Passing', 'မအောင်သေး'),
    GedScoreBand.passing => l10n._gedCopy('GED Passing Score', 'GED အောင်မှတ်'),
    GedScoreBand.collegeReady => l10n._gedCopy(
      'GED College Ready',
      'GED ကောလိပ်တက်ရန် အသင့်ဖြစ်',
    ),
    GedScoreBand.collegeReadyCredit => l10n._gedCopy(
      'GED College Ready + Credit',
      'GED ကောလိပ်တက်ရန် အသင့်ဖြစ် + ခရက်ဒစ်',
    ),
  };

  String description(AppLocalizations l10n) => switch (this) {
    GedScoreBand.belowPassing => l10n._gedCopy(
      'Retake this subject. Your other passing scores still count.',
      'ဤဘာသာရပ်ကို ပြန်ဖြေပါ။ အခြားဘာသာရပ်များ၏ အောင်မှတ်များ ဆက်လက်အကျုံးဝင်ပါသည်။',
    ),
    GedScoreBand.passing => l10n._gedCopy(
      'Pass all four subjects to earn your high school equivalency credential.',
      'အထက်တန်းအဆင့် ညီမျှလက်မှတ်ရရန် ဘာသာရပ်လေးခုလုံး အောင်မြင်ရပါမည်။',
    ),
    GedScoreBand.collegeReady => l10n._gedCopy(
      'Your college may waive placement tests or remedial courses.',
      'ကောလိပ်အလိုက် အဆင့်သတ်မှတ်စာမေးပွဲ သို့မဟုတ် ဖြည့်စွက်သင်တန်း ကင်းလွတ်ခွင့် ရနိုင်ပါသည်။',
    ),
    GedScoreBand.collegeReadyCredit => l10n._gedCopy(
      'You may earn up to 10 college credit hours across all four subjects, depending on the college.',
      'ကောလိပ်အလိုက် ဘာသာရပ်လေးခုအတွက် ကောလိပ်ခရက်ဒစ် စုစုပေါင်း ၁၀ နာရီအထိ ရနိုင်ပါသည်။',
    ),
  };
}

String _resultTitle(GedSessionResult result, AppLocalizations l10n) {
  final label = switch (result.kind) {
    GedSessionKind.timedPractice => l10n._gedCopy(
      'Practice test',
      'အချိန်သတ်မှတ် လေ့ကျင့်မှု',
    ),
    GedSessionKind.practice =>
      result.topic ??
          l10n._gedCopy('Mixed practice', 'ခေါင်းစဉ်စုံ လေ့ကျင့်မှု'),
  };
  return '${result.subject.shortTitle} · $label';
}

int? _daysUntilExam(DateTime? examDate) {
  if (examDate == null) return null;
  final today = DateTime.now();
  final days = DateTime.utc(
    examDate.year,
    examDate.month,
    examDate.day,
  ).difference(DateTime.utc(today.year, today.month, today.day)).inDays;
  return days < 0 ? 0 : days;
}

IconData _subjectSymbol(GedSubject subject) => switch (subject) {
  GedSubject.math => Icons.calculate_outlined,
  GedSubject.languageArts => Icons.auto_stories_outlined,
  GedSubject.science => Icons.science_outlined,
  GedSubject.socialStudies => Icons.public_outlined,
};

class _StudyGrid extends StatelessWidget {
  const _StudyGrid({required this.tiles, this.minTileWidth = 144});
  final double minTileWidth;
  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
      if (constraints.maxWidth < (2 * minTileWidth + AppSpacing.md) * scale ||
          scale > 1.5) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: tiles,
        );
      }
      return Column(
        spacing: AppSpacing.md,
        children: [
          for (var i = 0; i < tiles.length; i += 2)
            IntrinsicHeight(
              child: Row(
                spacing: AppSpacing.md,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: tiles[i]),
                  if (i + 1 < tiles.length) Expanded(child: tiles[i + 1]),
                ],
              ),
            ),
        ],
      );
    },
  );
}

class _StudyTile extends StatelessWidget {
  const _StudyTile({
    required this.badge,
    required this.label,
    required this.value,
    required this.onTap,
    this.detail,
    this.editable = false,
  });
  final Widget badge;
  final String label;
  final String value;
  final String? detail;
  final bool editable;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final radius = BorderRadius.circular(AppRadius.card);
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    badge,
                    Icon(
                      editable
                          ? Icons.edit_outlined
                          : Icons.arrow_outward_rounded,
                      size: 17,
                      color: colors.textMuted,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  label,
                  style: AppTypeScale.footnote(
                    context,
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  value,
                  style: editable
                      ? AppTypeScale.title2(context)
                      : AppTypeScale.headline(context),
                ),
                if (detail case final text?) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    text,
                    style: AppTypeScale.footnote(
                      context,
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StudyPlanCard extends StatelessWidget {
  const _StudyPlanCard({required this.progress, this.onTap});
  final GedProgress progress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const ink = NebulaTheme.onBanner;
    final scores = progress.officialScores;
    final count = GedSubject.values.length;
    final passed = scores.values
        .where((score) => score >= GedScoreBand.passing.minimum)
        .length;
    final days = _daysUntilExam(progress.examDate);
    final latest = progress.latestTimedPractice;
    final summary = l10n._gedCopy(
      '$passed of $count subjects passed',
      'ဘာသာရပ် $count ခုအနက် $passed ခု အောင်မြင်',
    );
    final details = [
      if (onTap == null) ...[
        if (scores.length == count)
          '${scores.values.reduce((a, b) => a + b)} / $gedMaximumGoalScore'
        else
          _passingScoreLabel(l10n),
      ] else ...[
        if (days != null) '$days ${l10n.daysUntilExamShort}',
        if (progress.goalScore != null)
          '${_goalScoreLabel(l10n)} ${progress.goalScore}',
        if (days == null && progress.goalScore == null)
          l10n._gedCopy(
            'Set your exam date and goal',
            'စာမေးပွဲရက်နှင့် ရည်မှန်းရမှတ် သတ်မှတ်ပါ',
          ),
      ],
    ];
    final radius = BorderRadius.circular(AppRadius.card);
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.sm,
      children: [
        Text(
          onTap == null
              ? l10n._gedCopy('Official GED progress', 'တရားဝင် GED တိုးတက်မှု')
              : l10n.studyPlanHeader,
          style: AppTypeScale.title2(context, color: ink),
        ),
        Text(summary, style: AppTypeScale.callout(context, color: ink)),
        Text(
          details.join(' · '),
          style: AppTypeScale.footnote(context, color: ink),
        ),
      ],
    );
    final ring = ExcludeSemantics(
      child: SizedBox.square(
        dimension: 88,
        child: CustomPaint(
          painter: _SubjectRing(passed, count, NebulaTheme.mint),
          child: Center(
            child: Text(
              '$passed/$count',
              style: AppTypeScale.title2(context, color: ink),
            ),
          ),
        ),
      ),
    );
    final content = Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          LayoutBuilder(
            builder: (context, box) {
              if (MediaQuery.textScalerOf(context).scale(22) > 29 ||
                  box.maxWidth < 224) {
                return copy;
              }
              return Row(
                spacing: AppSpacing.lg,
                children: [
                  Expanded(child: copy),
                  ring,
                ],
              );
            },
          ),
          if (onTap != null) ...[
            Divider(height: 1, color: ink.withValues(alpha: .25)),
            Row(
              children: [
                Expanded(
                  child: Text(
                    latest?.scorePercent == null
                        ? l10n._gedCopy('View study plan', 'အစီအစဉ်ကြည့်ရန်')
                        : '${l10n._gedCopy('Latest practice test', 'နောက်ဆုံး အချိန်သတ်မှတ် လေ့ကျင့်မှု')} · ${latest!.subject.shortTitle} ${latest.scorePercent}%',
                    style: AppTypeScale.footnote(context, color: ink),
                  ),
                ),
                Icon(Icons.arrow_forward_rounded, color: ink, size: 20),
              ],
            ),
            if (progress.history.firstOrNull case final result?)
              Text(
                '${l10n._gedCopy('Latest feedback', 'နောက်ဆုံး သုံးသပ်ချက်')} · ${_resultTitle(result, l10n)}',
                style: AppTypeScale.footnote(context, color: ink),
              ),
          ],
        ],
      ),
    );
    return SurfaceCard(
      padding: EdgeInsets.zero,
      featured: true,
      child: onTap == null
          ? content
          : Semantics(
              button: true,
              child: InkWell(
                onTap: onTap,
                borderRadius: radius,
                child: content,
              ),
            ),
    );
  }
}

class _SubjectRing extends CustomPainter {
  const _SubjectRing(this.passed, this.count, this.ink);
  final int passed;
  final int count;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final arc = 2 * pi / count;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 7;
    for (var i = 0; i < count; i++) {
      paint.color = i < passed ? ink : ink.withValues(alpha: .25);
      canvas.drawArc(
        (Offset.zero & size).deflate(4),
        -pi / 2 + arc * i + .17,
        arc - .34,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_SubjectRing old) =>
      passed != old.passed || count != old.count || ink != old.ink;
}

class _StudyPlanPage extends StatefulWidget {
  const _StudyPlanPage({
    required this.progress,
    required this.sets,
    required this.onExamDateChanged,
    required this.onGoalScoreChanged,
    required this.onFocus,
    required this.onOfficialScoresChanged,
    required this.onSkillCheck,
  });

  final GedProgress progress;
  final List<GedSet> sets;
  final ValueChanged<DateTime> onExamDateChanged;
  final ValueChanged<int> onGoalScoreChanged;
  final ValueChanged<_PracticeFocus> onFocus;
  final _StartSkillCheck onSkillCheck;
  final ValueChanged<Map<GedSubject, int>> onOfficialScoresChanged;

  @override
  State<_StudyPlanPage> createState() => _StudyPlanPageState();
}

class _StudyPlanPageState extends State<_StudyPlanPage> {
  late DateTime? _examDate = widget.progress.examDate;
  late int? _goalScore = widget.progress.goalScore;
  late Map<GedSubject, int> _officialScores = widget.progress.officialScores;
  late final _questionsById = {
    for (final set in widget.sets)
      for (final question in set.questions) question.id: question,
  };

  Future<void> _pickGoalScore() async {
    final l10n = AppLocalizations.of(context);
    final selected = await _editScore(
      title: _goalScoreLabel(l10n),
      label: l10n._gedCopy('Combined score goal', 'စုစုပေါင်း ရည်မှန်းရမှတ်'),
      current: _goalScore,
      minimum: gedMinimumGoalScore,
      maximum: gedMaximumGoalScore,
    );
    if (!mounted || selected == null) return;
    setState(() => _goalScore = selected);
    widget.onGoalScoreChanged(selected);
  }

  Future<void> _pickOfficialScore(GedSubject subject) async {
    final l10n = AppLocalizations.of(context);
    final selected = await _editScore(
      title: subject.shortTitle,
      label: l10n._gedCopy('Official GED score', 'တရားဝင် GED ရမှတ်'),
      current: _officialScores[subject],
      minimum: GedScoreBand.belowPassing.minimum,
      maximum: GedScoreBand.collegeReadyCredit.maximum,
    );
    if (!mounted || selected == null) return;
    final scores = {..._officialScores, subject: selected};
    setState(() => _officialScores = scores);
    widget.onOfficialScoresChanged(scores);
  }

  Future<int?> _editScore({
    required String title,
    required String label,
    required int? current,
    required int minimum,
    required int maximum,
  }) {
    final l10n = AppLocalizations.of(context);
    final formKey = GlobalKey<FormState>();
    var input = current?.toString() ?? '';
    final range = '$minimum–$maximum';
    return showIosSheet<int>(
      context,
      title: title,
      builder: (sheetContext) {
        void submit() {
          if (formKey.currentState!.validate()) {
            Navigator.of(sheetContext).pop(int.parse(input.trim(), radix: 10));
          }
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                TextFormField(
                  initialValue: input,
                  decoration: InputDecoration(
                    labelText: label,
                    helperText: range,
                  ),
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  onChanged: (value) => input = value,
                  onFieldSubmitted: (_) => submit(),
                  validator: (value) {
                    final score = int.tryParse(value?.trim() ?? '', radix: 10);
                    if (score != null && score >= minimum && score <= maximum) {
                      return null;
                    }
                    return l10n._gedCopy(
                      'Enter a whole number from $range.',
                      '$range အတွင်း ကိန်းပြည့်တစ်ခု ထည့်ပါ။',
                    );
                  },
                ),
                FilledButton(
                  onPressed: submit,
                  child: Text(l10n._gedCopy('Save', 'သိမ်းမည်')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickExamDate() async {
    final now = DateUtils.dateOnly(DateTime.now());
    final limit = DateUtils.addDaysToDate(now, 730);
    final date = await showIosDatePicker(
      context,
      initialDate:
          _examDate != null &&
              !_examDate!.isBefore(now) &&
              !_examDate!.isAfter(limit)
          ? _examDate!
          : DateUtils.addDaysToDate(now, 60),
      minimumDate: now,
      maximumDate: limit,
      cancelLabel: AppLocalizations.of(context).cancelLabel,
      doneLabel: AppLocalizations.of(context).lessonComplete,
    );
    if (!mounted || date == null) return;
    setState(() => _examDate = date);
    widget.onExamDateChanged(date);
  }

  Widget _subjectTile(
    GedSubject subject,
    int? practiceScore,
    AppLocalizations l10n,
  ) {
    final official = _officialScores[subject];
    final details = [
      if (official != null) GedScoreBand.forScore(official).title(l10n),
      if (practiceScore != null)
        l10n._gedCopy(
          'Practice test · $practiceScore% correct',
          'လေ့ကျင့်စာမေးပွဲ · $practiceScore% မှန်',
        ),
    ];
    return _StudyTile(
      badge: _SubjectBadge(subject),
      label: subject.shortTitle,
      value: official == null
          ? l10n._gedCopy('Add score', 'ရမှတ်ထည့်ပါ')
          : '$official / ${GedScoreBand.collegeReadyCredit.maximum}',
      detail: details.isEmpty ? null : details.join('\n'),
      onTap: () => _pickOfficialScore(subject),
      editable: official != null,
    );
  }

  void _openResult(GedSessionResult result) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _SavedSessionSummary(
          result: result,
          questionsById: _questionsById,
          onSkillCheck: widget.onSkillCheck,
        ),
      ),
    );
  }

  Widget _feedbackRow(
    GedSessionResult result,
    AppLocalizations l10n,
    MaterialLocalizations dates, {
    bool showPacing = false,
  }) {
    final date = dates.formatShortDate(result.completedAt.toLocal());
    final score = result.scorePercent;
    final overTarget = showPacing
        ? result.answers.where((answer) {
            final question = _questionsById[answer.questionId];
            final time = answer.time;
            return question != null &&
                time != null &&
                time > gedQuestionTimeTarget(question);
          }).length
        : 0;
    return IosGroupedRow(
      title: Text(_resultTitle(result, l10n)),
      subtitle: Text(
        [
          date,
          if (score != null) '$score%',
          if (overTarget > 0)
            l10n._gedCopy(
              '$overTarget over target',
              'သတ်မှတ်ချိန် ကျော်ခဲ့သည် $overTarget ခု',
            ),
        ].join(' · '),
      ),
      onTap: () => _openResult(result),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dates = MaterialLocalizations.of(context);
    final progress = widget.progress;
    final history = progress.history;
    final latest = history.firstOrNull;
    final latestTests = <GedSubject, GedSessionResult>{};
    for (final result in history) {
      if (result.kind == GedSessionKind.timedPractice) {
        latestTests.putIfAbsent(result.subject, () => result);
      }
    }
    final days = _daysUntilExam(_examDate);
    final focus = _practiceFocus(widget.sets, progress);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.studyPlanHeader)),
      body: SafeArea(
        top: false,
        child: _PageWidth(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            itemCount: latest == null ? 1 : history.length,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.md,
                  children: [
                    _StudyPlanCard(
                      progress: progress.copyWith(
                        officialScores: _officialScores,
                      ),
                    ),
                    _StudyGrid(
                      tiles: [
                        _StudyTile(
                          badge: AccentIcon(
                            Icons.calendar_month_outlined,
                            color: NebulaTheme.accents(context).coral,
                          ),
                          label: l10n.examDateLabel,
                          value: days == null
                              ? l10n._gedCopy('Set date', 'ရက်ရွေးပါ')
                              : '$days ${l10n.daysUntilExamShort}',
                          detail: _examDate == null
                              ? null
                              : dates.formatMediumDate(_examDate!),
                          editable: true,
                          onTap: _pickExamDate,
                        ),
                        _StudyTile(
                          badge: AccentIcon(
                            Icons.flag_outlined,
                            color: NebulaTheme.accents(context).teal,
                          ),
                          label: _goalScoreLabel(l10n),
                          value:
                              _goalScore?.toString() ??
                              l10n._gedCopy('Set goal', 'သတ်မှတ်ပါ'),
                          detail: l10n._gedCopy(
                            'Combined · $gedMinimumGoalScore–$gedMaximumGoalScore',
                            'စုစုပေါင်း · $gedMinimumGoalScore–$gedMaximumGoalScore',
                          ),
                          editable: true,
                          onTap: _pickGoalScore,
                        ),
                      ],
                    ),
                    if (latest != null)
                      IosGroupedSection(
                        header: l10n._gedCopy(
                          'Latest feedback',
                          'နောက်ဆုံး သုံးသပ်ချက်',
                        ),
                        children: [
                          _feedbackRow(latest, l10n, dates, showPacing: true),
                        ],
                      ),
                    if (focus != null)
                      IosGroupedSection(
                        header: l10n._gedCopy(
                          'Recommended focus',
                          'ဦးစားပေး လေ့ကျင့်ရန်',
                        ),
                        children: [
                          IosGroupedRow(
                            title: Text(
                              '${focus.set.subject.shortTitle} · ${focus.topic}',
                            ),
                            subtitle: Text(_focusReason(focus, l10n)),
                            onTap: () => widget.onFocus(focus),
                          ),
                        ],
                      ),
                    Text(
                      l10n._gedCopy('GED scores', 'စာမေးပွဲ ရမှတ်များ'),
                      style: AppTypeScale.headline(context),
                    ),
                    _StudyGrid(
                      tiles: [
                        for (final subject in GedSubject.values)
                          _subjectTile(
                            subject,
                            latestTests[subject]?.scorePercent,
                            l10n,
                          ),
                      ],
                    ),
                    Text(
                      l10n._gedCopy(
                        'Enter scores from your official GED report. Timed practice results show percent correct.',
                        'တရားဝင် GED ရမှတ်စာရင်းမှ ရမှတ်များကို ထည့်ပါ။ အက်ပ်ထဲက စာမေးပွဲရလဒ်များကို အဖြေမှန်ရာခိုင်နှုန်းဖြင့် ပြထားပါသည်။',
                      ),
                      style: AppTypeScale.footnote(context),
                    ),
                    IosGroupedSection(
                      header: l10n._gedCopy(
                        'GED score bands',
                        'GED ရမှတ်အဆင့်များ',
                      ),
                      children: [
                        for (final band in GedScoreBand.values)
                          IosGroupedRow(
                            title: Text(
                              '${band.minimum}–${band.maximum} · ${band.title(l10n)}',
                            ),
                            subtitle: Text(band.description(l10n)),
                          ),
                      ],
                    ),
                    if (history.length > 1)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Text(
                          l10n._gedCopy(
                            'Earlier feedback',
                            'ယခင် လေ့ကျင့်မှု သုံးသပ်ချက်များ',
                          ),
                          style: AppTypeScale.headline(context),
                        ),
                      ),
                    if (history.isEmpty)
                      Text(
                        l10n._gedCopy(
                          'Finish a practice session to see your feedback here.',
                          'လေ့ကျင့်မှု သို့မဟုတ် စာမေးပွဲ ပြီးပါက သုံးသပ်ချက်ကို ဤနေရာတွင် မြင်ရမည်။',
                        ),
                      ),
                  ],
                );
              }
              final result = history[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: IosGroupedSection(
                  children: [_feedbackRow(result, l10n, dates)],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
