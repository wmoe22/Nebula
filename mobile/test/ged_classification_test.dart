import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/ged/classification/review_deck.dart';
import 'package:jlpt_n5_mobile/features/ged/classification/review_page.dart';

RecordMap fixture() => {
  'revision': 'fixture',
  'limits': {'Math': 10},
  'tasks': {
    '01': {
      'subject': 'Math',
      'name': 'Calculate a unit rate',
      'guide': 'Find an amount for one unit.',
    },
    '02': {
      'subject': 'Math',
      'name': 'Compare unit rates',
      'guide': 'Compare amounts per unit.',
    },
  },
  'cards': [
    for (var i = 1; i <= 4; i++)
      <String, dynamic>{
        'id': 'card$i',
        'subject': 'Math',
        'task': '01',
        'book': 'Math',
        'page': 1,
        'line': '$i',
        'part': '1',
        'section': 'Practice',
        'source': 'Pretest',
        'file': 'sample.md',
        'reason': '',
        'question': 'Question $i',
        'before': 'Earlier lines',
        'after': 'Later lines',
        'passage': 'Shared text',
      },
  ],
};

void main() {
  final privateFile = File('../work/ged-review-mobile/assets/owner/deck.json');
  testWidgets(
    'private deck on small screen with dock and JSON export',
    (tester) async {
      final sample = jsonDecode(privateFile.readAsStringSync()) as RecordMap;
      final deck = ReviewDeck(sample, (s) async {});
      expect(deck.cards.length, 2018);
      expect(deck.tasks.length, 62);
      deck.testsOnly = true;
      expect(deck.visible.length, 230);
      deck.subject = 'Social Studies';
      expect(deck.visible.length, 40);
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      String? exported;
      const channel = MethodChannel('nebula/owner_review');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        exported = call.arguments as String;
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark(isBurmese: false),
          home: Scaffold(
            bottomNavigationBar: const SizedBox(height: 88),
            body: ClassificationPage(deck: deck),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Yes'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Export reviews'));
      await tester.pumpAndSettle();
      expect(
        jsonDecode(exported!)['entries'].single['id'],
        deck.events.single['id'],
      );
    },
    skip: !privateFile.existsSync(),
  );
  test(
    'feedback survives restart, revisions retain history, only unflagged positives get labels',
    () async {
      late String data;
      final d = ReviewDeck(fixture(), (s) async {
        data = s;
      });
      await d.record(d.cards[0], 'wrong', 'fix', false);
      await d.record(d.cards[1], 'unsure', '', false);
      await d.record(d.cards[2], '01', 'broken', true);
      await d.record(d.cards[3], '01', '', false);
      expect(d.visible, isEmpty);
      final loaded = ReviewDeck(
        fixture(),
        (s) async {},
        previous: jsonDecode(data),
      );
      loaded.queue = ReviewQueue.wrong;
      expect(loaded.visible.single['id'], 'card1');
      await loaded.record(loaded.visible.single, '02', 'two rates', false);
      final backup = jsonDecode(loaded.export());
      expect(backup['history'].length, 5);
      expect(backup['entries'].map((e) => e['confirmedTask']), [
        '02',
        null,
        null,
        '01',
      ]);
      expect(loaded.visible, isEmpty);
    },
  );
  test('failed writes never advance', () async {
    final d = ReviewDeck(fixture(), (s) async => throw StateError('disk'));
    await expectLater(
      d.record(d.cards.first, '01', '', false),
      throwsStateError,
    );
    expect(d.latest, isEmpty);
    expect(d.events, isEmpty);
  });
  testWidgets('three swipes, revisit, context, feedback and filters', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(340, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final deck = ReviewDeck(fixture(), (s) async {});
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: ClassificationPage(deck: deck)),
      ),
    );
    await tester.pumpAndSettle();
    final swipe = find.byKey(const Key('swipe-review'));
    Future<void> drag(Offset offset) async {
      await tester.drag(swipe, offset);
      await tester.pumpAndSettle();
    }

    await drag(const Offset(20, 0));
    await drag(const Offset(0, -120));
    expect(deck.latest, isEmpty);
    await drag(const Offset(130, 0));
    await drag(const Offset(-130, 0));
    await drag(const Offset(0, 120));
    expect(deck.events.map((e) => e['choice']), ['01', 'wrong', 'unsure']);
    await tester.tap(find.byTooltip('Revisit last decision'));
    await tester.pumpAndSettle();
    expect(find.text('Question 3'), findsOneWidget);
    await tester.tap(swipe);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Context'));
    await tester.pumpAndSettle();
    expect(find.text('Shared text'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit / note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Missing detail');
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save and continue'));
    await tester.pumpAndSettle();
    expect(deck.latest['card3']?['notes'], 'Missing detail');
    expect(deck.latest['card3']?['issue'], true);
    await tester.tap(find.byTooltip('Filter cards'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rejected'));
    await tester.tap(find.text('Show cards'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2'), findsOneWidget);
    await tester.tap(find.text('Yes'));
    await tester.pumpAndSettle();
    expect(deck.latest['card2']?['choice'], '01');
    expect(find.text('Queue complete'), findsOneWidget);
  });
}
