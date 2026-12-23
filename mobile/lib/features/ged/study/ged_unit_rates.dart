part of '../ged_app.dart';

typedef _StartSkillCheck = Future<void> Function(BuildContext);
const _unitRateRunKey = 'lesson/math/unit-rates';

String _unitRatesTitle(AppLocalizations l10n) =>
    l10n._gedCopy('Unit rates', 'တစ်ယူနစ်နှုန်း');

void _openUnitRates(BuildContext context, _StartSkillCheck onSkillCheck) {
  Navigator.of(context).push<void>(
    MaterialPageRoute(
      builder: (_) => _UnitRateLesson(onSkillCheck: onSkillCheck),
    ),
  );
}

bool _hasUnitRateMistake(List<_ReviewEntry> mistakes) =>
    mistakes.any((entry) => entry.question?.skill == 'unit-rates');

class _UnitRateFollowUp extends StatelessWidget {
  const _UnitRateFollowUp({required this.mistakes, required this.onSkillCheck});

  final _StartSkillCheck onSkillCheck;

  final List<_ReviewEntry> mistakes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IosGroupedSection(
      children: [
        IosGroupedRow(
          title: Text(
            l10n._gedCopy('Study unit rates', 'တစ်ယူနစ်နှုန်း လေ့လာရန်'),
          ),
          subtitle: Text(
            mistakes
                .where((entry) => entry.question?.skill == 'unit-rates')
                .map((entry) => entry.label)
                .join(' · '),
          ),
          onTap: () => _openUnitRates(context, onSkillCheck),
        ),
      ],
    );
  }
}

class _UnitRateExercise {
  const _UnitRateExercise({
    required this.prompt,
    required this.options,
    required this.correct,
  });

  final String prompt;
  final List<({String label, String feedback})> options;
  final int correct;
}

const _unitRateGuided = _UnitRateExercise(
  prompt: r'A pass covers 8 bus rides for $12. What is the cost per ride?',
  correct: 1,
  options: [
    (
      label: r'$0.67',
      feedback:
          r'8 ÷ 12 gives rides per dollar. To get dollars per ride, divide $12 by 8 to get $1.50.',
    ),
    (
      label: r'$1.50',
      feedback: r'Divide dollars by rides. $12 ÷ 8 = $1.50 per ride.',
    ),
    (
      label: r'$4.00',
      feedback:
          r'Share the $12 across 8 rides by dividing $12 by 8. That gives $1.50 per ride.',
    ),
  ],
);

const _unitRateChecks = [
  _UnitRateExercise(
    prompt: 'What was the average speed for the whole trip?',
    correct: 0,
    options: [
      (
        label: '6 km/h',
        feedback:
            'Add both distances and both times, then divide. 36 km ÷ 6 h = 6 km/h.',
      ),
      (
        label: '7.5 km/h',
        feedback:
            'Averaging 12 and 3 gives both legs equal weight, but the second leg took longer. Use 36 km ÷ 6 h = 6 km/h.',
      ),
      (
        label: '12 km/h',
        feedback:
            '12 km/h is the speed on the first leg. Divide the distance for both legs by the full travel time. 36 km ÷ 6 h = 6 km/h.',
      ),
    ],
  ),
  _UnitRateExercise(
    prompt:
        r'Eight notebooks cost $14. At the same rate, what do six notebooks cost?',
    correct: 2,
    options: [
      (
        label: r'$1.75',
        feedback:
            r'$1.75 is the price of one notebook. Multiply by six to get $10.50.',
      ),
      (
        label: r'$12.00',
        feedback:
            r'Buying two fewer notebooks saves two times the price of one notebook. $14 ÷ 8 = $1.75 per notebook, so six cost $10.50.',
      ),
      (
        label: r'$10.50',
        feedback:
            r'Divide $14 by 8 to get $1.75 per notebook. Multiply by six to get $10.50.',
      ),
    ],
  ),
];

enum _UnitRateStage { example, guided, check, results }

class _UnitRateLesson extends StatefulWidget {
  const _UnitRateLesson({required this.onSkillCheck});

  final _StartSkillCheck onSkillCheck;

  @override
  State<_UnitRateLesson> createState() => _UnitRateLessonState();
}

class _UnitRateLessonState extends State<_UnitRateLesson> {
  _UnitRateStage _stage = _UnitRateStage.example;
  int? _guidedChoice;
  bool _guidedChecked = false;
  int _checkIndex = 0;
  final _checkChoices = List<int?>.filled(_unitRateChecks.length, null);

