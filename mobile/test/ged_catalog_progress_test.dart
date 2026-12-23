import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:jlpt_n5_mobile/features/ged/practice/ged_saved_run.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

Map<String, Object> item(
  int number, {
  bool diagnostic = false,
  List<String> choices = const ['Two', 'Three'],
}) => {
  'id': 'math.$number',
  'number': number,
  'topic': 'Arithmetic',
  'prompt': 'Fixture question $number',
  'choices': choices,
  'diagnostic': diagnostic,
  'solution': {'answer': 'Two', 'explanation': 'Fixture explanation'},
};

class TestSource extends FixtureSource {
  TestSource(this.items);
  final List<Map<String, Object>> items;

  @override
  Future<List<GedSet>> load() async => parseGedSets([
    {'subject': 'math', 'stimuli': <String, Object>{}, 'questions': items},
  ]);
}

Future<void> startApp(
  WidgetTester tester,
  List<Map<String, Object>> questions,
) async {
  tester.view.physicalSize = const Size(620, 1024);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    gedTestApp(pro: false, source: TestSource(questions)),
  );
  await tester.pumpAndSettle();
  if (find.text('Continue').evaluate().isNotEmpty) {
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
  }
  final action = find.textContaining(
    RegExp(r'^(Start diagnostic|Resume test)$'),
  );
  await tester.ensureVisible(action);
  await tester.pumpAndSettle();
  await tester.tap(action);
  await tester.pumpAndSettle();
  expect(find.text('GED diagnostic'), findsOneWidget);
}

Future<void> seedRun() async {
  SharedPreferences.setMockInitialValues({});
  const progress = GedProgress(
    exposed: {'math.1'},
    runs: {
      'diagnostic': GedSavedRun(
        ids: ['math.1', 'math.2'],
        position: 1,
        responses: {'math.1': 'A. Two'},
        timeMicros: {},
        deadline: null,
        review: false,
      ),
    },
  );
  await progress.save('fixture');
}

