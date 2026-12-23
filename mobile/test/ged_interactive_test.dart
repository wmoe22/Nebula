import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jlpt_n5_mobile/features/entitlements/entitlement_repository.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_source.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:jlpt_n5_mobile/features/ged/practice/ged_saved_run.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress.dart';
import 'package:jlpt_n5_mobile/features/profile/settings_screen.dart';
import 'package:jlpt_n5_mobile/features/profile/subscription_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

class _CatalogBundle extends CachingAssetBundle {
  _CatalogBundle({this.mixed = false});
  final bool mixed;

  @override
  Future<ByteData> load(String key) async {
    switch (key) {
      case 'assets/ged/practice_sets.json':
        return ByteData.sublistView(
          Uint8List.fromList(utf8.encode(_catalog(mixed))),
        );
      case 'assets/ged/media/fixture.png':
        return ByteData.sublistView(
          base64Decode(
            'iVBORw0KGgoAAAANSUhEUgAAAAgAAAACCAIAAADq9gq6AAAAEUlEQVR4nGNgQAL/kQADLgkAxnkX6bbDqMMAAAAASUVORK5CYII=',
          ),
        );
      default:
        return rootBundle.load(key);
    }
  }
}

String _catalog(bool mixed) => jsonEncode([
  for (final subject in ['math', 'languageArts', 'science', 'socialStudies'])
    {
      'subject': subject,
      'stimuli': <String, String>{},
      'questions': [
        {
          'id': '$subject.fixture-1',
          'number': 1,
          'topic': 'Fixture',
          'prompt': 'Fixture dropdown',
          'format': 'dropdown',
          'choices': ['Alpha', 'Beta'],
          'passageGroup': 'group-fixture',
          'skill': 'interpret-data',
          'solution': {
            'answer': 'Beta',
            'explanation': 'Fixture key',
            'wrongReasons': {
              'Alpha': 'Check the units.',
              'Beta': 'Stale reason.',
            },
          },
        },
        if (subject == 'science' && mixed)
          {
            'id': 'science.fixture-2',
            'number': 2,
            'topic': 'Space',
            'prompt': 'Second dropdown',
            'format': 'dropdown',
            'choices': ['Alpha', 'Beta'],
            'skill': 'interpret-data',
            'solution': {
              'answer': 'Beta',
              'explanation': 'Fixture key',
              'wrongReasons': {
                'Alpha': 'Check the units.',
                'Beta': 'Stale reason.',
              },
            },
          },
        if (subject == 'math') ...[
          {
            'id': 'math.fixture-2',
            'number': 2,
            'topic': 'Fixture',
            'prompt': 'Fixture ordering',
            'format': 'drag-drop',
            'orderOptions': ['First', 'Second'],
            'passageGroup': 'group-fixture',
            'solution': {
              'answer': 'Second → First',
              'accepted': ['Second → First'],
              'explanation': 'Fixture key',
            },
          },
          {
            'id': 'math.fixture-3',
            'number': 3,
            'topic': 'Fixture',
            'prompt': 'Fixture area',
            'format': 'select-area',
            'choices': ['Left region', 'Right region'],
            'passageGroup': 'group-fixture',
            'regions': [
              [0, 0, .5, 1],
              [.5, 0, .5, 1],
            ],
            'figure': {
              'asset': 'assets/ged/media/fixture.png',
              'description': 'Fixture figure description',
            },
            'solution': {
              'answer': 'Right region',
              'explanation': 'Fixture key',
            },
          },
          {
            'id': 'math.fixture-4',
            'number': 4,
            'topic': 'Fixture',
            'prompt': 'Fixture illustrated choice',
            'choices': ['Increase', 'Decrease'],
            'passageGroup': 'group-illustrated-choice',
            'figure': {
              'asset': 'assets/ged/media/fixture.png',
              'description': 'Fixture illustrated choice description',
            },
            'solution': {'answer': 'Increase', 'explanation': 'Fixture key'},
          },
        ],
      ],
    },
]);

class _Access extends FixturePro {
  void expireAt(DateTime expiry) => state = state.copyWith(
    isPro: true,
    diagnosticCompleted: true,
    expiresAt: expiry,
  );

  void startFree() => state = const EntitlementState();

  void downgrade() => state = const EntitlementState(diagnosticCompleted: true);
}

class _PendingConnection extends FixtureSource {
  _PendingConnection() : super(_CatalogBundle());
  final check = Completer<bool>();
  bool started = false;
  @override
  Future<bool> available() {
    started = true;
    return check.future;
  }
}

