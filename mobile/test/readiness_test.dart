import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/content/content_models.dart';
import 'package:jlpt_n5_mobile/features/home/practice_hub_screen.dart';
import 'package:jlpt_n5_mobile/features/progress/readiness_repository.dart';

void main() {
  test(
    'computeLocalReadiness calculates per-skill and overall percentages',
    () {
      final now = DateTime.utc(2026, 11, 26);
      final summary = computeLocalReadiness([
        LocalQuestionAttempt(
          id: '1',
          questionId: 'q1',
          skill: 'vocab',
          correct: true,
          attemptedAt: now,
          nextReviewAt: null,
          reviewStage: 3,
          synced: false,
        ),
        LocalQuestionAttempt(
          id: '2',
          questionId: 'q2',
          skill: 'vocab',
          correct: true,
          attemptedAt: now,
          nextReviewAt: null,
          reviewStage: 3,
          synced: false,
        ),
        LocalQuestionAttempt(
          id: '3',
          questionId: 'q3',
          skill: 'grammar',
          correct: false,
          attemptedAt: now,
          nextReviewAt: now.add(const Duration(days: 1)),
          reviewStage: 0,
          synced: false,
        ),
        LocalQuestionAttempt(
          id: '4',
          questionId: 'q4',
          skill: 'grammar',
          correct: true,
          attemptedAt: now,
          nextReviewAt: null,
          reviewStage: 3,
          synced: false,
        ),
      ]);

      expect(summary.overallPercent, 75);
      expect(
        summary.skills
            .firstWhere((s) => s.skill.wireValue == 'vocab')
            .accuracyPercent,
        100,
      );
      expect(
        summary.skills
            .firstWhere((s) => s.skill.wireValue == 'grammar')
            .accuracyPercent,
        50,
      );
    },
  );

  test(
    'ReadinessSummary computes isPassing, pointsToPass, weakSkills, and primaryWeakSkill',
    () {
      const failing = ReadinessSummary(
        overallPercent: 55,
        skills: [
          SkillReadiness(
            skill: SkillType.vocab,
            accuracyPercent: 80,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.grammar,
            accuracyPercent: 30,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.reading,
            accuracyPercent: 50,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.listening,
            accuracyPercent: 60,
            attempts: 5,
          ),
        ],
      );

      expect(failing.isPassing, isFalse);
      expect(failing.pointsToPass, 5);
      expect(failing.weakSkills.map((s) => s.skill).toList(), [
        SkillType.grammar,
        SkillType.reading,
      ]);
      expect(failing.primaryWeakSkill, SkillType.grammar);

      const passing = ReadinessSummary(
        overallPercent: 75,
        skills: [
          SkillReadiness(
            skill: SkillType.vocab,
            accuracyPercent: 100,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.grammar,
            accuracyPercent: 60,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.reading,
            accuracyPercent: 70,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.listening,
            accuracyPercent: 70,
            attempts: 5,
          ),
        ],
      );

      expect(passing.isPassing, isTrue);
      expect(passing.pointsToPass, 0);
      expect(passing.weakSkills.map((s) => s.skill).toList(), [
        SkillType.grammar,
      ]);
      expect(passing.primaryWeakSkill, SkillType.grammar);
    },
  );

  test('ReadinessSummary.predictedN5Score scales overallPercent to 180', () {
    const mid = ReadinessSummary(overallPercent: 50, skills: []);
    const zero = ReadinessSummary(overallPercent: 0, skills: []);
    const full = ReadinessSummary(overallPercent: 100, skills: []);

    expect(mid.predictedN5Score, 90);
    expect(zero.predictedN5Score, 0);
    expect(full.predictedN5Score, 180);
  });

  test(
    'ReadinessSummary.topFocusArea returns weak skill insight or grammar default',
    () {
      const empty = ReadinessSummary(overallPercent: 0, skills: []);
      expect(empty.topFocusArea.skill, SkillType.grammar);
      expect(empty.topFocusArea.topicTitleEn, 'Particles');
      expect(
        empty.topFocusArea.insightEn,
        'Appears often in N5 Section 2 & sentence building',
      );

      const listeningWeak = ReadinessSummary(
        overallPercent: 70,
        skills: [
          SkillReadiness(
            skill: SkillType.vocab,
            accuracyPercent: 90,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.grammar,
            accuracyPercent: 85,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.reading,
            accuracyPercent: 80,
            attempts: 5,
          ),
          SkillReadiness(
            skill: SkillType.listening,
            accuracyPercent: 40,
            attempts: 5,
          ),
        ],
      );
      expect(listeningWeak.topFocusArea.skill, SkillType.listening);
      expect(listeningWeak.topFocusArea.accuracyPercent, 40);
      expect(
        listeningWeak.topFocusArea.insightEn,
        'Separate Section 3 passing score required',
      );
    },
  );

  testWidgets('Practice progress shows accuracy for each skill when opened', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await db.recordQuestionAttempt(
      attemptId: 'a1',
      questionId: 'q1',
      skill: 'vocab',
      correct: true,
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

    final progress = find.text('Recent progress');
    await tester.scrollUntilVisible(progress, 200);
    await tester.tap(progress);
    await tester.pumpAndSettle();
    expect(find.text('100%'), findsWidgets);
    expect(find.text('Vocab'), findsWidgets);
    expect(find.text('Grammar'), findsWidgets);
    expect(find.text('Reading'), findsWidgets);
    expect(find.text('Listen'), findsWidgets);
  });
}
