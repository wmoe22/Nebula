import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

class _OnlineSource extends FixtureSource {
  final requests = <Set<String>>[];
  bool fail = false;

  @override
  Future<List<GedSet>> load() async => parseGedIndex([
    for (var i = 1; i <= 3; i++)
      {
        'subject': 'science',
        'id': 's$i',
        'number': i,
        'format': 'choice',
        'skill': 'physics',
        'scored': true,
        'diagnostic': i == 3,
      },
  ]);

  @override
  Future<List<GedSet>> questions(Set<String> ids) async {
    requests.add(ids);
    if (fail) throw Exception('Disconnected');
    return parseGedSets([
      {
        'subject': 'science',
        'stimuli': <String, Object>{},
        'questions': [
          for (final id in ids.toList().reversed)
            {
              'id': id,
              'number': int.parse(id.substring(1)),
              'topic': 'physics',
              'skill': 'physics',
              'diagnostic': id == 's3',
              'prompt': 'Online prompt $id',
              'choices': ['One', 'Two'],
              'solution': {
                'answer': 'One',
                'explanation': 'Online explanation',
              },
            },
        ],
      },
    ]);
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> tap(WidgetTester tester, String label) async {
    final target = find.text(label);
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'home and subjects use only the index, practice loads one group at a time',
    (tester) async {
      final source = _OnlineSource();
      await tester.pumpWidget(gedTestApp(source: source));
      await tester.pumpAndSettle();
      await tap(tester, 'Science');
      expect(source.requests, isEmpty);
      await tap(tester, 'Start practice');
      expect(source.requests.single, hasLength(1));
      final first = source.requests.single.single;
      expect(find.text('Online prompt $first'), findsOneWidget);
      await tap(tester, 'Skip');
      expect(source.requests, hasLength(2));
      expect(source.requests.last, hasLength(1));
      expect(source.requests.expand((s) => s), unorderedEquals(['s1', 's2']));
      expect(
        find.text('Online prompt ${source.requests.last.single}'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'a failed selection keeps home usable and retry loads just the timed set',
    (tester) async {
      final source = _OnlineSource()..fail = true;
      await tester.pumpWidget(gedTestApp(source: source));
      await tester.pumpAndSettle();
      Future<void> open() async {
        await tap(tester, 'Full Test');
        await tester.tap(
          find.descendant(
            of: find.byType(SimpleDialog),
            matching: find.text('Science'),
          ),
        );
        await tester.pumpAndSettle();
      }

      await open();
      expect(find.text('Full Test'), findsOneWidget);
      expect((await loadGedProgress('fixture')).runs, isEmpty);
      source.fail = false;
      await open();
      expect(source.requests.last, {'s1', 's2'});
      expect(find.text('Science practice test'), findsOneWidget);
    },
  );

  testWidgets(
    'diagnostic loads only its selected items and restores answers online',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);
      final source = _OnlineSource();
      Future<void> boot() async {
        await tester.pumpWidget(
          gedTestApp(key: UniqueKey(), source: source, pro: false),
        );
        await tester.pumpAndSettle();
      }

      await boot();
      await tap(tester, 'Continue');
      expect(source.requests, isEmpty);
      await tap(tester, 'Start diagnostic');
      expect(source.requests.single, {'s3'});
      await tap(tester, 'B. Two');
      await tester.pageBack();
      await tester.pumpAndSettle();
      await boot();
      await tap(tester, 'Resume test');
      expect(source.requests, [
        {'s3'},
        {'s3'},
      ]);
      expect(
        (await loadGedProgress('fixture')).runs['diagnostic']!.responses['s3'],
        'B. Two',
      );
      await tap(tester, 'Finish diagnostic');
      final progress = await loadGedProgress('fixture');
      expect(progress.outcomes['s3'], GedAnswerOutcome.incorrect);
      expect(
        SharedPreferences.getInstance().then(
          (p) => p.getString('ged_practice_v1.fixture'),
        ),
        completion(isNot(contains('Online prompt'))),
      );
    },
  );

  testWidgets('review requests the missed question only when opened', (
    tester,
  ) async {
    await const GedProgress(
      responses: {'s1': 'B. Two'},
      outcomes: {'s1': GedAnswerOutcome.incorrect},
    ).save('fixture');
    final source = _OnlineSource();
    await tester.pumpWidget(gedTestApp(source: source));
    await tester.pumpAndSettle();
    await tap(tester, 'Review');
    await tap(tester, 'Science');
    expect(source.requests, isEmpty);
    await tap(tester, 'Question 1 · physics');
    expect(source.requests.single, {'s1'});
    expect(find.text('Online prompt s1'), findsOneWidget);
  });
  testWidgets('Study can open a recommended question above the plan', (
    tester,
  ) async {
    await const GedProgress(
      exposed: {'s1', 's2'},
      responses: {'s1': 'B. Two'},
      outcomes: {'s1': GedAnswerOutcome.incorrect},
    ).save('fixture');
    final source = _OnlineSource();
    await tester.pumpWidget(gedTestApp(source: source));
    await tester.pumpAndSettle();
    await tap(tester, 'Study');
    await tap(tester, 'Study plan');
    expect(source.requests, isEmpty);
    await tap(tester, 'Science · physics');
    expect(source.requests.single, {'s1'});
    expect(find.text('Online prompt s1'), findsOneWidget);
  });
}
