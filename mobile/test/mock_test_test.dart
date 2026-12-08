import 'package:drift/native.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';

import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/content/content_models.dart';
import 'package:jlpt_n5_mobile/features/mock_test/mock_test_screen.dart';
import 'package:jlpt_n5_mobile/features/mock_test/mock_test_service.dart';

void main() {
  test(
    'sampleLocalMockQuestions balances skills and scoreLocalMockTest scores',
    () {
      const pool = [
        QuestionItem(
          id: 'q1',
          lessonId: 'l1',
          sortOrder: 1,
          type: ExerciseType.multipleChoice,
          skill: SkillType.vocab,
          grammarTag: 'g1',
          promptJa: 'おはよう',
          promptMy: 'vocab',
          options: ['A', 'B'],
          correctAnswer: 'A',
          explanationMy: 'exp',
        ),
        QuestionItem(
          id: 'q2',
          lessonId: 'l1',
          sortOrder: 2,
          type: ExerciseType.fillInBlank,
          skill: SkillType.grammar,
          grammarTag: 'g2',
          promptJa: 'わたし ___',
          promptMy: 'grammar',
          options: ['は', 'を'],
          correctAnswer: 'は',
          explanationMy: 'exp',
        ),
      ];

      final sampled = sampleLocalMockQuestions(pool, limit: 2);
      expect(sampled.length, 2);

      final result = scoreLocalMockTest(sampled, {'q1': 'A', 'q2': 'を'});
      expect(result.score, 1);
      expect(result.total, 2);
      expect(result.breakdown[SkillType.vocab]!.correct, 1);
      expect(result.breakdown[SkillType.grammar]!.correct, 0);
    },
  );

  testWidgets('MockTestScreen runs timed test and displays skill breakdown', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    const session = MockTestSessionData(
      id: null,
      durationSeconds: 120,
      isRemote: false,
      questions: [
        QuestionItem(
          id: 'q1',
          lessonId: 'l1',
          sortOrder: 1,
          type: ExerciseType.multipleChoice,
          skill: SkillType.vocab,
          grammarTag: 'g1',
          promptJa: 'おはよう',
          promptMy: 'Meaning',
          options: ['Good morning', 'Good night'],
          correctAnswer: 'Good morning',
          explanationMy: 'exp',
        ),
      ],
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
          home: const MockTestScreen(initialSession: session),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Start test'), findsOneWidget);
    await tester.tap(find.text('Start test'));
    await tester.pump();

    expect(find.text('02:00'), findsOneWidget);
    await tester.tap(find.text('Good morning'));
    await tester.pump();

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Result'), findsOneWidget);
    expect(find.text('180 / 180'), findsOneWidget);
    expect(find.textContaining('1 / 1'), findsWidgets);
  });

  test('sampleLocalMockQuestions orders questions by N5Section', () {
    const pool = [
      QuestionItem(
        id: 'q_listen',
        lessonId: 'l1',
        sortOrder: 1,
        type: ExerciseType.listening,
        skill: SkillType.listening,
        grammarTag: 'l1',
        promptJa: 'きいて',
        promptMy: 'listen',
        options: ['A', 'B'],
        correctAnswer: 'A',
        explanationMy: 'exp_l',
      ),
      QuestionItem(
        id: 'q_read',
        lessonId: 'l1',
        sortOrder: 2,
        type: ExerciseType.multipleChoice,
        skill: SkillType.reading,
        grammarTag: 'r1',
        promptJa: 'よんで',
        promptMy: 'read',
        options: ['A', 'B'],
        correctAnswer: 'A',
        explanationMy: 'exp_r',
      ),
      QuestionItem(
        id: 'q_gram',
        lessonId: 'l1',
        sortOrder: 3,
        type: ExerciseType.fillInBlank,
        skill: SkillType.grammar,
        grammarTag: 'g1',
        promptJa: 'わたし ___',
        promptMy: 'grammar',
        options: ['は', 'を'],
        correctAnswer: 'は',
        explanationMy: 'exp_g',
      ),
      QuestionItem(
        id: 'q_vocab',
        lessonId: 'l1',
        sortOrder: 4,
        type: ExerciseType.multipleChoice,
        skill: SkillType.vocab,
        grammarTag: 'v1',
        promptJa: 'おはよう',
        promptMy: 'vocab',
        options: ['A', 'B'],
        correctAnswer: 'A',
        explanationMy: 'exp_v',
      ),
    ];

    final sampled = sampleLocalMockQuestions(pool, limit: 4);
    expect(sampled.map((q) => N5Section.fromSkill(q.skill)).toList(), [
      N5Section.vocabulary,
      N5Section.grammarReading,
      N5Section.grammarReading,
      N5Section.listening,
    ]);
  });

  test(
    'scoreLocalMockTest populates reviews, missedReviews, explanationMy, and sectionBreakdown',
    () {
      const questions = [
        QuestionItem(
          id: 'q_v',
          lessonId: 'l1',
          sortOrder: 1,
          type: ExerciseType.multipleChoice,
          skill: SkillType.vocab,
          grammarTag: 'v1',
          promptJa: 'おはよう',
          promptMy: 'vocab',
          options: ['A', 'B'],
          correctAnswer: 'A',
          explanationMy: 'vocab exp',
        ),
        QuestionItem(
          id: 'q_g',
          lessonId: 'l1',
          sortOrder: 2,
          type: ExerciseType.fillInBlank,
          skill: SkillType.grammar,
          grammarTag: 'g1',
          promptJa: 'わたし ___ がくせいです',
          promptMy: 'grammar',
          options: ['は', 'を'],
          correctAnswer: 'は',
          explanationMy: 'は သည် subject marker ဖြစ်သည်။',
        ),
        QuestionItem(
          id: 'q_l',
          lessonId: 'l1',
          sortOrder: 3,
          type: ExerciseType.listening,
          skill: SkillType.listening,
          grammarTag: 'l1',
          promptJa: 'きいて',
          promptMy: 'listen',
          options: ['X', 'Y'],
          correctAnswer: 'X',
          explanationMy: 'listen exp',
        ),
      ];

      final result = scoreLocalMockTest(questions, {
        'q_v': 'A',
        'q_g': 'を',
        'q_l': 'X',
      });

      expect(result.reviews.length, 3);
      expect(result.missedReviews.length, 1);
      final missed = result.missedReviews.first;
      expect(missed.question.id, 'q_g');
      expect(missed.userAnswer, 'を');
      expect(missed.correctAnswer, 'は');
      expect(missed.explanationMy, 'は သည် subject marker ဖြစ်သည်။');

      expect(result.sectionBreakdown[N5Section.vocabulary]!.correct, 1);
      expect(result.sectionBreakdown[N5Section.vocabulary]!.total, 1);
      expect(result.sectionBreakdown[N5Section.grammarReading]!.correct, 0);
      expect(result.sectionBreakdown[N5Section.grammarReading]!.total, 1);
      expect(result.sectionBreakdown[N5Section.listening]!.correct, 1);
      expect(result.sectionBreakdown[N5Section.listening]!.total, 1);
    },
  );

  test(
    'MockTestRepository.submit records missed questions into AppDatabase',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      const q1 = QuestionItem(
        id: 'q1',
        lessonId: 'l1',
        sortOrder: 1,
        type: ExerciseType.multipleChoice,
        skill: SkillType.vocab,
        grammarTag: 'v1',
        promptJa: 'おはよう',
        promptMy: 'Meaning',
        options: ['Good morning', 'Good night'],
        correctAnswer: 'Good morning',
        explanationMy: 'おはよう သည် မင်္ဂလာနံနက်ခင်း ဖြစ်သည်။',
      );
      const q2 = QuestionItem(
        id: 'q2',
        lessonId: 'l1',
        sortOrder: 2,
        type: ExerciseType.fillInBlank,
        skill: SkillType.grammar,
        grammarTag: 'g1',
        promptJa: 'わたし ___ がくせいです',
        promptMy: 'Fill particle',
        options: ['は', 'を'],
        correctAnswer: 'は',
        explanationMy: 'は သည် subject marker ဖြစ်သည်။',
      );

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
              questions: [q1, q2],
            ),
          ],
        ),
      );

      final repo = MockTestRepository(db: db);
      const session = MockTestSessionData(
        id: null,
        durationSeconds: 120,
        questions: [q1, q2],
        isRemote: false,
      );

      await repo.submit(session, {'q1': 'Good morning', 'q2': 'を'});

      final mistakes = await db.getTrackedMistakes();
      expect(mistakes.map((m) => m.question.id).toList(), ['q2']);
    },
  );

  testWidgets(
    'MockTestScreen displays missedReviews and Burmese explanation when answered wrong',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      const explanationMy = 'おはよう သည် မင်္ဂလာနံနက်ခင်း ဖြစ်သည်။';
      const session = MockTestSessionData(
        id: null,
        durationSeconds: 120,
        isRemote: false,
        questions: [
          QuestionItem(
            id: 'q1',
            lessonId: 'l1',
            sortOrder: 1,
            type: ExerciseType.multipleChoice,
            skill: SkillType.vocab,
            grammarTag: 'g1',
            promptJa: 'おはよう',
            promptMy: 'Meaning',
            options: ['Good morning', 'Good night'],
            correctAnswer: 'Good morning',
            explanationMy: explanationMy,
          ),
        ],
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
            home: const MockTestScreen(initialSession: session),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Start test'));
      await tester.pump();

      await tester.tap(find.text('Good night'));
      await tester.pump();

      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(find.text('Missed'), 200);
      expect(find.text('Missed'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Why: $explanationMy'), 200);
      expect(find.text('Your answer: Good night'), findsOneWidget);
      expect(find.text('Answer: Good morning'), findsOneWidget);
      expect(find.text('Why: $explanationMy'), findsOneWidget);
    },
  );

  testWidgets(
    'MockTestScreen supports flag toggle and Question Navigator sheet jump',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      const session = MockTestSessionData(
        id: null,
        durationSeconds: 120,
        isRemote: false,
        questions: [
          QuestionItem(
            id: 'q1',
            lessonId: 'l1',
            sortOrder: 1,
            type: ExerciseType.multipleChoice,
            skill: SkillType.vocab,
            grammarTag: 'g1',
            promptJa: 'おはよう',
            promptMy: 'Meaning 1',
            options: ['Good morning', 'Good night'],
            correctAnswer: 'Good morning',
            explanationMy: 'exp1',
          ),
          QuestionItem(
            id: 'q2',
            lessonId: 'l1',
            sortOrder: 2,
            type: ExerciseType.fillInBlank,
            skill: SkillType.grammar,
            grammarTag: 'g2',
            promptJa: 'わたし ___ がくせいです',
            promptMy: 'Meaning 2',
            options: ['は', 'を'],
            correctAnswer: 'は',
            explanationMy: 'exp2',
          ),
        ],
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
            home: const MockTestScreen(initialSession: session),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Start test'));
      await tester.pump();

      expect(find.text('1 / 2'), findsOneWidget);
      expect(find.text('おはよう'), findsOneWidget);

      expect(find.byIcon(CupertinoIcons.flag), findsOneWidget);
      expect(
        find.byIcon(CupertinoIcons.exclamationmark_bubble),
        findsOneWidget,
      );
      await tester.tap(find.byIcon(CupertinoIcons.flag).first);
      await tester.pump();
      expect(find.byIcon(CupertinoIcons.flag_fill), findsOneWidget);

      await tester.tap(find.byIcon(CupertinoIcons.square_grid_2x2));
      await tester.pumpAndSettle();

      expect(find.text('Questions'), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(DraggableScrollableSheet),
          matching: find.text('2'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('2 / 2'), findsOneWidget);
      expect(find.text('わたし ___ がくせいです'), findsOneWidget);
    },
  );
}
