import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/entitlements/entitlement_repository.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_source.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:jlpt_n5_mobile/features/ged/practice/ged_saved_run.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_catalog_progress_test.dart'
    show item, TestSource, TimedFixture, openTimed, startApp;
import 'ged_test_helpers.dart';

class _ControlledProgress extends GedProgress {
  _ControlledProgress(this.write) : super(goalScore: 630);
  final Future<void> Function() write;
  @override
  Future<void> save(String accountId) => write();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  test(
    'switching accounts cannot let delayed saves replace newer work',
    () async {
      final scope = ProviderContainer();
      addTearDown(scope.dispose);
      final store = scope.read(gedProgressStoreProvider('a'));
      final gate = Completer<void>();
      final delayed = store.save(
        _ControlledProgress(() async {
          await gate.future;
          await const GedProgress(goalScore: 630).save('a');
        }),
      );
      await Future<void>.delayed(Duration.zero);
      final queued = store.save(const GedProgress(goalScore: 660));
      final other = scope.read(gedProgressStoreProvider('b'));
      expect((await other.load()).goalScore, isNull);
      await other.save(const GedProgress(goalScore: 640));
      final returned = scope.read(gedProgressStoreProvider('a'));
      expect((await returned.load()).goalScore, 660);
      final latest = returned.save(
        const GedProgress(
          goalScore: 700,
          diagnosticCompleted: true,
          responses: {'first': 'A. Two'},
        ),
      );
      gate.complete();
      await Future.wait([delayed, queued, latest]);
      final saved = await loadGedProgress('a');
      expect(saved.goalScore, 700);
      expect(saved.diagnosticCompleted, isTrue);
      expect(saved.responses, {'first': 'A. Two'});
      expect((await other.load()).goalScore, 640);
    },
  );

