part of '../ged_app.dart';

class _TeachingNotes extends StatelessWidget {
  const _TeachingNotes({
    super.key,
    required this.question,
    required this.response,
    this.practice = false,
    this.review = false,
  });

  final GedQuestion question;
  final String? response;
  final bool practice;
  final bool review;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = AppColors.of(context);
    final reasons = question.solution.wrongReasons;
    final others = reasons.entries.where((entry) => entry.key != response);
    final strategy =
        gedStrategies[question.skill ?? question.topic] ??
        (review ? _topicStrategy(question.topic) : null);

    Widget section(IconData icon, String title, List<Widget> children) =>
        ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          leading: Icon(icon, size: 21, color: palette.textSecondary),
          tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          childrenPadding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          title: Text(
            title,
            style: AppTypeScale.callout(context, fontWeight: FontWeight.w600),
          ),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.sm,
              children: children,
            ),
          ],
        );

    final method = [
      if (strategy != null) ...[
        GedPassage(strategy.method),
        Text(
          l10n._gedCopy('Teacher’s tip', 'ဆရာ့အကြံပြုချက်'),
          style: AppTypeScale.headline(context),
        ),
        GedPassage(strategy.tip),
      ],
    ];
    if (review) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: section(
              CupertinoIcons.lightbulb,
              l10n._gedCopy('How to solve', 'ဘယ်လို ဖြေမလဲ'),
              method.isNotEmpty
                  ? method
                  : [
                      GedPassage(
                        l10n._gedCopy(
                          'Read the question again and identify what it asks for. Try answering without looking at the solution. Compare your reasoning with the explanation and find the first step where they differ.',
                          'မေးခွန်းကို ပြန်ဖတ်ပြီး မေးထားတာကို ရှာပါ။ အဖြေမကြည့်ဘဲ ပြန်ဖြေကြည့်ပါ။ ရှင်းလင်းချက်နဲ့ နှိုင်းယှဉ်ပြီး ပထမဆုံး ကွဲလွဲတဲ့အဆင့်ကို ရှာပါ။',
                        ),
                      ),
                    ],
            ),
          ),
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: section(
              CupertinoIcons.doc_text,
              l10n._gedCopy('Question and answer', 'မေးခွန်းနှင့် အဖြေ'),
              [
                if (question.stimulus case final stimulus?)
                  GedPassage(stimulus),
                if (question.figure case final figure?)
                  _GedFigure(
                    asset: figure.asset,
                    description: figure.description,
                  ),
                Text(question.prompt, style: AppTypeScale.headline(context)),
                if (question case GedChoiceQuestion(:final choices))
                  for (final (index, choice) in choices.indexed) ...[
                    Divider(height: AppSpacing.lg, color: palette.border),
                    Text(
                      gedChoiceLabel(index, choice),
                      style: AppTypeScale.headline(context),
                    ),
                    if (reasons[gedChoiceLabel(index, choice)]
                        case final reason?)
                      GedPassage(reason),
                  ],
                if (question case GedWrittenQuestion(:final orderOptions))
                  for (final option in orderOptions) Text(option),
                Divider(height: AppSpacing.lg, color: palette.border),
                Text(
                  l10n._gedCopy('Correct answer', 'အဖြေမှန်'),
                  style: AppTypeScale.headline(context, color: palette.success),
                ),
                GedPassage(question.solution.answer),
              ],
            ),
          ),
        ],
      );
    }
    final sections = [
      if (strategy != null)
        section(
          CupertinoIcons.lightbulb,
          l10n._gedCopy('How to solve this', 'ဒီမေးခွန်းကို ဘယ်လို ဖြေမလဲ'),
          method,
        ),
      if (others.isNotEmpty)
        section(
          CupertinoIcons.list_bullet,
          l10n._gedCopy('Other choices', 'အခြားအဖြေများ'),
          [
            for (final entry in others) ...[
              Text(entry.key, style: AppTypeScale.headline(context)),
              GedPassage(entry.value),
            ],
          ],
        ),
      if (practice && (question.figure != null || question.stimulus != null))
        section(
          CupertinoIcons.doc_text,
          l10n._gedCopy('Question material', 'မေးခွန်း အချက်အလက်များ'),
          [
            if (question.figure case final figure?)
              _GedFigure(asset: figure.asset, description: figure.description),
            if (question.stimulus case final stimulus?) GedPassage(stimulus),
          ],
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!practice && reasons[response] != null) ...[
          Text(
            l10n._gedCopy(
              'Why this choice is incorrect',
              'ဒီအဖြေ ဘာကြောင့် မှားသလဲ',
            ),
            style: AppTypeScale.headline(context),
          ),
          const SizedBox(height: AppSpacing.xs),
          GedPassage(reasons[response]!),
          const SizedBox(height: AppSpacing.md),
        ],
        if (sections.isNotEmpty)
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final (i, tile) in sections.indexed) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      indent: AppSpacing.lg,
                      color: palette.border,
                    ),
                  tile,
                ],
              ],
            ),
          ),
      ],
    );
  }
}

