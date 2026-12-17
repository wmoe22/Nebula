import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

class _CatalogBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    switch (key) {
      case 'assets/ged/practice_sets.json':
        return ByteData.sublistView(Uint8List.fromList(utf8.encode(_catalog)));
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

final _catalog = jsonEncode([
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
          'solution': {'answer': 'Beta', 'explanation': 'Fixture key'},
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

void main() {
  testWidgets('a catalog without diagnostic tags still offers a scored check', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(gedTestApp(bundle: _CatalogBundle()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Diagnostic Test'));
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

    await tap('Math');
    await tap('Start practice');
    await tap('New questions · 4');
    expect(find.text('Fixture dropdown'), findsNothing);
    source.online = true;
    await tap('Try again');
    expect(find.text('Fixture dropdown'), findsOneWidget);
    source.online = false;
    await tap('Next');
    expect(find.text('Fixture ordering'), findsNothing);
    source.online = true;
    await tap('Try again');
    expect(find.text('Fixture ordering'), findsOneWidget);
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
    await tap(find.text('New questions · 4'));
    await tap(find.byType(DropdownButtonFormField<int>));
    await tap(find.text('Beta').last);
    await tap(find.text('Next'));
    final firstRow = find.widgetWithText(ListTile, 'First');
    await tap(
      find.descendant(of: firstRow, matching: find.byTooltip('Move down')),
    );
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
    await tap(find.text('Next'));
    final descriptionToggle = find.text('Figure description');
    final description = find.text('Fixture illustrated choice description');
    expect(description, findsNothing);
    await tap(descriptionToggle);
    expect(description, findsOneWidget);
    await tap(descriptionToggle);
    expect(description, findsNothing);
    expect(tester.takeException(), isNull);
    await tap(find.widgetWithText(RadioListTile<int>, 'A. Increase'));
    await tap(find.widgetWithText(FilledButton, 'Finish'));
    expect(find.text('4 of 4 correct'), findsOneWidget);
  });
}
