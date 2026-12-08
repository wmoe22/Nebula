import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/home/practice_hub_screen.dart';
import 'package:jlpt_n5_mobile/features/onboarding/onboarding_controller.dart';
import 'package:jlpt_n5_mobile/features/onboarding/onboarding_screen.dart';

void main() {
  test(
    'daysUntilExam calculates remaining days and clamps past dates to 0',
    () {
      final now = DateTime(2026, 11, 26, 20, 0);
      expect(daysUntilExam(DateTime(2026, 12, 6), now), 10);
      expect(daysUntilExam(DateTime(2026, 11, 26), now), 0);
      expect(daysUntilExam(DateTime(2026, 11, 20), now), 0);
    },
  );

  test('computeStudyPlanRecommendation scales intensity with days left', () {
    final relaxed = computeStudyPlanRecommendation(
      daysLeft: 180,
      remainingLessons: 100,
    );
    expect(relaxed.lessonsPerDay, 1);
    expect(relaxed.minutesPerDay, 5);
    expect(relaxed.intensityLabel, 'Relaxed');

    final focused = computeStudyPlanRecommendation(
      daysLeft: 30,
      remainingLessons: 100,
    );
    expect(focused.lessonsPerDay, 4);
    expect(focused.minutesPerDay, 20);
    expect(focused.intensityLabel, 'Focused');
  });

  testWidgets('OnboardingScreen renders N5 level and 5/10/15 min goals', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          locale: const Locale('en'),
          supportedLocales: const [Locale('my'), Locale('en')],
          localizationsDelegates: const [
            AppLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const OnboardingScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Exam date'), findsOneWidget);
    expect(find.text('5 min'), findsOneWidget);
    expect(find.text('10 min'), findsOneWidget);
    expect(find.text('15 min'), findsOneWidget);

    await tester.tap(find.text('5 min'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('PracticeHubScreen shows exam countdown when exam date is set', (
    tester,
  ) async {
    final targetDate = DateTime.now().add(const Duration(days: 30));
    final expectedDays = daysUntilExam(targetDate, DateTime.now());
    SharedPreferences.setMockInitialValues({
      'onboarding_completed': true,
      'exam_date_iso': AppDatabase.formatDateKey(targetDate),
      'daily_goal_minutes': 15,
    });
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          locale: const Locale('en'),
          supportedLocales: const [Locale('my'), Locale('en')],
          localizationsDelegates: const [
            AppLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const PracticeHubScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('$expectedDays days left'), findsOneWidget);
    expect(find.text('$expectedDays days left until JLPT N5'), findsNothing);
  });
}