Future<_Access> _bootPro(WidgetTester tester, FixtureSource source) async {
  final access = _Access();
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        entitlementProvider.overrideWith(() => access),
        gedSourceProvider.overrideWithValue(source),
      ],
      child: const GedPrepApp(home: GedHomePage(accountId: 'fixture')),
    ),
  );
  await tester.pumpAndSettle();
  return access;
}

void main() {
  for (final billing in [false, true]) {
    testWidgets(
      'downgrade keeps account management open (billing = $billing)',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(800, 1200);
        addTearDown(tester.view.reset);
        SharedPreferences.setMockInitialValues({});
        final access = await _bootPro(tester, FixtureSource(_CatalogBundle()));
        for (final title in [
          'Profile',
          'Settings',
          if (billing) 'Manage subscription',
        ]) {
          await tester.ensureVisible(find.text(title));
          await tester.pumpAndSettle();
          await tester.tap(find.text(title));
          await tester.pumpAndSettle();
        }
        final screen = find.byType(
          billing ? SubscriptionScreen : SettingsScreen,
        );
        expect(screen, findsOneWidget);
        expect(find.text(billing ? 'Nebula Pro' : 'Pro'), findsOneWidget);
        access.downgrade();
        await tester.pumpAndSettle();
        expect(screen, findsOneWidget);
        expect(find.text('Free'), findsOneWidget);
        if (billing) {
          await tester.pageBack();
          await tester.pumpAndSettle();
          expect(find.byType(SettingsScreen), findsOneWidget);
        }
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.text('Diagnostic results'), findsOneWidget);
      },
    );
  }

  testWidgets(
    'expiry updates the home gate, Settings and subscription together',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(800, 1200);
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({});
      final access = await _bootPro(tester, FixtureSource(_CatalogBundle()));
      access.expireAt(DateTime.now().add(const Duration(milliseconds: 500)));
      await tester.pump();
      expect(find.text('Profile'), findsOneWidget);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 600)),
      );
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
      expect(find.text('Diagnostic results'), findsOneWidget);
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Free'), findsOneWidget);
      await tester.tap(find.text('Manage subscription'));
      await tester.pumpAndSettle();
      expect(find.text('Free'), findsOneWidget);
      expect(find.textContaining('Access until'), findsNothing);
    },
  );

  testWidgets('downgrade closes the study plan', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final access = await _bootPro(tester, FixtureSource(_CatalogBundle()));
    await tester.tap(find.text('Study'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Study plan'));
    await tester.pumpAndSettle();
    expect(find.text('Set goal'), findsOneWidget);
    access.downgrade();
    await tester.pumpAndSettle();
    expect(find.text('Set goal'), findsNothing);
    expect(find.text('Pro'), findsOneWidget);
  });

  testWidgets('upgrade during connection check prevents diagnostic', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final source = _PendingConnection();
    final access = await _bootPro(tester, source);
    access.startFree();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Start diagnostic'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start diagnostic'));
    await tester.pumpAndSettle();
    expect(source.started, isTrue);
    access.expireAt(DateTime.now().add(const Duration(days: 1)));
    source.check.complete(true);
    await tester.pumpAndSettle();
    expect(find.text('GED diagnostic'), findsNothing);
    expect(find.text('Full Test'), findsOneWidget);
    expect((await loadGedProgress('fixture')).runs, isEmpty);
  });

  testWidgets('downgrade during connection check prevents full test', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final source = _PendingConnection();
    final access = await _bootPro(tester, source);
    await tester.tap(find.text('Full Test'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(SimpleDialog),
        matching: find.text('Science'),
      ),
    );
    await tester.pumpAndSettle();
    expect(source.started, isTrue);
    access.downgrade();
    source.check.complete(true);
    await tester.pumpAndSettle();
    expect(find.text('Science practice test'), findsNothing);
    expect(find.text('Pro'), findsOneWidget);
    expect((await loadGedProgress('fixture')).runs, isEmpty);
  });

  for (final tagged in [false, true]) {
    testWidgets(
      'resume surviving question after catalog shrinks (tagged = $tagged)',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final id = tagged ? 'math.1' : 'math.fixture-4';
        await GedProgress(
          runs: {
            'diagnostic': GedSavedRun(
              ids: ['removed-1', 'removed-2', id],
              position: 2,
              responses: {if (!tagged) id: 'B. Decrease'},
              timeMicros: {id: 42},
              deadline: null,
              review: false,
            ),
          },
        ).save('fixture');
        await tester.pumpWidget(
          gedTestApp(pro: false, bundle: tagged ? null : _CatalogBundle()),
        );
        await tester.pumpAndSettle();
        expect(find.text('Question 1 of 1'), findsOneWidget);
        await tester.tap(find.text('Resume test'));
        await tester.pumpAndSettle();
        expect(find.text('Finish diagnostic'), findsOneWidget);
        final progress = await waitForGedProgress(
          tester,
          (p) => p.runs['diagnostic']?.ids.length == 1,
        );
        final run = progress.runs['diagnostic']!;
        expect(run.ids, [id]);
        expect(run.position, 0);
        expect(run.timeMicros[id], 42);
        if (!tagged) expect(run.responses[id], 'B. Decrease');
      },
    );
  }

  void expectDiagnosticOnly() {
    expect(find.textContaining('Pro'), findsNothing);
    expect(find.byIcon(CupertinoIcons.gear), findsNothing);
    expect(find.text('Check subscription again'), findsNothing);
  }

  for (final language in ['en', 'my']) {
    testWidgets('Free welcome requires the diagnostic at 200% in $language', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 568);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      SharedPreferences.setMockInitialValues({
        'app_locale': language,
        'app_theme_mode': 'dark',
      });
      await tester.pumpWidget(gedTestApp(pro: false, bundle: _CatalogBundle()));
      await tester.pumpAndSettle();
      expectDiagnosticOnly();
      final next = find.text(language == 'en' ? 'Continue' : 'ဆက်မည်');
      await tester.scrollUntilVisible(next, 200);
      await tester.pumpAndSettle();
      await tester.tap(next);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Social Studies'), 200);
      expect(find.text('Social Studies'), findsOneWidget);
    });
  }

  testWidgets(
    'free diagnostic opens Pro over results and stays locked on restart',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);
      Future<void> boot() async {
        await tester.pumpWidget(
          gedTestApp(key: UniqueKey(), pro: false, bundle: _CatalogBundle()),
        );
        await tester.pumpAndSettle();
      }

      await boot();
      expect(find.text('Full Test'), findsNothing);
      expect(find.text('Study'), findsNothing);
      expect(find.text('Welcome'), findsOneWidget);
      expectDiagnosticOnly();
      expect(find.text('Start diagnostic'), findsNothing);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expectDiagnosticOnly();
      expect(find.text('4 questions · Untimed'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Welcome'), findsOneWidget);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Start diagnostic'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start diagnostic'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expectDiagnosticOnly();
      await boot();
      expectDiagnosticOnly();
      await tester.tap(find.text('Resume test'));
      await tester.pumpAndSettle();
      final wrong = find.widgetWithText(RadioListTile<int>, 'B. Decrease');
      await tester.ensureVisible(wrong);
      await tester.tap(wrong);
      await tester.pumpAndSettle();
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text('Finish diagnostic'));
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
      expect(find.text('100 / 200'), findsNothing);
      expect(find.text('Unlock your score with Nebula Pro'), findsWidgets);
      expect(find.text('Restore purchases'), findsNothing);
      expect(
        find.descendant(
          of: find.byType(BottomSheet),
          matching: find.text('Nebula Pro'),
        ),
        findsOneWidget,
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Diagnostic results'), findsOneWidget);
      expect(find.text('Review mistakes'), findsNothing);
      expect(find.textContaining('Fixture key'), findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await boot();
      expect(find.text('Start diagnostic'), findsNothing);
      expect(find.text('Full Test'), findsNothing);
      expect(find.byTooltip('Settings'), findsOneWidget);
      expect(find.text('Pro'), findsOneWidget);
      expect(find.text('Review answers'), findsNothing);
      expect(find.text('Review mistakes'), findsNothing);
      expect(find.textContaining('Fixture key'), findsNothing);
      expect(find.text('0 of 4 correct'), findsOneWidget);
      expect(find.text('100 / 200'), findsNothing);
      final access = await _bootPro(tester, FixtureSource(_CatalogBundle()));
      expect(find.text('100 / 200'), findsOneWidget);
      for (final label in [
        'Review answers',
        'Review mistakes',
        'Question 1 · Math',
      ]) {
        await tester.ensureVisible(find.text(label));
        await tester.pumpAndSettle();
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }
      expect(find.textContaining('Fixture key'), findsWidgets);
      access.downgrade();
      await tester.pumpAndSettle();
      expect(find.textContaining('Fixture key'), findsNothing);
      expect(find.text('Pro'), findsOneWidget);
    },
  );

  testWidgets('a catalog without diagnostic tags still offers a scored check', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(gedTestApp(pro: false, bundle: _CatalogBundle()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Start diagnostic'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start diagnostic'));
    await tester.pumpAndSettle();
    expect(find.text('GED diagnostic'), findsOneWidget);
    expect(find.text('Fixture illustrated choice'), findsOneWidget);
    expect(find.text('Question list'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Resume test'));
    await tester.pumpAndSettle();
    expect(find.text('Fixture illustrated choice'), findsOneWidget);
    final answer = find.widgetWithText(RadioListTile<int>, 'A. Increase');
    await tester.ensureVisible(answer);
    await tester.tap(answer);
    await tester.pumpAndSettle();
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    final finish = find.text('Finish diagnostic');
    await tester.ensureVisible(finish);
    await tester.tap(finish);
    await tester.pumpAndSettle();
    expect(find.text('Diagnostic results'), findsOneWidget);
    expect(find.text('1 of 4 correct'), findsOneWidget);
    expect(find.text('Unlock your score with Nebula Pro'), findsWidgets);
  });

  testWidgets('finish a timed test and see the score', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(gedTestApp(bundle: _CatalogBundle()));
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
    expect(find.textContaining(RegExp(r'^\d+:\d{2}$')), findsOneWidget);
    await tester.tap(find.byType(DropdownButtonFormField<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beta').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();
    expect(find.text('Timed practice results'), findsOneWidget);
    expect(find.text('100% correct'), findsOneWidget);
    expect(find.text('1 of 1 correct'), findsOneWidget);
  });

  testWidgets(
    'mixed practice resumes feedback and times each attempt through review',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      Future<void> boot() async {
        await tester.pumpWidget(
          gedTestApp(key: UniqueKey(), bundle: _CatalogBundle(mixed: true)),
        );
        await tester.pumpAndSettle();
      }

      Future<void> tap(Finder target) async {
        await tester.ensureVisible(target);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      Future<void> answer(String choice) async {
        await tap(find.byType(DropdownButtonFormField<int>));
        await tap(find.text(choice).last);
        expect(find.text('Fixture key'), findsNothing);
        await tap(find.text('Enter'));
        expect(find.text('Fixture key'), findsOneWidget);
      }

      await boot();
      await tap(find.text('Science'));
      await tap(find.text('Practice across topics'));
      expect(find.textContaining(RegExp(r'^\d+:\d{2}$')), findsOneWidget);
      expect(find.text('Check the units.'), findsNothing);
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Enter'))
            .onPressed,
        isNull,
      );
      await tap(find.byType(DropdownButtonFormField<int>));
      await tap(find.text('Beta').last);
      expect(find.text('Fixture key'), findsNothing);
      await answer('Alpha');
      expect(find.text('Check the units.'), findsOneWidget);
      expect(find.text('Stale reason.'), findsNothing);
      await tap(find.text('How to solve this'));
      expect(find.text('Teacher’s tip'), findsOneWidget);
      expect(find.text('Correct answer'), findsOneWidget);
      await tap(find.text('Next'));
      await answer('Beta');
      expect(find.text('Teacher’s tip'), findsNothing);
      expect(find.text('Check the units.'), findsNothing);
      await tap(find.text('Other choices'));
      expect(find.text('Check the units.'), findsOneWidget);
      expect(find.text('Stale reason.'), findsNothing);
      await tap(find.text('Next'));
      expect(find.text('Question 3'), findsOneWidget);
      await answer('Beta');
      final saved = await waitForGedProgress(
        tester,
        (p) => p.runs.values.any((r) => r.position == 2 && r.checked),
      );
      final run = saved.runs.values.single;
      expect(run.ids[0], run.ids[2]);
      expect(run.ids[0], isNot(run.ids[1]));
      await boot();
      await tap(find.text('Science'));
      await tap(find.text('Resume practice'));
      expect(find.text('Fixture key'), findsOneWidget);
      await tap(find.text('Finish'));
      expect(find.text('2 of 3 correct'), findsOneWidget);
      expect(find.text('Question times'), findsOneWidget);
      final result = await waitForGedProgress(
        tester,
        (p) => p.history.isNotEmpty,
      );
      expect(
        result.history.first.answers.map((a) => a.time?.inMicroseconds),
        run.timeMicros.values.toList(),
      );
      expect(result.history.first.answers, hasLength(3));
    },
  );

  testWidgets('unsubmitted choices resume as drafts and do not affect scores', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(gedTestApp(bundle: _CatalogBundle(mixed: true)));
    await tester.pumpAndSettle();
    Future<void> tap(Finder target) async {
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    final menu = find.byType(DropdownButtonFormField<int>);
    await tap(find.text('Science'));
    await tap(find.text('Practice across topics'));
    await tap(menu);
    await tap(find.text('Alpha').last);
    await tester.pageBack();
    await tester.pumpAndSettle();
    final draft = await waitForGedProgress(
      tester,
      (p) => p.runs.values.any((r) => r.responses.isNotEmpty),
    );
    expect(draft.answered, isEmpty);
    expect(draft.responses, isEmpty);
    expect(draft.runs.values.single.checked, isFalse);
    await tap(find.text('Resume practice'));
    expect(find.text('Fixture key'), findsNothing);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Enter'))
          .onPressed,
      isNotNull,
    );
    await tap(menu);
    await tap(find.text('Beta').last);
    await tap(find.text('Enter'));
    expect(find.text('Your answer · Correct'), findsOneWidget);
    await tap(find.text('Next'));
    await tap(menu);
    await tap(find.text('Alpha').last);
    await tap(find.text('Finish'));
    expect(find.text('1 of 1 correct'), findsOneWidget);
    final result = await waitForGedProgress(
      tester,
      (p) => p.history.isNotEmpty,
    );
    expect(result.responses.values, ['B. Beta']);
    expect(result.history.first.answers, hasLength(1));
  });

  testWidgets('practice requires a connection to start and advance', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(440, 1000);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final source = FixtureSource(_CatalogBundle())..online = false;
    await tester.pumpWidget(gedTestApp(source: source));
    await tester.pumpAndSettle();

    Future<void> tap(String label) async {
      final target = find.text(label);
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tap('Science');
    await tap('Start practice');
    expect(find.byType(SimpleDialog), findsNothing);
    expect(find.text('Fixture dropdown'), findsNothing);
    source.online = true;
    await tap('Try again');
    expect(find.text('Fixture dropdown'), findsOneWidget);
    source.online = false;
    await tap('Skip');
    expect(find.text('Question 2'), findsNothing);
    source.online = true;
    await tap('Try again');
    expect(find.text('Question 2'), findsOneWidget);
  });

  testWidgets('authored dropdown, ordering and figure responses are scored', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(440, 1000);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(gedTestApp(bundle: _CatalogBundle()));
    await tester.pumpAndSettle();

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    await tap(find.text('Math'));
    await tap(find.text('Start practice'));
    expect(find.byType(SimpleDialog), findsNothing);
    Future<void> illustrated() async {
      final descriptionToggle = find.text('Figure description');
      final description = find.text('Fixture illustrated choice description');
      expect(description, findsNothing);
      await tap(descriptionToggle);
      expect(description, findsOneWidget);
      await tap(descriptionToggle);
      expect(description, findsNothing);
      expect(tester.takeException(), isNull);
      final choice = find.widgetWithText(RadioListTile<int>, 'Increase');
      expect(
        find.descendant(of: choice, matching: find.text('A')),
        findsOneWidget,
      );
      await tap(choice);
      expect(tester.widget<RadioListTile<int>>(choice).selected, isTrue);
      await tap(find.text('Enter'));
    }

    final illustratedFirst = find
        .text('Fixture illustrated choice')
        .evaluate()
        .isNotEmpty;
    if (illustratedFirst) {
      await illustrated();
      await tap(find.text('Next'));
    }
    await tap(find.byType(DropdownButtonFormField<int>));
    await tap(find.text('Beta').last);
    await tap(find.text('Enter'));
    expect(find.text('Fixture key'), findsOneWidget);
    await tap(find.text('Next'));
    final firstRow = find.widgetWithText(ListTile, 'First');
    await tap(
      find.descendant(of: firstRow, matching: find.byTooltip('Move down')),
    );
    await tap(find.text('Enter'));
    await tap(find.text('Next'));
    await tester.runAsync(
      () => precacheImage(
        tester.widget<Image>(find.byType(Image).first).image,
        tester.element(find.byType(Image).first),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Fixture figure description'), findsOneWidget);
    await tap(find.widgetWithText(ChoiceChip, 'Right region'));
    await tap(find.text('Enter'));
    if (!illustratedFirst) {
      await tap(find.text('Next'));
      await illustrated();
    }
    await tap(find.text('Finish'));
    expect(find.text('4 of 4 correct'), findsOneWidget);
  });
}
