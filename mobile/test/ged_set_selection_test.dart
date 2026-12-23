import 'dart:math';

import 'package:flutter/material.dart';
import 'package:jlpt_n5_mobile/core/widgets/home_dock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress.dart';
import 'package:jlpt_n5_mobile/features/ged/practice/ged_saved_run.dart';
import 'package:jlpt_n5_mobile/features/ged/practice/ged_set_selection.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'practice stays on topic and reviews mistakes after unseen questions',
    () async {
      final template = (await loadGedSets()).first.questions.first;
      GedQuestion item(String id, String topic) => GedWrittenQuestion(
        id: id,
        topic: topic,
        number: 1,
        prompt: template.prompt,
        solution: template.solution,
        stimulus: null,
      );
      final set = GedSet(
        subject: GedSubject.math,
        questions: [
          item('unseen', 'Rates'),
          item('missed', 'Rates'),
          item('correct', 'Rates'),
          item('other', 'Algebra'),
        ],
      );
      for (var seed = 0; seed < 10; seed++) {
        final seen = {'missed', 'correct'};
        String pick() => nextPracticeGroup(
          set,
          topic: 'Rates',
          exposed: seen,
          assigned: {},
          responses: {'missed': 'wrong', 'correct': template.solution.answer},
          previous: [],
          random: Random(seed),
        ).single.id;
        expect(pick(), 'unseen');
        seen.add('unseen');
        expect(pick(), 'missed');
      }
    },
  );

  test(
    'reserve, seen variants, passages and other assignments stay outside fresh sets',
    () async {
      final template = (await loadGedSets()).first.questions.first;
      GedQuestion item(
        String id, {
        String? variant,
        String? passage,
        bool reserve = false,
        bool diagnostic = false,
      }) => GedWrittenQuestion(
        id: id,
        topic: template.topic,
        number: 1,
        prompt: template.prompt,
        solution: template.solution,
        stimulus: null,
        passageGroup: passage,
        variantGroup: variant,
        reserveForTest: reserve,
        isDiagnostic: diagnostic,
      );
      final set = GedSet(
        subject: GedSubject.math,
        questions: [
          item('seen', variant: 'v'),
          item('sibling', variant: 'v'),
          item('reserved', passage: 'p', reserve: true),
          item('reserved-neighbor', passage: 'p'),
          item('diag', diagnostic: true),
          item('assigned'),
          item('a', passage: 'fresh'),
          item('b', passage: 'fresh'),
          item('archived-sibling', variant: 'archived'),
        ],
      );
      final seen = {'seen', 'group/math/variant/archived'};
      List<String> select(int limit, {bool review = false}) => selectGedSet(
        set,
        exposed: seen,
        assigned: {'assigned'},
        limit: limit,
        review: review,
        random: Random(1),
      ).map((q) => q.id).toList();
      expect(select(10), ['a', 'b']);
      expect(select(1), isEmpty);
      List<GedQuestion> timed(int minutes) => selectGedSet(
        set,
        exposed: seen,
        assigned: {'assigned'},
        limit: set.questions.length,
        timeBudget: Duration(minutes: minutes),
      );
      expect(timed(3), isEmpty);
      expect(timed(4).map((q) => q.id), ['a', 'b']);
      final familiar = select(10, review: true);
      expect(familiar, contains('archived-sibling'));
      expect(familiar.where({'seen', 'sibling'}.contains), hasLength(1));
    },
  );

  test(
    'local account restores the assignment, written draft, deadline and skipped item exposure',
    () async {
      SharedPreferences.setMockInitialValues({});
      final deadline = DateTime.utc(2026, 12, 20);
      await GedProgress(
        exposed: const {'seen-but-skipped'},
        runs: {
          'timed/math/': GedSavedRun(
            ids: const ['first', 'second'],
            position: 1,
            responses: const {'second': 'draft'},
            timeMicros: const {'first': 1200},
            deadline: deadline,
            review: false,
          ),
        },
      ).save('learner');
      final restored = await loadGedProgress('learner');
      final run = restored.runs['timed/math/']!;
      expect(run.ids, ['first', 'second']);
      expect(run.position, 1);
      expect(run.responses['second'], 'draft');
      expect(run.timeMicros['first'], 1200);
      expect(run.deadline, deadline);
      expect(restored.exposed, contains('seen-but-skipped'));
      expect((await loadGedProgress('another')).runs, isEmpty);
    },
  );

  testWidgets(
    'a skipped question stays exposed and a timed set resumes after restart with its deadline',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await SharedPreferences.getInstance();
      Future<void> boot() async {
        await tester.pumpWidget(gedTestApp(key: UniqueKey()));
        await tester.runAsync(() async {
          for (
            var i = 0;
            i < 100 && find.byType(HomeDock).evaluate().isEmpty;
            i++
          ) {
            await Future<void>.delayed(const Duration(milliseconds: 10));
            await tester.pump();
          }
        });
        await tester.pumpAndSettle();
      }

      Future<void> openSet() async {
        await tester.tap(find.text('Full Test'));
        await tester.pumpAndSettle();
        await tester.tap(
          find.descendant(
            of: find.byType(SimpleDialog),
            matching: find.text('Science'),
          ),
        );
        await tester.pumpAndSettle();
      }

      await boot();
      await openSet();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      final before = await waitForGedProgress(
        tester,
        (progress) => progress.runs['timed/science/']?.position == 1,
      );
      expect(
        before.runs.keys,
        contains('timed/science/'),
        reason: (await SharedPreferences.getInstance()).getString(
          'ged_practice_v1.fixture',
        ),
      );
      final original = before.runs['timed/science/']!;
      expect(original.position, 1);
      expect(before.exposed, containsAll(original.ids.take(2)));
      expect(before.exposed, isNot(contains(original.ids[2])));
      expect(before.answered, isEmpty);
      await boot();
      await openSet();
      expect(
        find.text('2 of ${original.ids.length} in this set'),
        findsOneWidget,
      );
      final resumed = (await loadGedProgress('fixture')).runs['timed/science/']!;
      expect(resumed.deadline, original.deadline);
      expect(resumed.ids, original.ids);
      await tester.pageBack();
      await tester.pumpAndSettle();

      final current = await waitForGedProgress(
        tester,
        (progress) => progress.runs['timed/science/']?.timeMicros.length == 2,
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await current
          .copyWith(
            runs: {
              'timed/science/': GedSavedRun(
                ids: resumed.ids,
                position: resumed.position,
                responses: resumed.responses,
                timeMicros: resumed.timeMicros,
                deadline: DateTime.now().subtract(const Duration(seconds: 2)),
                review: false,
              ),
            },
          )
          .save('fixture');
      await boot();
      await openSet();
      expect(find.text('Time is up'), findsOneWidget);
      expect(find.text('Next'), findsNothing);
      await tester.tap(find.byType(FilledButton).last);
      await tester.pumpAndSettle();
      final complete = await waitForGedProgress(
        tester,
        (progress) => progress.history.isNotEmpty,
      );
      expect(complete.runs, isEmpty);
      expect(complete.history.single.timeExpired, isTrue);
    },
  );
}
