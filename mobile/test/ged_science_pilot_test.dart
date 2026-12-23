import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

class _PracticeBundle extends CachingAssetBundle {
  _PracticeBundle(this.questions, this.media);
  final Directory media;
  String get imageKey => 'assets/ged/media/${question['figure']?['file']}';
  final List<Map<String, dynamic>> questions;
  Map<String, dynamic> get question => questions.first;

  @override
  Future<ByteData> load(String key) async {
    if (key == imageKey) {
      return ByteData.sublistView(
        File('${media.path}/${question['figure']['file']}').readAsBytesSync(),
      );
    }
    return rootBundle.load(key);
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    final text = fixtureText(key);
    if (key != 'assets/ged/practice_sets.json') return text;
    final sets = jsonDecode(text) as List;
    final subject = sets.firstWhere((s) => s['subject'] == question['subject']);
    subject['questions'] = [
      for (final (i, question) in questions.indexed)
        {
          ...(Map<String, dynamic>.from(question)..remove('choices')),
          if (question['format'] == 'choice') 'choices': question['choices'],
          if (question['figure'] != null)
            'figure': {
              'asset': imageKey,
              'description': question['figure']['description'],
            },
          if (question['format'] != 'essay') 'number': i + 1,
          'topic': question['skill'],
          if (question['passage'] != null) 'stimulus': 'study',
        },
    ];
    subject['stimuli'] = {'study': question['passage']};
    subject.remove('missingReferences');
    return jsonEncode(sets);
  }
}