  Widget _tripTable(BuildContext context) => Table(
    border: TableBorder(
      horizontalInside: BorderSide(color: AppColors.of(context).border),
    ),
    children: [
      for (final row in const [
        ['Leg', 'Distance', 'Time'],
        ['First', '24 km', '2 h'],
        ['Second', '12 km', '4 h'],
      ])
        TableRow(
          children: [
            for (final cell in row)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(cell),
              ),
          ],
        ),
    ],
  );

  Widget _answerChoices(
    _UnitRateExercise exercise,
    int? selected,
    ValueChanged<int?>? onChanged,
  ) => RadioGroup<int>(
    groupValue: selected,
    onChanged: onChanged ?? (_) {},
    child: IosGroupedSection(
      children: [
        for (final (index, choice) in exercise.options.indexed)
          Material(
            type: MaterialType.transparency,
            child: RadioListTile<int>(
              value: index,
              enabled: onChanged != null,
              title: Text(choice.label),
            ),
          ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final exercise = _unitRateChecks[_checkIndex];
    final guidedChoice = _guidedChoice;
    final children = switch (_stage) {
      _UnitRateStage.example => <Widget>[
        Text(
          'Find the amount for one unit',
          style: AppTypeScale.title2(context),
        ),
        const Text(
          'Read the word “per” to decide what goes on the bottom. '
          'For dollars per ride, divide dollars by rides.',
        ),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sm,
            children: [
              Text('Worked example', style: AppTypeScale.headline(context)),
              const Text(
                'A bus goes 36 miles in 1 hour and 24 more miles in 2 hours. '
                'What was its average speed over the whole trip?',
              ),
              const Text('Total distance = 36 + 24 = 60 miles'),
              const Text('Total time = 1 + 2 = 3 hours'),
              const Text('Average speed = 60 ÷ 3 = 20 miles per hour'),
              const Text(
                'Use the whole trip’s distance and time. The two legs took different amounts of time.',
              ),
            ],
          ),
        ),
        FilledButton(
          onPressed: () => setState(() => _stage = _UnitRateStage.guided),
          child: Text(l10n._gedCopy('Try with help', 'အကူအညီဖြင့် စမ်းဖြေမည်')),
        ),
      ],
      _UnitRateStage.guided => <Widget>[
        Text('Find the price of one ride', style: AppTypeScale.title2(context)),
        Text(_unitRateGuided.prompt),
        const Text(
          'Divide the total price by the number of rides to get dollars per ride.',
        ),
        _answerChoices(
          _unitRateGuided,
          guidedChoice,
          _guidedChecked
              ? null
              : (value) => setState(() => _guidedChoice = value),
        ),
        if (_guidedChecked && guidedChoice != null)
          Semantics(
            liveRegion: true,
            child: Text(_unitRateGuided.options[guidedChoice].feedback),
          ),
        FilledButton(
          onPressed: guidedChoice == null
              ? null
              : () => setState(() {
                  if (_guidedChecked) {
                    _stage = _UnitRateStage.check;
                  } else {
                    _guidedChecked = true;
                  }
                }),
          child: Text(
            _guidedChecked
                ? l10n._gedCopy('Try on your own', 'ကိုယ်တိုင် စမ်းဖြေမည်')
                : l10n.checkAnswer,
          ),
        ),
      ],
      _UnitRateStage.check => <Widget>[
        Text('Apply the skill', style: AppTypeScale.title2(context)),
        if (_checkIndex == 0) _tripTable(context),
        Text(exercise.prompt),
        _answerChoices(
          exercise,
          _checkChoices[_checkIndex],
          (value) => setState(() => _checkChoices[_checkIndex] = value),
        ),
        FilledButton(
          onPressed: _checkChoices[_checkIndex] == null
              ? null
              : () => setState(() {
                  if (_checkIndex + 1 < _unitRateChecks.length) {
                    _checkIndex++;
                  } else {
                    _stage = _UnitRateStage.results;
                  }
                }),
          child: Text(
            _checkIndex + 1 < _unitRateChecks.length
                ? l10n._gedCopy('Next', 'ဆက်မည်')
                : l10n._gedCopy('See feedback', 'သုံးသပ်ချက် ကြည့်မည်'),
          ),
        ),
      ],
      _UnitRateStage.results => _results(context, l10n),
    };

    return Scaffold(
      appBar: AppBar(title: Text(_unitRatesTitle(l10n))),
      body: SafeArea(
        top: false,
        child: _PageWidth(
          child: ListView(
            key: ValueKey((_stage, _checkIndex)),
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            children: [
              for (final (index, child) in children.indexed) ...[
                if (index > 0) const SizedBox(height: AppSpacing.md),
                child,
              ],
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _results(BuildContext context, AppLocalizations l10n) {
    final correct = _unitRateChecks.indexed
        .where((entry) => _checkChoices[entry.$1] == entry.$2.correct)
        .length;
    return [
      Text(
        '$correct of ${_unitRateChecks.length} correct',
        style: AppTypeScale.title2(context),
      ),
      for (final (index, exercise) in _unitRateChecks.indexed)
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(
                index == 0 ? 'Average speed' : 'Cost per notebook',
                style: AppTypeScale.headline(context),
              ),
              if (_checkChoices[index] case final int selected) ...[
                Text(
                  '${l10n.yourAnswerLabel} · ${exercise.options[selected].label}',
                ),
                Text(exercise.options[selected].feedback),
              ],
            ],
          ),
        ),
      FilledButton(
        onPressed: () => widget.onSkillCheck(context),
        child: Text(
          l10n._gedCopy(
            'Try fresh unit-rate questions',
            'တစ်ယူနစ်နှုန်း မေးခွန်းအသစ်များ ဖြေမည်',
          ),
        ),
      ),
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(l10n._gedCopy('Done', 'ပြီးပါပြီ')),
      ),
    ];
  }
}