  testWidgets('failed writes remain retryable on return to an account', (
    tester,
  ) async {
    final scope = ProviderContainer(
      overrides: [
        entitlementProvider.overrideWith(FixturePro.new),
        gedSourceProvider.overrideWithValue(TimedFixture()),
      ],
    );
    addTearDown(scope.dispose);
    Future<void> switchTo(String id) async {
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: scope,
          child: GedPrepApp(
            key: ValueKey(id),
            home: GedHomePage(accountId: id),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await switchTo('a');
    final store = scope.read(gedProgressStoreProvider('a'));
    await store.save(
      _ControlledProgress(() async => throw StateError('disk full')),
    );
    final retry = find.text('Retry saving progress');
    await tester.pumpAndSettle();
    expect(retry, findsOneWidget);
    await switchTo('b');
    expect(retry, findsNothing);
    await switchTo('a');
    await tester.ensureVisible(retry);
    await tester.pumpAndSettle();
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(retry, findsNothing);
    expect((await loadGedProgress('a')).goalScore, 630);
    expect((await loadGedProgress('b')).goalScore, isNull);
  });

  testWidgets('leaving a diagnostic keeps drafts out of Review', (
    tester,
  ) async {
    await startApp(tester, [item(1, diagnostic: true)]);
    await tester.tap(find.text('B. Three'));
    await tester.pageBack();
    await tester.pumpAndSettle();
    final progress = await loadGedProgress('fixture');
    expect(progress.runs['diagnostic']!.responses, {'math.1': 'B. Three'});
    expect(progress.responses, isEmpty);
    expect(progress.answered, isEmpty);
  });

  testWidgets('leaving a Full Test keeps drafts out of Review', (tester) async {
    await openTimed(
      tester,
      TimedFixture(),
      DateTime.now().add(const Duration(minutes: 5)),
    );
    await tester.tap(find.text('B. Beta'));
    await tester.pageBack();
    await tester.pumpAndSettle();
    final progress = await loadGedProgress('fixture');
    expect(progress.runs.values.single.responses, {'first': 'B. Beta'});
    expect(progress.responses, isEmpty);
    expect(progress.answered, isEmpty);
  });

  testWidgets('a smaller timed set shows the original time remaining', (
    tester,
  ) async {
    final deadline = DateTime.now().add(const Duration(seconds: 225));
    await openTimed(
      tester,
      TimedFixture(),
      deadline,
      questionIds: ['first', 'removed'],
    );
    expect(find.textContaining(RegExp(r'^3:4[0-5]$')), findsOneWidget);
  });

  testWidgets('legacy results keep the saved total when the key changes', (
    tester,
  ) async {
    await const GedProgress(
      diagnosticCompleted: true,
      diagnosticCorrect: 1,
      diagnosticTotal: 1,
      diagnosticResult: GedSavedRun(
        ids: ['math.1'],
        position: 0,
        responses: {'math.1': 'B. Three'},
        timeMicros: {},
        deadline: null,
        review: false,
      ),
    ).save('fixture');
    await tester.pumpWidget(
      gedTestApp(source: TestSource([item(1, diagnostic: true)])),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Review answers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review answers'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 1 correct'), findsOneWidget);
    expect(find.text('0 of 1 correct'), findsNothing);
    expect(find.text('Review mistakes'), findsNothing);
    expect(find.textContaining('The answer key changed'), findsOneWidget);
  });

  testWidgets('a changed answer key preserves diagnostic grades', (
    tester,
  ) async {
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
    final saved = await waitForGedProgress(
      tester,
      (p) => p.diagnosticCompleted,
    );
    expect(saved.diagnosticResult!.correctIds, {'math.1'});
    await tester.pumpWidget(
      gedTestApp(
        key: UniqueKey(),
        source: TestSource([
          {
            ...item(1, diagnostic: true),
            'solution': {'answer': 'Three', 'explanation': 'New key'},
          },
          item(2, diagnostic: true),
        ]),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Review answers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review answers'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 2 correct'), findsWidgets);
    expect(find.text('Review mistakes'), findsNothing);
  });

  testWidgets(
    'practice keeps repeated turns and checked state after catalog removal',
    (tester) async {
      const key = 'practice/science/';
      await const GedProgress(
        runs: {
          key: GedSavedRun(
            ids: ['first', 'gone', 'first'],
            position: 2,
            responses: {'0': 'A. Alpha', '2': 'B. Beta'},
            timeMicros: {'0': 123, '1': 456, '2': 789},
            deadline: null,
            review: false,
            indexed: true,
            checked: true,
          ),
        },
      ).save('fixture');
      await tester.pumpWidget(gedTestApp(source: TimedFixture()));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Resume mixed practice'));
      await tester.pumpAndSettle();
      expect(find.text('Next'), findsOneWidget);
      final run = (await loadGedProgress('fixture')).runs[key]!;
      expect(run.position, 1);
      expect(run.responses, {'0': 'A. Alpha', '1': 'B. Beta'});
      expect(run.timeMicros, {'0': 123, '1': 789});
      expect(run.checked, isTrue);
    },
  );

  Future<void> plan(WidgetTester tester, GedProgress progress) async {
    await progress.save('fixture');
    await tester.pumpWidget(gedTestApp(source: TestSource([item(1)])));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Study'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Study plan'));
    await tester.pumpAndSettle();
  }

  testWidgets('confirming today leaves the exam date alone', (tester) async {
    final today = DateUtils.dateOnly(DateTime.now());
    await plan(tester, GedProgress(examDate: today));
    await tester.tap(find.text('0 days left').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('0 days left'), findsWidgets);
    expect((await loadGedProgress('fixture')).examDate, today);
  });

  testWidgets('Study plan refreshes after a successful retry', (tester) async {
    await plan(
      tester,
      const GedProgress(
        exposed: {'math.1'},
        answered: {'math.1'},
        responses: {'math.1': 'B. Three'},
      ),
    );
    final reason = find.textContaining('You missed one question');
    await tester.ensureVisible(reason);
    await tester.pumpAndSettle();
    await tester.tap(reason);
    await tester.pumpAndSettle();
    await tester.tap(find.text('A. Two'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect((await loadGedProgress('fixture')).responses['math.1'], 'A. Two');
    expect(find.text('Study plan'), findsWidgets);
    expect(reason, findsNothing);
  });

  Future<void> practice(
    WidgetTester tester,
    Map<String, Object> question,
  ) async {
    await tester.pumpWidget(
      gedTestApp(key: UniqueKey(), source: TestSource([question])),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Math'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start practice'));
    await tester.pumpAndSettle();
  }

  testWidgets('drill choices wrap and retain their position on selection', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({'app_theme_mode': 'dark'});
    const longChoice = 'Three more than the sum of the other two values';
    await practice(tester, item(1, choices: ['Two', longChoice]));
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();
    final first = find.widgetWithText(RadioListTile<int>, 'Two');
    final second = find.widgetWithText(RadioListTile<int>, longChoice);
    await tester.scrollUntilVisible(
      first,
      140,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    final height = tester.getSize(first).height;
    await tester.tap(first);
    await tester.pumpAndSettle();
    expect(tester.getSize(first).height, height);
    await tester.scrollUntilVisible(
      second,
      140,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(second);
    await tester.pumpAndSettle();
    expect(tester.widget<RadioListTile<int>>(second).selected, isTrue);
    expect(tester.widget<RadioListTile<int>>(first).selected, isFalse);
    expect(find.text('Fixture explanation'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('written drafts retain paragraph spacing across restarts', (
    tester,
  ) async {
    final question = item(1)..remove('choices');
    await practice(tester, question);
    const draft = '  First paragraph.\n\nSecond.\n\n';
    await tester.enterText(find.byType(TextFormField), draft);
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      gedTestApp(key: UniqueKey(), source: TestSource([question])),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Resume mixed practice'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      draft,
    );
  });

  testWidgets('practice timing resumes beneath an open dropdown', (
    tester,
  ) async {
    await tester.pumpWidget(
      gedTestApp(
        source: TestSource([
          {...item(1), 'format': 'dropdown'},
          {...item(2), 'format': 'dropdown', 'topic': 'Algebra'},
        ]),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Math'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Practice across topics'));
    await tester.pumpAndSettle();
    expect(find.textContaining(RegExp(r'^0:\d\d$')), findsOneWidget);
    await tester.tap(find.byType(DropdownButtonFormField<int>));
    await tester.pumpAndSettle();
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
      await tester.pump();
    }
    final before =
        (await loadGedProgress('fixture')).runs.values.single.timeMicros['0'] ??
        0;
    await tester.tap(find.text('Two').last);
    await tester.pumpAndSettle();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    await tester.tap(find.text('Enter'));
    await tester.pumpAndSettle();
    final after =
        (await loadGedProgress('fixture')).runs.values.single.timeMicros['0'] ??
        0;
    expect(after, greaterThan(before));
  });
}
