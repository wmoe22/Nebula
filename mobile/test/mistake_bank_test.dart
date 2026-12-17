import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/content/content_models.dart';
import 'package:jlpt_n5_mobile/features/mistakes/mistake_bank_repository.dart';
import 'package:jlpt_n5_mobile/features/mistakes/mistake_bank_screen.dart';

void main() {
  test('computeNextReview follows 1, 3, 7 day spaced repetition schedule', () {
    final t0 = DateTime.utc(2026, 11, 26, 12);

    final wrong = AppDatabase.computeNextReview(
      correct: false,
      currentStage: 0,
      now: t0,
    );
    expect(wrong.nextStage, 0);
    expect(wrong.nextReviewAt, t0.add(const Duration(days: 1)));

    final review1 = AppDatabase.computeNextReview(
      correct: true,
      currentStage: 0,
      now: t0,
      hadPriorMistake: true,
    );
    expect(review1.nextStage, 1);
    expect(review1.nextReviewAt, t0.add(const Duration(days: 3)));

    final review2 = AppDatabase.computeNextReview(
      correct: true,
      currentStage: 1,
      now: t0,
      hadPriorMistake: true,
    );
    expect(review2.nextStage, 2);
    expect(review2.nextReviewAt, t0.add(const Duration(days: 7)));

    final graduated = AppDatabase.computeNextReview(
      correct: true,
      currentStage: 2,
      now: t0,
      hadPriorMistake: true,
    );
    expect(graduated.nextStage, 3);
    expect(graduated.nextReviewAt, isNull);
  });

  testWidgets('MistakeBankScreen lists due mistakes for review', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await db.saveUnitPack(
      const UnitPack(
        unit: UnitSummary(
          id: 'u1',
          level: 'N5',
          sortOrder: 1,
          titleJa: 'ユニット1',
          titleMy: 'ယူနစ် ၁',
          version: 1,
        ),
        lessons: [
          LessonItem(
            id: 'l1',
            unitId: 'u1',
            sortOrder: 1,
            titleJa: 'あいさつ',
            titleMy: 'နှုတ်ဆက်စကား',
            questions: [
              QuestionItem(
                id: 'q1',
                lessonId: 'l1',
                sortOrder: 1,
                type: ExerciseType.multipleChoice,
                skill: SkillType.vocab,
                grammarTag: 'greeting',
                promptJa: 'すみません',
                promptMy: 'အဓိပ္ပာယ်ရွေးပါ',
                options: ['တောင်းပန်ပါတယ်', 'ကျေးဇူးတင်ပါတယ်'],
                correctAnswer: 'တောင်းပန်ပါတယ်',
                explanationMy: 'すみません သည် တောင်းပန်စကားဖြစ်သည်။',
              ),
            ],
          ),
        ],
      ),
    );

    await db.recordQuestionAttempt(
      attemptId: 'a1',
      questionId: 'q1',
      skill: 'vocab',
      correct: false,
      now: DateTime.now().toUtc().subtract(const Duration(days: 2)),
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
          home: const MistakeBankScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1 due'), findsOneWidget);
    expect(find.text('すみません'), findsOneWidget);
    expect(find.text('Review'), findsOneWidget);
  });

  test(
    'MistakeBankState.dueCountBySkill and dueForSkill filter by SkillType',
    () {
      final dueTime = DateTime.utc(2026, 11, 25);
      final futureTime = DateTime.utc(2026, 12, 10);

      QuestionItem makeQuestion(String id, SkillType skill) => QuestionItem(
        id: id,
        lessonId: 'l1',
        sortOrder: 1,
        type: ExerciseType.multipleChoice,
        skill: skill,
        grammarTag: 'tag',
        promptJa: 'prompt_$id',
        promptMy: 'my_$id',
        options: const ['A', 'B'],
        correctAnswer: 'A',
        explanationMy: 'exp_$id',
      );

      final state = MistakeBankState(
        dueItems: [
          MistakeEntry(
            question: makeQuestion('v1', SkillType.vocab),
            nextReviewAt: dueTime,
            stage: 0,
          ),
          MistakeEntry(
            question: makeQuestion('v2', SkillType.vocab),
            nextReviewAt: dueTime,
            stage: 1,
          ),
          MistakeEntry(
            question: makeQuestion('g1', SkillType.grammar),
            nextReviewAt: dueTime,
            stage: 0,
          ),
          MistakeEntry(
            question: makeQuestion('r1', SkillType.reading),
            nextReviewAt: dueTime,
            stage: 0,
          ),
        ],
        upcomingItems: [
          MistakeEntry(
            question: makeQuestion('l1', SkillType.listening),
            nextReviewAt: futureTime,
            stage: 1,
          ),
        ],
      );

      expect(state.dueCountBySkill, {
        SkillType.vocab: 2,
        SkillType.grammar: 1,
        SkillType.reading: 1,
        SkillType.listening: 0,
      });
      expect(state.dueForSkill(null).length, 4);
      expect(
        state.dueForSkill(SkillType.vocab).map((e) => e.question.id).toList(),
        ['v1', 'v2'],
      );
      expect(
        state.dueForSkill(SkillType.grammar).map((e) => e.question.id).toList(),
        ['g1'],
      );
      expect(state.dueForSkill(SkillType.listening), isEmpty);
    },
  );

  testWidgets('MistakeBankScreen combines text search with a skill filter', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await db.saveUnitPack(
      const UnitPack(
        unit: UnitSummary(
          id: 'u1',
          level: 'N5',
          sortOrder: 1,
          titleJa: 'ユニット1',
          titleMy: 'ယူနစ် ၁',
          version: 1,
        ),
        lessons: [
          LessonItem(
            id: 'l1',
            unitId: 'u1',
            sortOrder: 1,
            titleJa: 'あいさつ',
            titleMy: 'နှုတ်ဆက်စကား',
            questions: [
              QuestionItem(
                id: 'q1',
                lessonId: 'l1',
                sortOrder: 1,
                type: ExerciseType.multipleChoice,
                skill: SkillType.vocab,
                grammarTag: 'greeting',
                promptJa: 'すみません',
                promptMy: 'အဓိပ္ပာယ်ရွေးပါ',
                options: ['တောင်းပန်ပါတယ်', 'ကျေးဇူးတင်ပါတယ်'],
                correctAnswer: 'တောင်းပန်ပါတယ်',
                explanationMy: 'すみません သည် တောင်းပန်စကားဖြစ်သည်။',
              ),
              QuestionItem(
                id: 'q2',
                lessonId: 'l1',
                sortOrder: 2,
                type: ExerciseType.fillInBlank,
                skill: SkillType.grammar,
                grammarTag: 'particle_wa',
                promptJa: 'わたし ___ がくせいです',
                promptMy: 'အဖြေမှန်ရွေးပါ',
                options: ['は', 'を'],
                correctAnswer: 'は',
                explanationMy: 'は သည် subject marker ဖြစ်သည်။',
              ),
            ],
          ),
        ],
      ),
    );

    final past = DateTime.now().toUtc().subtract(const Duration(days: 2));
    await db.recordQuestionAttempt(
      attemptId: 'a1',
      questionId: 'q1',
      skill: 'vocab',
      correct: false,
      now: past,
    );
    await db.recordQuestionAttempt(
      attemptId: 'a2',
      questionId: 'q2',
      skill: 'grammar',
      correct: false,
      now: past,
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
          home: const MistakeBankScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Search mistakes'), findsOneWidget);
    expect(find.text('2 due'), findsOneWidget);
    expect(find.text('すみません'), findsOneWidget);
    expect(find.text('わたし ___ がくせいです'), findsOneWidget);

    await tester.tap(find.text('Filter'));
    await tester.pumpAndSettle();
    final grammar = find.text('Grammar');
    await tester.ensureVisible(grammar);
    await tester.tap(grammar);
    await tester.tap(find.text('Apply filters'));
    await tester.pumpAndSettle();

    expect(find.text('1 due'), findsOneWidget);
    expect(find.text('わたし ___ がくせいです'), findsOneWidget);
    expect(find.text('すみません'), findsNothing);

    await tester.enterText(find.byType(EditableText), 'すみません');
    await tester.pumpAndSettle();
    expect(find.text('No matching mistakes'), findsOneWidget);
    await tester.tap(find.text('Clear search and filters'));
    await tester.pumpAndSettle();
    expect(find.text('2 due'), findsOneWidget);
  });
}
