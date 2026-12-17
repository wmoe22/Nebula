import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/widgets/home_dock.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

void main() {
  Future<void> openPractice(
    WidgetTester tester, {
    Map<String, Object> saved = const {},
  }) async {
    SharedPreferences.setMockInitialValues(saved);
    await tester.pumpWidget(gedTestApp());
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
    expect(find.byType(HomeDock), findsOneWidget);
  }

  testWidgets('Study owns the plan and saves target and subject scores', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await openPractice(tester);
    expect(find.text('Study plan'), findsNothing);
    await tester.tap(find.text('Study'));
    await tester.pumpAndSettle();
    expect(find.text('0 of 4 subjects passed'), findsOneWidget);
    await tester.tap(find.text('Study plan'));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('Set date')).dy,
      tester.getTopLeft(find.text('Set goal')).dy,
    );
    Future<void> edit(Finder tile, String value) async {
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), value);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
    }

    await edit(find.text('Set goal'), '650');
    await edit(find.text('Add score').first, '160');
    expect(find.text('1 of 4 subjects passed'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.textContaining('Goal score 650'), findsOneWidget);
    expect(find.text('1 of 4 subjects passed'), findsOneWidget);
    await tester.tap(find.text('Study plan'));
    await tester.pumpAndSettle();
    expect(find.text('160 / 200'), findsOneWidget);
  });

  testWidgets(
    'Study plan stacks on a narrow screen with enlarged Burmese text',
    (tester) async {
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await openPractice(
        tester,
        saved: {'app_locale': 'my', 'app_theme_mode': 'dark'},
      );
      await tester.tap(find.text('လေ့လာ').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('အစီအစဉ်'));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.text('ရက်ရွေးပါ')).dy,
        lessThan(tester.getTopLeft(find.text('သတ်မှတ်ပါ')).dy),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('diagnostic and full test launch different sessions', (
    tester,
  ) async {
    await openPractice(tester);
    await tester.tap(find.text('Diagnostic Test'));
    await tester.pumpAndSettle();
    expect(find.text('GED diagnostic'), findsOneWidget);
    expect(find.text('Question list'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Full Test'));
    await tester.pumpAndSettle();
    final dialog = find.byType(SimpleDialog);
    expect(dialog, findsOneWidget);
    expect(find.text('18 questions · 36 min · Shorter set'), findsOneWidget);
    await tester.tap(
      find.descendant(of: dialog, matching: find.text('Science')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Science practice test'), findsOneWidget);
    expect(find.text('1 of 18 in this set'), findsOneWidget);
    expect(find.textContaining(RegExp(r'^\d+:\d{2}$')), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
  });

  testWidgets(
    'practice progress updates and subject selection survives dock navigation',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 720);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await openPractice(tester);
      expect(find.text('Rates and percentages'), findsNothing);
      await tester.tap(find.text('Math'));
      await tester.pumpAndSettle();
      final topic = find.text('Rates and percentages');
      await tester.scrollUntilVisible(
        topic.hitTestable(),
        140,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(topic);
      await tester.pumpAndSettle();
      expect(
        find.widgetWithText(AppBar, 'Rates and percentages'),
        findsOneWidget,
      );
      await tester.tap(find.text('Start practice'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('New questions ·').first);
      await tester.pumpAndSettle();
      expect(
        find.widgetWithText(AppBar, 'Rates and percentages'),
        findsOneWidget,
      );
      final answer = find.byWidgetPredicate(
        (widget) => widget is RadioListTile<int> || widget is TextFormField,
      );
      final sessionScroll = find.byType(Scrollable).first;
      for (var i = 0; i < 20 && answer.evaluate().isEmpty; i++) {
        await tester.drag(sessionScroll, const Offset(0, -220));
        await tester.pumpAndSettle();
      }
      expect(answer, findsWidgets);
      await Scrollable.ensureVisible(
        tester.element(answer.first),
        alignment: 0.5,
      );
      await tester.pumpAndSettle();
      if (tester.widget(answer.first) is TextFormField) {
        await tester.enterText(answer.first, '1');
      } else {
        await tester.tap(answer.first);
      }
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.textContaining('1 of 18 tried'), findsOneWidget);

      await tester.ensureVisible(find.text('All subjects'));
      await tester.tap(find.text('All subjects'));
      await tester.pumpAndSettle();
      final practiceScroll = find.byType(Scrollable).first;
      final resume = find.text('Resume Rates and percentages');
      await tester.ensureVisible(resume);
      await tester.pumpAndSettle();
      await tester.tap(resume);
      await tester.pumpAndSettle();
      expect(
        find.widgetWithText(AppBar, 'Rates and percentages'),
        findsOneWidget,
      );
      await tester.pageBack();
      await tester.pumpAndSettle();
      final science = find.text('Science');
      await tester.scrollUntilVisible(
        science.hitTestable(),
        120,
        scrollable: practiceScroll,
      );
      await tester.tap(science);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(HomeDock),
          matching: find.text('Review'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(HomeDock),
          matching: find.text('Practice'),
        ),
      );
      await tester.pumpAndSettle();

      final mixed = find.text('Practice across topics');
      await tester.scrollUntilVisible(
        mixed.hitTestable(),
        120,
        scrollable: practiceScroll,
      );
      await tester.tap(mixed);
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('New questions ·').first);
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, 'Science practice'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'a missed diagnostic-only topic opens the exact question for review',
    (tester) async {
      await openPractice(
        tester,
        saved: {
          'ged_practice_v1.guest':
              '{"answered":["math.32"],"responses":{"math.32":"wrong"},"diagnosticOffered":true,"diagnosticCompleted":true,"diagnosticCorrect":0}',
        },
      );
      await tester.tap(find.text('Review Geometry'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, 'Math review'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
    },
  );

  testWidgets('an unavailable topic offers a direct path to Study', (
    tester,
  ) async {
    await openPractice(tester);
    await tester.tap(find.text('Math'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Geometry').hitTestable(),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Geometry'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start practice'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Go to Study'));
    await tester.pumpAndSettle();
    expect(find.text('Set up rates and percentages'), findsOneWidget);
  });

  testWidgets(
    'Burmese practice and test choices fit large text on small phones',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 720);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await openPractice(
        tester,
        saved: {'app_locale': 'my', 'app_theme_mode': 'dark'},
      );
      final full = find.text('စာမေးပွဲ အပြည့်အစုံ');
      await tester.ensureVisible(full);
      await tester.pumpAndSettle();
      await tester.tap(full);
      await tester.pumpAndSettle();
      expect(find.text('ဘာသာရပ်ရွေးပါ'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('test cards reflow at a narrow width with large text', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await openPractice(tester);
    final diagnostic = find.text('Diagnostic Test');
    final fullTest = find.text('Full Test');
    await tester.scrollUntilVisible(
      fullTest,
      220,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      tester.getTopLeft(diagnostic).dy,
      lessThan(tester.getTopLeft(fullTest).dy),
    );
    final science = find.text('Science');
    await tester.ensureVisible(science);
    await tester.pumpAndSettle();
    await tester.tap(science);
    await tester.pumpAndSettle();
    expect(find.text('Practice across topics'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Practice by subject'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
