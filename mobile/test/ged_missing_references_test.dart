import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_reference_preview.dart';

import 'ged_test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('empty and partial Supabase catalogs are valid', () async {
    expect(parseGedSets([]), isEmpty);
    expect(
      parseGedSets([
        {'subject': 'math', 'questions': [], 'stimuli': <String, Object?>{}},
      ]),
      isEmpty,
    );
    final catalog =
        jsonDecode(fixtureText('assets/ged/practice_sets.json')) as List;
    for (final (index, question)
        in (catalog.first['questions'] as List).indexed) {
      question['id'] = 'item-$index';
    }
    expect(parseGedSets([catalog.first]), hasLength(1));
    expect(
      () => parseGedSets([catalog.first, catalog.first]),
      throwsFormatException,
    );
  });

  test(
    'every numbered prototype slot is playable or marked incomplete',
    () async {
      final sets = await loadGedSets();
      const lastNumbers = {
        GedSubject.math: 46,
        GedSubject.languageArts: 53,
        GedSubject.socialStudies: 34,
        GedSubject.science: 36,
      };
      for (final set in sets) {
        final playable = set.questions.map((q) => q.number).nonNulls.toSet();
        final missing = set.missingReferences.map((q) => q.number).toSet();
        expect(playable.intersection(missing), isEmpty);
        expect(
          {...playable, ...missing},
          {
            for (var number = 1; number <= lastNumbers[set.subject]!; number++)
              number,
          },
        );
      }
      expect(buildGedDiagnostic(sets).length, 12);
    },
  );

  testWidgets(
    'expanding missing references shows the question, page and component',
    (tester) async {
      final catalog = await tester.runAsync(() => loadGedSets());
      final set = catalog!.firstWhere((s) => s.subject == GedSubject.math);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [AppLocalizationsDelegate()],
          home: Scaffold(
            body: ListView(children: [GedReferencePreview(set: set)]),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Incomplete questions (28)'));
      await tester.pumpAndSettle();
      expect(find.text('Question 3 · PDF page 36'), findsOneWidget);
      expect(
        find.text('Polynomial expressions in the answer choices'),
        findsOneWidget,
      );
      expect(find.byType(TextField), findsNothing);
    },
  );
}
