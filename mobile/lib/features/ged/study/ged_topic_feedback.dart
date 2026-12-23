part of '../ged_app.dart';

class _GedTopicFeedbackPage extends StatelessWidget {
  const _GedTopicFeedbackPage({
    required this.set,
    required this.onStart,
    required this.topic,
    required this.progress,
    required this.onSkillCheck,
  });

  final GedSet set;
  final VoidCallback onStart;
  final String topic;
  final _StartSkillCheck onSkillCheck;
  final GedProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final questionsById = {
      for (final question in set.questions)
        if (question.topic == topic) question.id: question,
    };
    GedSessionResult? source;
    var answers = <GedSessionAnswer>[];
    for (final session in progress.history) {
      if (session.subject != set.subject) continue;
      final topicAnswers = session.answers
          .where((answer) => questionsById.containsKey(answer.questionId))
          .toList(growable: false);
      if (!topicAnswers.any((answer) => answer.response != null)) continue;
      source = session;
      answers = topicAnswers;
      break;
    }
    if (source == null) {
      answers = [
        for (final question in questionsById.values)
          if (progress.responses[question.id] case final String response
              when response.trim().isNotEmpty)
            GedSessionAnswer(
              questionId: question.id,
              response: response,
              outcome: progress.outcomeFor(question),
              time: null,
            ),
      ];
    }
    final mistakes = _savedMistakes(answers, questionsById, set.subject);
    final correct = answers
        .where((answer) => answer.outcome == GedAnswerOutcome.correct)
        .length;
    final skipped = answers
        .where((answer) => answer.outcome == GedAnswerOutcome.unanswered)
        .length;
    final selfReview = answers
        .where((answer) => answer.outcome == GedAnswerOutcome.selfReview)
        .length;
    final scored = correct + mistakes.length;
    final sourceLabel = source == null
        ? l10n._gedCopy('Saved answers', 'သိမ်းထားသော အဖြေများ')
        : '${_resultTitle(source, l10n)} · '
              '${MaterialLocalizations.of(context).formatShortDate(source.completedAt.toLocal())}';

    return Scaffold(
      appBar: AppBar(title: Text(gedTopicLabel(topic))),
      body: SafeArea(
        bottom: false,
        child: _PageWidth(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            children: [
              Text(set.subject.title, style: AppTypeScale.footnote(context)),
              const SizedBox(height: AppSpacing.sm),
              SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.xs,
                  children: [
                    Text(
                      answers.isEmpty
                          ? l10n._gedCopy(
                              'No feedback yet',
                              'သုံးသပ်ချက် မရှိသေးပါ',
                            )
                          : l10n._gedCopy(
                              'Topic feedback',
                              'ခေါင်းစဉ် သုံးသပ်ချက်',
                            ),
                      style: AppTypeScale.headline(context),
                    ),
                    if (answers.isEmpty)
                      Text(
                        l10n._gedCopy(
                          'Take a practice session on this topic first to get feedback.',
                          'သုံးသပ်ချက် ရရှိရန် ဤခေါင်းစဉ်ကို အရင်လေ့ကျင့်ပါ။',
                        ),
                      )
                    else ...[
                      Text(sourceLabel, style: AppTypeScale.footnote(context)),
                      if (scored > 0)
                        Text(
                          l10n._gedCopy(
                            '$correct of $scored scored answers correct',
                            'ရမှတ်တွက်သော အဖြေ $scored ခုတွင် $correct ခု မှန်သည်',
                          ),
                        ),
                      if (skipped > 0)
                        Text(
                          l10n._gedCopy(
                            '$skipped unanswered',
                            '$skipped ခု မဖြေရသေးပါ',
                          ),
                        ),
                      if (selfReview > 0)
                        Text(
                          l10n._gedCopy(
                            '$selfReview for self-review',
                            '$selfReview ခု ကိုယ်တိုင် ပြန်သုံးသပ်ရန်',
                          ),
                        ),
                    ],
                  ],
                ),
              ),
              if (_hasUnitRateMistake(mistakes)) ...[
                const SizedBox(height: AppSpacing.md),
                _UnitRateFollowUp(
                  mistakes: mistakes,
                  onSkillCheck: onSkillCheck,
                ),
              ],
              if (mistakes.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton(
                  onPressed: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) =>
                          _AnswerReview(entries: mistakes, finished: true),
                    ),
                  ),
                  child: Text(
                    l10n._gedCopy('Review mistakes', 'အမှားများ ပြန်ကြည့်မည်'),
                  ),
                ),
              ],
              if (answers.any((answer) => answer.time != null)) ...[
                const SizedBox(height: AppSpacing.md),
                _PracticePacingSummary(
                  answers: answers,
                  questionsById: questionsById,
                ),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: _PageWidth(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal,
              AppSpacing.sm,
              AppSpacing.screenHorizontal,
              AppSpacing.sm,
            ),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onStart,
                child: Text(l10n._gedCopy('Start practice', 'စလေ့ကျင့်မည်')),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