void main() {
  testWidgets(
    'mistake review reveals strategy and full question independently',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      await const GedProgress(
        responses: {'math.1': 'B. Three'},
        diagnosticCompleted: true,
      ).save('fixture');
      final question = {
        ...item(1, choices: ['Two', 'Three', 'Four']),
        'skill': 'number-operations',
      };
      await tester.pumpWidget(gedTestApp(source: TestSource([question])));
      await tester.pumpAndSettle();
      Future<void> tap(String label) async {
        final target = find.text(label).last;
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      await tap('Review');
      await tap('Mathematical Reasoning');
      await tap('Fixture question 1');
      expect(find.text('B. Three'), findsOneWidget);
      expect(find.text('A. Two'), findsOneWidget);
      expect(find.text('Fixture explanation'), findsOneWidget);
      expect(find.text('Teacher’s tip'), findsNothing);
      expect(find.text('C. Four'), findsNothing);
      await tap('How to solve');
      expect(find.text('Teacher’s tip'), findsOneWidget);
      expect(find.text('C. Four'), findsNothing);
      await tap('Question and answer');
      expect(find.text('C. Four'), findsOneWidget);
      expect(find.text('Teacher’s tip'), findsOneWidget);
      tester.view.physicalSize = const Size(320, 720);
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tap('How to solve');
      expect(find.text('Teacher’s tip'), findsNothing);
      expect(find.text('C. Four'), findsOneWidget);
      await tap('Question and answer');
      expect(find.text('C. Four'), findsNothing);
      await tap('Try again');
      expect(find.text('Fixture question 1'), findsOneWidget);
      expect(find.text('Fixture explanation'), findsNothing);
    },
  );

  testWidgets('tagged catalog additions preserve the unfinished fallback', (
    tester,
  ) async {
    await seedRun();
    await startApp(tester, [item(1), item(2), item(3, diagnostic: true)]);
    final progress = await waitForGedProgress(
      tester,
      (p) => p.exposed.contains('math.2'),
    );
    expect(progress.exposed, contains('math.2'));
    final actual = progress.runs['diagnostic']!;
    expect(actual.ids, ['math.1', 'math.2']);
    expect(actual.position, 1);
    expect(actual.responses, {'math.1': 'A. Two'});
  });

  testWidgets('a catalog choice reorder preserves a selected answer', (
    tester,
  ) async {
    await seedRun();
    await startApp(tester, [
      item(1, diagnostic: true, choices: const ['Three', 'Two']),
      item(2, diagnostic: true),
    ]);
    final progress = await waitForGedProgress(
      tester,
      (p) => p.exposed.contains('math.2'),
    );
    expect(progress.exposed, contains('math.2'));
    final actual = progress.runs['diagnostic']!;
    expect(actual.responses, {'math.1': 'B. Two'});
  });

  testWidgets('completed diagnostic keeps its score after reordering choices', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await startApp(tester, [
      item(1, diagnostic: true),
      item(2, diagnostic: true),
    ]);
    await tester.tap(find.text('A. Two'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Finish diagnostic'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 2 correct'), findsWidgets);
    await waitForGedProgress(tester, (p) => p.diagnosticCompleted);
    await tester.pumpWidget(
      gedTestApp(
        key: UniqueKey(),
        source: TestSource([
          item(1, diagnostic: true, choices: const ['Three', 'Two']),
          item(2, diagnostic: true),
        ]),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Diagnostic Test'), findsNothing);
    await tester.ensureVisible(find.text('Review answers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review answers'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 2 correct'), findsWidgets);
    expect(find.text('0 of 2 correct'), findsNothing);
  });

  testWidgets('a removed item preserves surviving saved timed work', (
    tester,
  ) async {
    final deadline = DateTime.now().add(const Duration(minutes: 2));
    await openTimed(
      tester,
      TimedFixture(),
      deadline,
      questionIds: ['first', 'removed-after-session-start'],
      exposed: {'first'},
      review: true,
    );
    final resumed = (await loadGedProgress('fixture')).runs['timed/science/']!;
    expect(resumed.ids, ['first']);
    expect(resumed.responses['first'], 'A. Alpha');
    expect(resumed.deadline, deadline.toUtc());
    expect(resumed.timeMicros, {'first': 1500000});
    expect(resumed.review, isTrue);
  });

  testWidgets('timed result includes unanswered scorable questions in total', (
    tester,
  ) async {
    await openTimed(
      tester,
      TimedFixture(),
      DateTime.now().add(const Duration(minutes: 2)),
    );
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();
    expect(find.text('Timed practice results'), findsOneWidget);
    final saved = await loadGedProgress('fixture');
    final report = saved.history.single;
    expect(report.scorePercent, 50);
    expect(find.text('50% correct'), findsOneWidget);
    expect(find.text('1 of 2 correct'), findsOneWidget);
  });

  testWidgets(
    'Finish freezes answers and time before a slow connection check',
    (tester) async {
      final fixture = TimedFixture();
      final deadline = DateTime.now().add(const Duration(seconds: 3));
      await openTimed(tester, fixture, deadline);
      fixture.connectionCheck = Completer<bool>();
      await tester.tap(find.text('Finish'));
      await tester.pump();
      expect(DateTime.now().isBefore(deadline), isTrue);
      await tester.tap(find.text('B. Beta'));
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(
          deadline.difference(DateTime.now()) +
              const Duration(milliseconds: 100),
        ),
      );
      fixture.connectionCheck!.complete(true);
      await tester.pumpAndSettle();
      final report = (await loadGedProgress('fixture')).history.single;
      expect(report.completedAt.isBefore(deadline), isTrue);
      expect(report.timeExpired, isFalse);
      expect(report.answers.first.response, 'A. Alpha');
    },
  );

  test('only timed scorable omissions count toward the denominator', () {
    GedSessionResult result(GedSessionKind kind) => GedSessionResult(
      kind: kind,
      subject: GedSubject.math,
      topic: null,
      completedAt: DateTime.utc(2026),
      timeExpired: false,
      answers: [
        for (final scored in [true, false, null])
          GedSessionAnswer(
            questionId: 'q-$scored',
            response: null,
            outcome: GedAnswerOutcome.unanswered,
            time: null,
            isScored: scored,
          ),
      ],
    );
    expect(result(GedSessionKind.timedPractice).scoredTotal, 1);
    expect(result(GedSessionKind.timedPractice).scorePercent, 0);
    expect(result(GedSessionKind.practice).scoredTotal, 0);
  });
}

class TimedFixture extends FixtureSource {
  Completer<bool>? connectionCheck;

  @override
  Future<bool> available() => connectionCheck?.future ?? Future.value(true);

  @override
  Future<List<GedSet>> load() async => [
    const GedSet(
      subject: GedSubject.science,
      questions: [
        GedChoiceQuestion(
          id: 'first',
          topic: 'Living systems',
          number: 1,
          prompt: 'First question',
          stimulus: null,
          choices: ['Alpha', 'Beta'],
          solution: GedSolution(
            answer: 'A. Alpha',
            explanation: 'First explanation',
            acceptedAnswers: {'a. alpha'},
          ),
        ),
        GedChoiceQuestion(
          id: 'second',
          topic: 'Living systems',
          number: 2,
          prompt: 'Second question',
          stimulus: null,
          choices: ['Alpha', 'Beta'],
          solution: GedSolution(
            answer: 'A. Alpha',
            explanation: 'Second explanation',
            acceptedAnswers: {'a. alpha'},
          ),
        ),
      ],
    ),
  ];
}

Future<void> openTimed(
  WidgetTester tester,
  TimedFixture fixture,
  DateTime deadline, {
  List<String> questionIds = const ['first', 'second'],
  Set<String> exposed = const {},
  bool review = false,
}) async {
  SharedPreferences.setMockInitialValues({});
  await GedProgress(
    exposed: exposed,
    runs: {
      'timed/science/': GedSavedRun(
        ids: questionIds,
        position: 0,
        responses: {'first': 'A. Alpha'},
        timeMicros: {'first': 1500000},
        deadline: deadline,
        review: review,
      ),
    },
  ).save('fixture');
  await tester.pumpWidget(gedTestApp(source: fixture));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Full Test'));
  await tester.pumpAndSettle();
  await tester.tap(
    find.descendant(
      of: find.byType(SimpleDialog),
      matching: find.text('Science'),
    ),
  );
  await tester.pumpAndSettle();
  expect(
    find.text(review ? 'Science review test' : 'Science practice test'),
    findsOneWidget,
  );
}
