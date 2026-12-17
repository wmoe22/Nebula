part of '../ged_app.dart';

String _formatClock(int seconds) =>
    '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';

int _displaySeconds(Duration duration) =>
    (duration.inMicroseconds / Duration.microsecondsPerSecond).ceil();

class _PracticeSession {
  const _PracticeSession({
    required this.title,
    required this.questions,
    this.subject,
    this.timeLimit,
    this.diagnostic,
  }) : topic = null,
       reportsPacing = false;

  const _PracticeSession.practice({
    required this.title,
    required this.questions,
    required this.subject,
    required this.topic,
  }) : timeLimit = null,
       diagnostic = null,
       reportsPacing = true;

  final String title;
  final List<GedQuestion> questions;
  final GedSubject? subject;
  final String? topic;
  final Duration? timeLimit;
  final List<GedDiagnosticItem>? diagnostic;
  final bool reportsPacing;

  bool get isTimed => timeLimit != null && !reportsPacing;
  bool get isPractice => !isTimed && diagnostic == null;

  GedSessionResult? snapshot(_PracticeAttempt attempt, bool timeExpired) {
    final subject = this.subject;
    if (subject == null || (!reportsPacing && !isTimed)) return null;
    final answers = <GedSessionAnswer>[];
    for (final (index, question) in questions.indexed) {
      final response = attempt.answerFor(index, question);
      final time = attempt.questionTimes[index];
      if (reportsPacing && response == null && time == null) continue;
      answers.add(
        GedSessionAnswer(
          questionId: question.id,
          response: response,
          outcome: reportsPacing && response == null
              ? GedAnswerOutcome.unanswered
              : question.solution.assess(response),
          time: time,
        ),
      );
    }
    return GedSessionResult(
      kind: isTimed ? GedSessionKind.timedPractice : GedSessionKind.practice,
      subject: subject,
      topic: topic,
      completedAt: DateTime.now().toUtc(),
      timeExpired: timeExpired,
      answers: answers,
    );
  }
}

class _PracticeCompletion {
  const _PracticeCompletion(this.report);

  final GedSessionResult? report;
}

class _PracticeAttempt {
  _PracticeAttempt({this.deadline, this.review = false});
  DateTime? deadline;
  final bool review;
  final elapsed = Stopwatch();
  int position = 0;
  final choices = <int, int>{};
  final drafts = <int, String>{};
  final questionTimes = <int, Duration>{};

  factory _PracticeAttempt.restore(
    GedSavedRun run,
    List<GedQuestion> questions,
  ) {
    final attempt = _PracticeAttempt(deadline: run.deadline, review: run.review)
      ..position = run.position;
    for (final (index, question) in questions.indexed) {
      final response = run.responses[question.id];
      if (question is GedChoiceQuestion && response != null) {
        for (final (i, choice) in question.choices.indexed) {
          if (gedChoiceLabel(i, choice) == response) attempt.choices[index] = i;
        }
      } else if (response != null) {
        attempt.drafts[index] = response;
      }
      final micros = run.timeMicros[question.id];
      if (micros != null) {
        attempt.questionTimes[index] = Duration(microseconds: micros);
      }
    }
    return attempt;
  }

  GedSavedRun snapshot(List<GedQuestion> questions) => GedSavedRun(
    ids: [for (final q in questions) q.id],
    position: position,
    responses: {
      for (final (index, q) in questions.indexed)
        if (answerFor(index, q) case final String value) q.id: value,
    },
    timeMicros: {
      for (final entry in questionTimes.entries)
        questions[entry.key].id: entry.value.inMicroseconds,
    },
    deadline: deadline,
    review: review,
  );

  String? answerFor(int index, GedQuestion question) {
    switch (question) {
      case GedChoiceQuestion(:final choices):
        final choice = this.choices[index];
        return choice == null ? null : gedChoiceLabel(choice, choices[choice]);
      case GedWrittenQuestion():
        final draft = drafts[index]?.trim();
        return draft == null || draft.isEmpty ? null : draft;
    }
  }