// The bundled catalog uses topic labels in place of skill IDs.
GedStrategy? _topicStrategy(String topic) => switch (topic) {
  'Rates and percentages' => (
    method:
        'Identify the base amount and the rate. For a percentage, divide by 100 and multiply by the base. For a rate per unit, match the number of units to the rate before multiplying.',
    tip:
        'Check whether the question asks for the change alone or the total after the change.',
  ),
  'Algebra' => gedStrategies['algebraic-expressions'],
  'Geometry' => gedStrategies['geometry-measurement'],
  'Number operations' => gedStrategies['number-operations'],
  'Probability and counting' => gedStrategies['data-and-probability'],
  'Editing and revision' => gedStrategies['editing-and-revision'],
  'Grammar and usage' => gedStrategies['grammar-and-usage'],
  'Informational reading' ||
  'Literary reading' => gedStrategies['reading-evidence'],
  'Civics and government' => gedStrategies['civic-evidence'],
  'U.S. history' || 'World history' => gedStrategies['historical-arguments'],
  'Experiments and data' => gedStrategies['experimental-design'],
  _ => null,
};

class _ReviewSubject extends StatelessWidget {
  const _ReviewSubject(this.subject);
  final GedSubject subject;

  @override
  Widget build(BuildContext context) {
    final color = _subjectAccent(context, subject);
    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * .43,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_subjectSymbol(subject), color: color, size: 16),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: Text(
              subject.shortTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypeScale.footnote(
                context,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MistakeDetail extends StatelessWidget {
  const _MistakeDetail({required this.question, required this.response});
  final GedQuestion question;
  final String? response;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = AppLocalizations.of(context);
    final solution = question.solution;
    final reason = solution.wrongReasons[response];
    Widget answer(String label, String value, Color color, IconData icon) =>
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.sm,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundColor: color.withValues(alpha: .1),
                  child: Icon(icon, size: 18, color: color),
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: Text(label, style: AppTypeScale.headline(context)),
                ),
              ],
            ),
            Text(
              value,
              style: value.length <= 12
                  ? AppTypeScale.title2(context, color: color)
                  : AppTypeScale.headline(context, color: color),
            ),
          ],
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sectionGap,
      children: [
        Semantics(
          header: true,
          child: Text(question.topic, style: AppTypeScale.pageTitle(context)),
        ),
        Text(question.prompt, style: AppTypeScale.title2(context)),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              answer(
                l10n._gedCopy('Your answer', 'သင့်အဖြေ'),
                response ?? l10n._gedCopy('Unanswered', 'မဖြေရသေးပါ'),
                colors.error,
                CupertinoIcons.xmark,
              ),
              Divider(height: AppSpacing.xxl, color: colors.border),
              answer(
                l10n._gedCopy('Correct answer', 'အဖြေမှန်'),
                solution.answer,
                colors.success,
                CupertinoIcons.check_mark,
              ),
            ],
          ),
        ),
        SurfaceCard(
          featured: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Text(
                l10n._gedCopy('Explanation', 'အဖြေရှင်းလင်းချက်'),
                style: AppTypeScale.headline(context, color: NebulaTheme.mint),
              ),
              if (reason != null && reason != solution.explanation) ...[
                Text(
                  reason,
                  style: reason.length <= 80
                      ? AppTypeScale.largeTitle(
                          context,
                          color: NebulaTheme.onBanner,
                        ).copyWith(fontSize: 28)
                      : AppTypeScale.body(context, color: NebulaTheme.onBanner),
                ),
                Divider(
                  height: 1,
                  color: NebulaTheme.onBanner.withValues(alpha: .25),
                ),
              ],
              Text(
                solution.explanation,
                style: AppTypeScale.body(context, color: NebulaTheme.onBanner),
              ),
            ],
          ),
        ),
        _TeachingNotes(question: question, response: response, review: true),
      ],
    );
  }
}
