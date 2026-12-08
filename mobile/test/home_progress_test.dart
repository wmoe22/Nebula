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
import 'package:jlpt_n5_mobile/features/home/progress_repository.dart';

void main() {
  test('computeStreak counts consecutive days ending today or yesterday', () {
    final today = DateTime(2026, 11, 26);

    expect(computeStreak({'2026-11-26', '2026-11-25', '2026-11-24'}, today), 3);
    expect(computeStreak({'2026-11-25', '2026-11-24'}, today), 2);
    expect(computeStreak({'2026-11-23', '2026-11-22'}, today), 0);
  });

  test(
    'AppDatabase records lesson completions and aggregates daily XP',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final day1 = DateTime(2026, 11, 25, 10, 0);
      final day2 = DateTime(2026, 11, 26, 9, 0);

      await db.recordLessonCompletion(
        resultId: 'r1',
        lessonId: 'l1',
        xp: 50,
        accuracy: 80,
        minutesSpent: 5,
        now: day1,
      );
      await db.recordLessonCompletion(
        resultId: 'r2',
        lessonId: 'l1',
        xp: 70,
        accuracy: 100,
        minutesSpent: 6,
        now: day2,
      );

      final best = await db.getBestAccuracyByLesson();
      final totalXp = await db.getTotalXp();
      final activities = await db.getAllDailyActivity();

      expect(best['l1'], 100);
      expect(totalXp, 120);
      expect(activities.length, 2);
    },
  );

  testWidgets(
    'PracticeHubScreen renders predicted N5 score, custom practice builder, and streak strip',
    (tester) async {
      SharedPreferences.setMockInitialValues({'daily_goal_minutes': 10});
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      await db.recordLessonCompletion(
        resultId: 'r1',
        lessonId: 'l1',
        xp: 60,
        accuracy: 90,
        minutesSpent: 5,
      );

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

      expect(find.text('/ 180'), findsOneWidget);
      expect(find.text('FOCUS'), findsOneWidget);
      expect(find.textContaining('day streak'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Start practice'), 200);
      expect(find.text('Start practice'), findsOneWidget);
    },
  );
}
