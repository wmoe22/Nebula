import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/ged/presentation/ged_passage.dart';

void main() {
  for (final dark in [false, true]) {
    testWidgets('wide passage stays readable at 2x scale, dark=$dark', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          theme: dark
              ? AppTheme.dark(useGoogleFonts: false)
              : AppTheme.light(useGoogleFonts: false),
          home: Scaffold(
            body: MediaQuery(
              data: const MediaQueryData(textScaler: TextScaler.linear(2)),
              child: const SingleChildScrollView(
                child: GedPassage(
                  'Before\n\n| Test location | First reading | Second reading |\n| --- | ---: | ---: |\n| Station | 42 | 87 |\n\nAfter',
                ),
              ),
            ),
          ),
        ),
      );
      expect(find.text('Before'), findsOneWidget);
      expect(find.text('After'), findsOneWidget);
      expect(find.text('---:'), findsNothing);
      await tester.drag(find.byType(Table), const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(tester.getRect(find.text('87')).right, lessThanOrEqualTo(320));
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets('source labels preserve the rest of the line and arithmetic', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(useGoogleFonts: false),
        home: const Scaffold(
          body: GedPassage(
            '**Title**\n*Simulated*\n\n**Report.** 4 * 2 = 8\n* unfinished',
          ),
        ),
      ),
    );
    expect(
      find.text('Title\nSimulated\n\nReport. 4 * 2 = 8\n* unfinished'),
      findsOneWidget,
    );
  });
  testWidgets('malformed rows keep the original text', (tester) async {
    const text = '| A | B |\n| --- | --- |\n|';
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(useGoogleFonts: false),
        home: const Scaffold(body: GedPassage(text)),
      ),
    );
    expect(find.text(text), findsOneWidget);
  });
}