  GedAnswerOutcome outcomeFor(int index, GedQuestion question) =>
      question.solution.assess(answerFor(index, question));
}

class _PracticeScreen extends StatefulWidget {
  const _PracticeScreen({
    required this.session,
    required this.attempt,
    required this.onCheckpoint,
    required this.onSkillCheck,
  });

  final VoidCallback onCheckpoint;
  final _StartSkillCheck onSkillCheck;

  final _PracticeSession session;
  final _PracticeAttempt attempt;

  @override
  State<_PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<_PracticeScreen> {
  final _scroll = ScrollController();
  Timer? _clock;
  Timer? _expiry;
  late final AppLifecycleListener _lifecycle;
  Duration _questionStartedAt = Duration.zero;
  bool _finished = false;

  Stopwatch get _elapsed => widget.attempt.elapsed;

  Duration get _sessionElapsed {
    final limit = widget.session.timeLimit;
    final deadline = widget.attempt.deadline;
    if (deadline == null || limit == null) return _elapsed.elapsed;
    final left = deadline.difference(DateTime.now());
    if (left <= Duration.zero) return limit;
    if (left >= limit) return Duration.zero;
    return limit - left;
  }

  Duration? get _remaining {
    final limit = widget.session.timeLimit;
    return limit == null ? null : limit - _sessionElapsed;
  }

  bool get _locked => _finished || _remaining == Duration.zero;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (ModalRoute.of(context)?.isCurrent == true) _canContinue();
      },
    );
    final remaining = _remaining;
    _elapsed.start();
    _questionStartedAt = _sessionElapsed;
    if (remaining == null) return;
    _clock = Timer.periodic(const Duration(seconds: 1), (_) => _tickTimer());
    _expiry = Timer(remaining, _tickTimer);
  }

  void _tickTimer() {
    if (_finished) return;
    if (_remaining != Duration.zero) {
      setState(() {});
      return;
    }
    _clock?.cancel();
    _expiry?.cancel();
    _elapsed.stop();
    if (widget.session.reportsPacing &&
        ModalRoute.of(context)?.isCurrent == true) {
      _finish();
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {});
  }

  void _recordQuestionTime() {
    if (!widget.session.reportsPacing && !widget.session.isTimed) return;
    final elapsed = _sessionElapsed;
    final time = elapsed - _questionStartedAt;
    _questionStartedAt = elapsed;
    if (time <= Duration.zero) return;
    final attempt = widget.attempt;
    attempt.questionTimes.update(
      attempt.position,
      (previous) => previous + time,
      ifAbsent: () => time,
    );
  }

  @override
  void dispose() {
    _clock?.cancel();
    _expiry?.cancel();
    _elapsed.stop();
    if (!_finished) _recordQuestionTime();
    _lifecycle.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _choose(int? choice) {
    if (_locked || choice == null) return;
    setState(() => widget.attempt.choices[widget.attempt.position] = choice);
    widget.onCheckpoint();
  }

  bool _checking = false;

  Future<bool> _canContinue() async {
    if (_checking || _finished) return false;
    _checking = true;
    try {
      final online = await _requireConnection(context);
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return false;
      if (!online) Navigator.of(context).pop();
      return online;
    } finally {
      _checking = false;
    }
  }

  Future<void> _showQuestion(int index) async {
    if (index == widget.attempt.position) return;
    if (_locked || !await _canContinue() || !mounted || _locked) return;
    _recordQuestionTime();
    FocusScope.of(context).unfocus();
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() => widget.attempt.position = index);
    widget.onCheckpoint();
  }

  Future<void> _openQuestionList() async {
    if (!await _canContinue() || !mounted) return;
    FocusScope.of(context).unfocus();
    final index = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        builder: (_) => _AnswerReview.forSession(
          session: widget.session,
          attempt: widget.attempt,
        ),
      ),
    );
    if (mounted && index != null) _showQuestion(index);
  }

  Future<void> _finish() async {
    if (!await _canContinue() || !mounted) return;
    final timeExpired = _remaining == Duration.zero;
    _finished = true;
    _clock?.cancel();
    _expiry?.cancel();
    _elapsed.stop();
    _recordQuestionTime();
    FocusScope.of(context).unfocus();
    final session = widget.session;
    final attempt = widget.attempt;
    final report = session.snapshot(attempt, timeExpired);
    final skillCheck = widget.onSkillCheck;
    Navigator.of(context).pushReplacement<void, _PracticeCompletion>(
      MaterialPageRoute(
        builder: (_) => report == null
            ? _SessionSummary(session: session, attempt: attempt)
            : _SavedSessionSummary(
                result: report,
                onSkillCheck: skillCheck,
                questionsById: {
                  for (final question in session.questions)
                    question.id: question,
                },
              ),
      ),
      result: _PracticeCompletion(report),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = AppColors.of(context);
    final session = widget.session;
    final questions = session.questions;
    final attempt = widget.attempt;
    final index = attempt.position;
    final question = questions[index];
    final atEnd = index == questions.length - 1;
    final stimulus = question.stimulus;
    final remaining = _remaining;
    final seconds = remaining == null ? null : _displaySeconds(remaining);
    final diagnostic = session.diagnostic;
    final canAdvance = !atEnd && !_locked;
    return PopScope<_PracticeCompletion>(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && !_finished) {
          _recordQuestionTime();
          widget.onCheckpoint();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(session.title, overflow: TextOverflow.ellipsis),
          actions: [
            if (seconds != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpacing.md),
                child: Semantics(
                  label:
                      '${seconds ~/ 60} minutes and ${seconds % 60} seconds remaining',
                  excludeSemantics: true,
                  child: Text(
                    _formatClock(seconds),
                    style: AppTypeScale.callout(
                      context,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
        body: SafeArea(
          bottom: false,
          child: _PageWidth(
            child: ListView(
              controller: _scroll,
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
              children: [
                if (!session.isPractice || questions.length > 1) ...[
                  Text(
                    l10n._gedCopy(
                      '${index + 1} of ${questions.length} in this set',
                      'မေးခွန်း ${questions.length} ခုအနက် ${index + 1} ခုမြောက်',
                    ),
                    style: AppTypeScale.footnote(
                      context,
                      color: palette.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ExcludeSemantics(
                    child: LinearProgressIndicator(
                      value: (index + 1) / questions.length,
                      minHeight: AppSpacing.xs,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
                  const SizedBox(height: 22),
                ],
                if (remaining == Duration.zero) ...[
                  Semantics(liveRegion: true, child: const Text('Time is up')),
                  const SizedBox(height: 12),
                ],
                if (session.reportsPacing && atEnd) ...[
                  Text(
                    l10n._gedCopy(
                      'Last available question',
                      'နောက်ဆုံး မေးခွန်း',
                    ),
                    style: AppTypeScale.footnote(
                      context,
                      color: palette.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                if (diagnostic != null)
                  Text(
                    diagnostic[index].subject.title,
                    style: AppTypeScale.footnote(
                      context,
                      color: palette.textSecondary,
                    ),
                  ),
                if (!session.isPractice || session.title != question.topic) ...[
                  Text(
                    session.isPractice
                        ? question.topic
                        : diagnostic == null
                        ? question.label
                        : 'Question ${index + 1}',
                    style: AppTypeScale.title2(context),
                  ),
                  const SizedBox(height: 12),
                ],
                if (question.figure case final figure?
                    when question is! GedChoiceQuestion ||
                        question.regions.isEmpty) ...[
                  _GedFigure(
                    asset: figure.asset,
                    description: figure.description,
                  ),
                  const SizedBox(height: 12),
                ],
                if (stimulus != null) ...[
                  SurfaceCard(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: GedPassage(stimulus),
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
                Text(
                  question.prompt,
                  style: AppTypeScale.headline(context).copyWith(height: 1.45),
                ),
                const SizedBox(height: 18),
                switch (question) {
                  GedChoiceQuestion(:final choices, :final dropdown)
                      when dropdown =>
                    DropdownButtonFormField<int>(
                      key: ValueKey(question.id),
                      initialValue: attempt.choices[index],
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.yourAnswerLabel,
                      ),
                      items: [
                        for (final (i, choice) in choices.indexed)
                          DropdownMenuItem(value: i, child: Text(choice)),
                      ],
                      onChanged: _locked ? null : _choose,
                    ),
                  GedChoiceQuestion(:final regions) when regions.isNotEmpty =>
                    _AreaResponse(
                      question: question,
                      selected: attempt.choices[index],
                      onChanged: _locked ? null : _choose,
                    ),
                  GedChoiceQuestion(:final choices) => RadioGroup<int>(
                    groupValue: attempt.choices[index],
                    onChanged: _choose,
                    child: Column(
                      children: [
                        for (final (i, choice) in choices.indexed)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Card(
                              margin: EdgeInsets.zero,
                              clipBehavior: Clip.antiAlias,
                              color: attempt.choices[index] == i
                                  ? palette.primaryContainer
                                  : palette.surfaceLow,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.md,
                                ),
                                side: BorderSide(
                                  color: attempt.choices[index] == i
                                      ? palette.primary
                                      : palette.controlBorder,
                                ),
                              ),
                              child: RadioListTile<int>(
                                value: i,
                                enabled: !_locked,
                                selected: attempt.choices[index] == i,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.md,
                                  vertical: AppSpacing.xs,
                                ),
                                title: Text(gedChoiceLabel(i, choice)),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  GedWrittenQuestion(:final orderOptions)
                      when orderOptions.isNotEmpty =>
                    _OrderResponse(
                      options: orderOptions,
                      response: attempt.drafts[index],
                      onChanged: _locked
                          ? null
                          : (value) {
                              setState(() => attempt.drafts[index] = value);
                              widget.onCheckpoint();
                            },
                    ),
                  GedWrittenQuestion(:final isExtendedResponse) =>
                    TextFormField(
                      key: ValueKey(index),
                      initialValue: attempt.drafts[index],
                      readOnly: _locked,
                      minLines: isExtendedResponse ? 6 : 2,
                      maxLines: 10,
                      decoration: InputDecoration(
                        labelText: l10n._gedCopy('Your answer', 'သင့်အဖြေ'),
                      ),
                      onChanged: (value) {
                        if (_locked) return;
                        attempt.drafts[index] = value;
                        widget.onCheckpoint();
                      },
                    ),
                },
              ],
            ),
          ),
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            color: palette.background,
            border: Border(top: BorderSide(color: palette.border)),
          ),
          child: SafeArea(
            top: false,
            child: _PageWidth(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: OverflowBar(
                  alignment: index == 0
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.spaceBetween,
                  spacing: 8,
                  overflowSpacing: 4,
                  overflowAlignment: OverflowBarAlignment.center,
                  children: [
                    if (index > 0)
                      TextButton(
                        onPressed: () => _showQuestion(index - 1),
                        child: Text(l10n._gedCopy('Previous', 'နောက်သို့')),
                      ),
                    if (session.isTimed)
                      TextButton(
                        onPressed: _openQuestionList,
                        child: Text(
                          l10n._gedCopy('Question list', 'မေးခွန်းစာရင်း'),
                        ),
                      ),
                    if (diagnostic == null && canAdvance)
                      OutlinedButton(
                        onPressed: _finish,
                        child: Text(l10n.finishLesson),
                      ),
                    FilledButton(
                      onPressed: canAdvance
                          ? () => _showQuestion(index + 1)
                          : _finish,
                      child: Text(
                        canAdvance
                            ? l10n._gedCopy('Next', 'ဆက်မည်')
                            : diagnostic == null
                            ? l10n.finishLesson
                            : l10n._gedCopy(
                                'Finish diagnostic',
                                'အရည်အချင်းစစ် ပြီးမည်',
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SessionSummary extends StatelessWidget {
  const _SessionSummary({required this.session, required this.attempt});

  final _PracticeSession session;
  final _PracticeAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final diagnostic = session.diagnostic;
    return _SessionResultsPage(
      title: diagnostic == null ? 'Practice complete' : 'Diagnostic results',
      mistakes: _AnswerReview.forSession(
        session: session,
        attempt: attempt,
        finished: true,
      ).entries,
      children: [
        if (diagnostic != null)
          _DiagnosticSummary(diagnostic: diagnostic, attempt: attempt)
        else
          _PracticeSummary(session: session, attempt: attempt),
      ],
    );
  }
}

class _SavedSessionSummary extends StatelessWidget {
  final _StartSkillCheck onSkillCheck;
  const _SavedSessionSummary({
    required this.onSkillCheck,
    required this.result,
    required this.questionsById,
  });

  final GedSessionResult result;
  final Map<String, GedQuestion> questionsById;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final timedPractice = result.kind == GedSessionKind.timedPractice;
    final score = result.scorePercent;
    final answered = result.answers
        .where((answer) => answer.response != null)
        .length;
    final unanswered = result.answers
        .where((answer) => answer.outcome == GedAnswerOutcome.unanswered)
        .length;
    final selfReview = result.answers
        .where((answer) => answer.outcome == GedAnswerOutcome.selfReview)
        .length;
    final topic = result.topic;
    final mistakes = _savedMistakes(
      result.answers,
      questionsById,
      result.subject,
    );
    final missedByTopic = <String, int>{};
    for (final entry in mistakes) {
      if (entry.question?.topic case final String missedTopic) {
        missedByTopic.update(
          missedTopic,
          (count) => count + 1,
          ifAbsent: () => 1,
        );
      }
    }
    final focus = missedByTopic.entries.fold<MapEntry<String, int>?>(
      null,
      (top, entry) => top == null || entry.value > top.value ? entry : top,
    );
    final heading = switch ((timedPractice, score, answered)) {
      (true, final int percent, _) => '$percent% correct',
      (false, final int _, _) =>
        '${result.correct} of ${result.scoredTotal} correct',
      (_, _, 0) => 'No answers submitted',
      _ => '$answered answered',
    };
    final date = MaterialLocalizations.of(
      context,
    ).formatMediumDate(result.completedAt.toLocal());
    return _SessionResultsPage(
      title: timedPractice ? 'Timed practice results' : 'Practice results',
      mistakes: mistakes,
      children: [
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(
                '${result.subject.title} · ${topic ?? (timedPractice ? 'Practice test' : 'All topics')}',
                style: AppTypeScale.footnote(context),
              ),
              Text(date, style: AppTypeScale.footnote(context)),
              Text(heading, style: AppTypeScale.title2(context)),

              if (timedPractice && score != null)
                Text('${result.correct} of ${result.scoredTotal} correct'),
              if (mistakes.isNotEmpty || unanswered > 0)
                Text('${mistakes.length} incorrect · $unanswered unanswered'),
              if (selfReview > 0) Text('$selfReview for self-review'),
              if (focus != null)
                Text(
                  l10n._gedCopy(
                    'Review your missed answers in ${focus.key}.',
                    '${focus.key} တွင် မှားခဲ့သော အဖြေများကို ပြန်လေ့လာပါ။',
                  ),
                ),
            ],
          ),
        ),
        for (final (index, answer) in result.answers.indexed)
          if (questionsById[answer.questionId]
              case final GedWrittenQuestion question
              when question.isExtendedResponse &&
                  answer.outcome == GedAnswerOutcome.selfReview) ...[
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton(
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => _GedResponsePage(
                    subject: result.subject,
                    question: question,
                    response: answer.response,
                    outcome: answer.outcome,
                    canRetry: false,
                  ),
                ),
              ),
              child: Text(
                l10n._gedCopy(
                  'Review written response ${index + 1}',
                  'ရေးသားထားသော အဖြေ ${index + 1} ကို ပြန်သုံးသပ်ရန်',
                ),
              ),
            ),
          ],
        if (_hasUnitRateMistake(mistakes)) ...[
          const SizedBox(height: AppSpacing.md),
          _UnitRateFollowUp(mistakes: mistakes, onSkillCheck: onSkillCheck),
        ],
        if (result.timeExpired ||
            result.answers.any((answer) => answer.time != null)) ...[
          const SizedBox(height: AppSpacing.md),
          _PracticePacingSummary(
            answers: result.answers,
            questionsById: questionsById,
            timeExpired: result.timeExpired,
          ),
        ],
      ],
    );
  }
}

typedef _ReviewEntry = ({
  String label,
  GedQuestion? question,
  GedSubject? subject,
  String? response,
  String? detailTitle,
  int? index,
});

List<_ReviewEntry> _savedMistakes(
  List<GedSessionAnswer> answers,
  Map<String, GedQuestion> questionsById,
  GedSubject subject,
) => [
  for (final answer in answers)
    if (answer.outcome == GedAnswerOutcome.incorrect)
      (
        label:
            questionsById[answer.questionId]?.label ?? 'Unavailable question',
        question: questionsById[answer.questionId],
        subject: subject,
        response: answer.response,
        detailTitle: null,
        index: null,
      ),
];

class _SessionResultsPage extends StatelessWidget {
  const _SessionResultsPage({
    required this.title,
    required this.children,
    required this.mistakes,
  });

  final String title;
  final List<Widget> children;
  final List<_ReviewEntry> mistakes;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: _PageWidth(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            children: [
              ...children,
              const SizedBox(height: AppSpacing.lg),
              if (mistakes.isEmpty)
                const Text('No mistakes to review')
              else
                FilledButton(
                  onPressed: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) =>
                          _AnswerReview(entries: mistakes, finished: true),
                    ),
                  ),
                  child: const Text('Review mistakes'),
                ),
              const SizedBox(height: AppSpacing.xs),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Done'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnswerReview extends StatelessWidget {
  const _AnswerReview({required this.entries, required this.finished});

  factory _AnswerReview.forSession({
    required _PracticeSession session,
    required _PracticeAttempt attempt,
    bool finished = false,
  }) {
    final entries = <_ReviewEntry>[];
    final diagnostic = finished ? session.diagnostic : null;
    for (final (index, question) in session.questions.indexed) {
      final response = attempt.answerFor(index, question);
      if (finished &&
          question.solution.assess(response) != GedAnswerOutcome.incorrect) {
        continue;
      }
      final item = diagnostic?[index];
      entries.add((
        label: item == null
            ? question.label
            : 'Question ${index + 1} · ${item.subject.shortTitle}',
        question: question,
        subject: item?.subject ?? session.subject,
        response: response,
        detailTitle: item == null ? null : 'Question ${index + 1}',
        index: index,
      ));
    }
    return _AnswerReview(entries: entries, finished: finished);
  }

  final List<_ReviewEntry> entries;
  final bool finished;

  @override
  Widget build(BuildContext context) {
    final answered = entries.where((entry) => entry.response != null).length;
    final colors = AppColors.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(finished ? 'Review mistakes' : 'Question list'),
      ),
      body: SafeArea(
        child: _PageWidth(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            itemCount: entries.length + 1,
            itemBuilder: (context, rowIndex) {
              if (rowIndex == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        finished
                            ? '${entries.length} incorrect'
                            : '$answered of ${entries.length} answered',
                        style: AppTypeScale.title2(context),
                      ),
                      if (finished) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Open a question for its worked explanation.',
                          style: AppTypeScale.subheadline(
                            context,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }
              final entry = entries[rowIndex - 1];
              final question = entry.question;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    title: Text(entry.label),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (finished)
                          const _AnswerStatus(
                            outcome: GedAnswerOutcome.incorrect,
                          ),
                        Text(
                          entry.response ?? 'Unanswered',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    trailing: question == null
                        ? null
                        : const Icon(Icons.chevron_right),
                    onTap: question == null
                        ? null
                        : () {
                            if (!finished) {
                              Navigator.of(context).pop(entry.index);
                              return;
                            }
                            Navigator.of(context).push<void>(
                              MaterialPageRoute(
                                builder: (_) => _GedResponsePage(
                                  subject: entry.subject,
                                  question: question,
                                  response: entry.response,
                                  title: entry.detailTitle,
                                  outcome: GedAnswerOutcome.incorrect,
                                  canRetry: false,
                                ),
                              ),
                            );
                          },
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AnswerStatus extends StatelessWidget {
  const _AnswerStatus({required this.outcome});

  final GedAnswerOutcome outcome;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final color = switch (outcome) {
      GedAnswerOutcome.correct => colors.success,
      GedAnswerOutcome.incorrect => colors.error,
      _ => colors.textSecondary,
    };
    final l10n = AppLocalizations.of(context);
    return Text(
      switch (outcome) {
        GedAnswerOutcome.correct => l10n.correctFeedback,
        GedAnswerOutcome.incorrect => l10n._gedCopy(outcome.label, 'မှားသည်'),
        GedAnswerOutcome.unanswered => l10n._gedCopy(
          outcome.label,
          'မဖြေရသေးပါ',
        ),
        GedAnswerOutcome.selfReview => l10n._gedCopy(
          outcome.label,
          'ကိုယ်တိုင်စစ်ဆေးရန်',
        ),
      },
      style: AppTypeScale.footnote(
        context,
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _PracticeSummary extends StatelessWidget {
  const _PracticeSummary({required this.session, required this.attempt});

  final _PracticeSession session;
  final _PracticeAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final isPractice = session.isPractice;
    final counts = <GedAnswerOutcome, int>{};
    var answered = 0;
    for (final (index, question) in session.questions.indexed) {
      final response = attempt.answerFor(index, question);
      if (isPractice && response == null) continue;
      if (response != null) answered++;
      final outcome = question.solution.assess(response);
      counts.update(outcome, (count) => count + 1, ifAbsent: () => 1);
    }
    final correct = counts[GedAnswerOutcome.correct] ?? 0;
    final incorrect = counts[GedAnswerOutcome.incorrect] ?? 0;
    final unanswered = counts[GedAnswerOutcome.unanswered] ?? 0;
    final selfReview = counts[GedAnswerOutcome.selfReview] ?? 0;
    final total = isPractice ? answered : session.questions.length;
    final scored = total - selfReview;
    final result = switch ((isPractice, scored, answered)) {
      (true, _, 0) => 'No answers submitted',
      (true, 0, _) => '$answered answered',
      (false, 0, _) => '$answered of $total answered',
      _ => '$correct of $scored correct',
    };
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(result, style: AppTypeScale.title2(context)),
          if (incorrect > 0 || unanswered > 0) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              isPractice
                  ? '$incorrect incorrect'
                  : '$incorrect incorrect · $unanswered unanswered',
            ),
          ],
          if (selfReview > 0) ...[
            const SizedBox(height: AppSpacing.xs),
            Text('$selfReview for self-review'),
          ],
        ],
      ),
    );
  }
}

class _PracticePacingSummary extends StatelessWidget {
  const _PracticePacingSummary({
    required this.answers,
    required this.questionsById,
    this.timeExpired = false,
  });

  final List<GedSessionAnswer> answers;
  final Map<String, GedQuestion> questionsById;
  final bool timeExpired;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final timings =
        <
          ({
            GedQuestion? question,
            Duration duration,
            Duration? target,
            GedAnswerOutcome outcome,
          })
        >[];
    var total = Duration.zero;
    var overTarget = 0;
    for (final answer in answers) {
      final duration = answer.time;
      if (duration == null) continue;
      final question = questionsById[answer.questionId];
      final target = question == null ? null : gedQuestionTimeTarget(question);
      if (target != null && duration > target) overTarget++;
      total += duration;
      timings.add((
        question: question,
        duration: duration,
        target: target,
        outcome: answer.outcome,
      ));
    }
    timings.sort((a, b) => b.duration.compareTo(a.duration));
    final average = timings.isEmpty ? Duration.zero : total ~/ timings.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(
                l10n._gedCopy('Pacing feedback', 'ဖြေဆိုချိန် သုံးသပ်ချက်'),
                style: AppTypeScale.headline(context),
              ),
              if (timeExpired)
                Text(l10n._gedCopy('Time is up.', 'အချိန်ပြည့်သွားပါပြီ။')),
              Text(
                '${l10n._gedCopy('Time used', 'သုံးခဲ့သည့်အချိန်')} · ${_formatClock(_displaySeconds(total))}',
              ),
              if (timings.isNotEmpty)
                Text(
                  '${l10n._gedCopy('Average per question', 'မေးခွန်းတစ်ခုလျှင် ပျမ်းမျှ')} · ${_formatClock(_displaySeconds(average))}',
                ),
              if (overTarget > 0) ...[
                Text(
                  '${l10n._gedCopy('Over target', 'သတ်မှတ်ချိန် ကျော်သောမေးခွန်းများ')} · $overTarget',
                ),
                Text(
                  l10n._gedCopy(
                    'When a question takes longer than its target, try moving on and coming back if you have time.',
                    'သတ်မှတ်ချိန်ထက် ကြာနေပါက နောက်မေးခွန်းကို ဆက်ဖြေပြီး အချိန်ကျန်လျှင် ပြန်လာပါ။',
                  ),
                ),
              ],
            ],
          ),
        ),
        if (timings.isNotEmpty)
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: ExpansionTile(
              title: Text(
                l10n._gedCopy('Question times', 'မေးခွန်းအလိုက် ဖြေဆိုချိန်'),
              ),
              subtitle: Text(
                '${l10n._gedCopy('Longest', 'အကြာဆုံး')} · '
                '${timings.first.question?.label ?? 'Unavailable question'} · '
                '${_formatClock(_displaySeconds(timings.first.duration))}',
              ),
              shape: const Border(),
              collapsedShape: const Border(),
              children: [
                for (final (:question, :duration, :target, :outcome) in timings)
                  ListTile(
                    title: Text(
                      question == null
                          ? 'Unavailable question'
                          : '${question.label} · ${question.topic}',
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (question != null)
                          Text(
                            question.prompt,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        _AnswerStatus(outcome: outcome),
                      ],
                    ),
                    trailing: Text(
                      [
                        _formatClock(_displaySeconds(duration)),
                        if (target != null)
                          '${l10n._gedCopy('Target', 'သတ်မှတ်ချိန်')} ${_formatClock(target.inSeconds)}',
                      ].join('\n'),
                      textAlign: TextAlign.end,
                      style: AppTypeScale.footnote(
                        context,
                        color: target != null && duration > target
                            ? AppColors.of(context).error
                            : AppColors.of(context).textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _DiagnosticSummary extends StatelessWidget {
  const _DiagnosticSummary({required this.diagnostic, required this.attempt});

  final List<GedDiagnosticItem> diagnostic;
  final _PracticeAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final scores = <GedSubject, ({int correct, int total})>{};
    for (final (index, item) in diagnostic.indexed) {
      final previous = scores[item.subject] ?? (correct: 0, total: 0);
      final right =
          attempt.outcomeFor(index, item.question) == GedAnswerOutcome.correct;
      scores[item.subject] = (
        correct: previous.correct + (right ? 1 : 0),
        total: previous.total + 1,
      );
    }
    final correct = scores.values.fold(
      0,
      (total, subject) => total + subject.correct,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$correct of ${diagnostic.length} correct',
          style: AppTypeScale.title2(context),
        ),
        const SizedBox(height: AppSpacing.sm),
        IosGroupedSection(
          children: [
            for (final MapEntry(key: subject, value: score) in scores.entries)
              IosGroupedRow(
                title: Text(subject.shortTitle),
                subtitle: Text('${score.correct} of ${score.total} correct'),
              ),
          ],
        ),
      ],
    );
  }
}