void main() {
  const path = String.fromEnvironment(
    'PILOT_BANK',
    defaultValue: String.fromEnvironment('SCIENCE_BANK'),
  );
  if (path.isEmpty) {
    test(
      'Pilot requires PILOT_BANK',
      () {},
      skip: 'Pass a pilot bank using --dart-define',
    );
    return;
  }
  final items = jsonDecode(File(path).readAsStringSync()) as List;
  const linked = bool.fromEnvironment('PILOT_LINKED');
  final groups = <String, List<Map<String, dynamic>>>{};
  for (final q in items) {
    final key = linked && q['passageGroup'] != null
        ? "${q['subject']}/${q['passageGroup']}"
        : q['id'] as String;
    groups.putIfAbsent(key, () => []).add(q);
  }
  final restarted = <String>{};
  for (final group in groups.values) {
    final q = group.first;
    final restart = linked && group.length > 1 && restarted.add(q['subject']);
    final checkFeedback = restart && q['format'] == 'choice';
    testWidgets('${q["id"]} at 320 logical pixels', (tester) async {
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      final bundle = _PracticeBundle(
        group,
        Directory('${File(path).parent.parent.path}/media'),
      );
      final label = switch (q['subject']) {
        'math' => 'Math',
        'languageArts' => 'Language Arts',
        'socialStudies' => 'Social Studies',
        'science' => 'Science',
        _ => throw FormatException('Unexpected pilot subject'),
      };
      Future<void> launch() async {
        await tester.pumpWidget(gedTestApp(bundle: bundle));
        await tester.runAsync(() async {
          for (var i = 0; i < 100 && find.text(label).evaluate().isEmpty; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 10));
            await tester.pump();
          }
        });
        await tester.pumpAndSettle();
      }

      await launch();
      Future<void> tap(Finder target) async {
        if (target.evaluate().isEmpty) {
          await tester.scrollUntilVisible(
            target,
            220,
            scrollable: find.byType(Scrollable).first,
            maxScrolls: 100,
          );
        }
        await tester.ensureVisible(target.first);
        await tester.pumpAndSettle();
        await tester.tap(target.first);
        await tester.pumpAndSettle();
      }

      Future<void> reveal(String text) async {
        final target = find.text(text);
        if (target.evaluate().isEmpty) {
          await tester.scrollUntilVisible(
            target,
            200,
            scrollable: find.byType(Scrollable).first,
            maxScrolls: 100,
          );
        }
        expect(target, findsOneWidget);
      }

      await tap(find.text(label));
      await tap(
        find.text(
          group.map((item) => item['skill']).toSet().length > 1
              ? 'Practice across topics'
              : 'Start practice',
        ),
      );
      expect(find.byType(SimpleDialog), findsNothing);
      for (final (position, q) in group.indexed) {
        if (position == 1 && restart) {
          final saved = await waitForGedProgress(
            tester,
            (p) => p.runs.values.any((r) => r.position == 1),
          );
          expect(saved.runs.values.single.ids, group.map((x) => x['id']));
          await tester.pumpWidget(const SizedBox.shrink());
          await launch();
          await tap(find.text(label));
          await tap(find.text('Resume practice'));
        }
        if (q['figure'] != null) {
          if (position == 0) {
            await tap(find.text('Enlarge figure'));
            expect(find.byType(InteractiveViewer), findsOneWidget);
            await tap(find.byType(CloseButton));
          }
          await tap(find.text('Figure description'));
          expect(find.text(q['figure']['description']), findsOneWidget);
          await tap(find.text('Figure description'));
        }
        final passage = q['passage'] as String?;
        if (passage != null) {
          if (passage.contains('| ---')) {
            final table = find.byType(Table);
            expect(table, findsOneWidget);
            final cells = passage
                .split('\n')
                .where(
                  (line) => line.startsWith('|') && !line.startsWith('| ---'),
                )
                .expand(
                  (line) => line
                      .split('|')
                      .skip(1)
                      .map((s) => s.trim())
                      .where((s) => s.isNotEmpty),
                );
            expect(
              tester
                  .widgetList<Text>(
                    find.descendant(of: table, matching: find.byType(Text)),
                  )
                  .map((w) => w.data),
              orderedEquals(cells),
            );
          } else {
            await reveal(
              passage.replaceAllMapped(
                RegExp(r'^(\*\*|\*)([^*\n]+)\1(?=\s|$)', multiLine: true),
                (m) => m[2]!,
              ),
            );
          }
        }
        await reveal(q['prompt']);
        if (q['format'] == 'short' || q['format'] == 'essay') {
          final field = find.byType(TextFormField);
          if (field.evaluate().isEmpty) {
            await tester.scrollUntilVisible(
              field,
              180,
              scrollable: find.byType(Scrollable).first,
            );
          }
          final essay = q['format'] == 'essay';
          final response = essay
              ? 'My interpretation of the evidence in both texts.'
              : q['solution']['answer'] as String;
          await tester.enterText(field, response);
          await tester.pumpAndSettle();
          await tap(find.text('Enter'));
          final sets = await tester.runAsync(() => loadGedSets(bundle));
          final solution = sets!
              .firstWhere((s) => s.subject.name == q['subject'])
              .questions
              .singleWhere((item) => item.id == q['id'])
              .solution;
          if (essay) {
            expect(solution.assess(response), GedAnswerOutcome.selfReview);
          } else {
            for (final response in q['solution']['accepted']) {
              expect(solution.assess(response), GedAnswerOutcome.correct);
            }
            final number = double.parse(q['solution']['answer']);
            expect(
              solution.assess(number.toString()),
              GedAnswerOutcome.correct,
            );
            for (final wrong in [number - 1, number + 1]) {
              expect(
                solution.assess(wrong.toString()),
                GedAnswerOutcome.incorrect,
              );
            }
          }
        } else {
          final options = q['choices'] as List;
          final correct = options.indexOf(q['solution']['answer']);
          await reveal(options.first);
          for (final (index, choice) in options.indexed) {
            final tile = find.widgetWithText(RadioListTile<int>, choice);
            expect(
              find.descendant(
                of: tile,
                matching: find.text(String.fromCharCode(65 + index)),
              ),
              findsOneWidget,
            );
          }
          final selected = checkFeedback && position == 0
              ? (correct + 1) % options.length
              : correct;
          await tap(find.widgetWithText(RadioListTile<int>, options[selected]));
          await tap(find.text('Enter'));
        }
        await tap(find.text(position == group.length - 1 ? 'Finish' : 'Next'));
      }
      final essays = group.where((item) => item['format'] == 'essay').length;
      final scored = group.length - essays;
      final score = scored - (checkFeedback ? 1 : 0);
      if (scored > 0) {
        expect(find.textContaining('$score of $scored correct'), findsWidgets);
      }
      if (essays > 0) {
        expect(find.text('$essays for self-review'), findsOneWidget);
        for (final (i, item) in group.indexed) {
          if (item['format'] != 'essay') continue;
          await tap(find.text('Review written response ${i + 1}'));
          await reveal(item['solution']['answer']);
          final rubric = find.text(item['solution']['explanation']);
          await tester.scrollUntilVisible(
            rubric,
            300,
            maxScrolls: 80,
            scrollable: find.byType(Scrollable).first,
          );
          expect(rubric, findsOneWidget);
          await tester.pageBack();
          await tester.pumpAndSettle();
        }
      }
      if (linked) {
        final progress = await waitForGedProgress(
          tester,
          (p) => p.runs.isEmpty && p.answered.isNotEmpty,
        );
        expect(progress.answered, group.map((x) => x['id']).toSet());
        expect(progress.runs, isEmpty);
        expect(progress.history.first.correct, score);
      }
      if (checkFeedback) {
        await tap(find.text('Review mistakes'));
        await tap(find.byType(ListTile));
        final explanation = find.text(q['solution']['explanation']);
        await tester.scrollUntilVisible(
          explanation,
          180,
          scrollable: find.byType(Scrollable).first,
        );
        expect(explanation, findsOneWidget);
      }
    });
  }
}
