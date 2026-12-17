import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/content/content_models.dart';
import 'package:jlpt_n5_mobile/features/home/practice_hub_screen.dart';
import 'package:jlpt_n5_mobile/features/home/progress_repository.dart';
import 'package:jlpt_n5_mobile/features/lesson/lesson_screen.dart';
import 'package:jlpt_n5_mobile/features/lesson/widgets/exercise_widgets.dart';
import 'package:jlpt_n5_mobile/features/mock_test/mock_test_service.dart';
import 'package:jlpt_n5_mobile/features/study_guides/study_hub_repository.dart';

class _StudyHubWithVocabLesson extends StudyHubRepository {
  @override
  Future<MiniLessonEntry?> fetchMiniLesson(String conceptId) async {
    if (conceptId != 'vocab_kanji_reading') return null;
    return const MiniLessonEntry(
      conceptId: 'vocab_kanji_reading',
      prerequisiteConcepts: [],
      titleEn: 'Recognize Japanese readings',
      titleMy: '',
      bodyMdEn: 'Use the words around the kanji to choose its reading.',
      bodyMdMy: '',
      examples: [
        {'ja': '川', 'en': 'かわ means river'},
      ],
    );
  }
}

class _DiagnosticRepository extends MockTestRepository {
  _DiagnosticRepository({required super.db});

  String? requestedMode;

  @override
  Future<MockTestSessionData> generate({
    int questionCount = 20,
    int durationSeconds = 900,
    String mode = 'standard',
  }) async {
    requestedMode = mode;
    return MockTestSessionData(
      id: 'diagnostic',
      durationSeconds: durationSeconds,
      isRemote: true,
      mode: mode,
      questions: const [
        QuestionItem(
          id: 'q1',
          lessonId: 'diagnostic',
          sortOrder: 1,
          type: ExerciseType.multipleChoice,
          skill: SkillType.vocab,
          grammarTag: 'greet',
          promptJa: 'おはよう',
          promptMy: '',
          options: ['Good morning', 'Good night'],
          correctAnswer: '',
          explanationMy: '',
        ),
      ],
    );
  }

  @override
  Future<MockTestResultData> submit(
    MockTestSessionData session,
    Map<String, String> answers, {
    Map<String, int> timingsSeconds = const {},
  }) async {
    final correct = answers['q1'] == 'Good morning' ? 1 : 0;
    return MockTestResultData(
      score: correct,
      total: 1,
      breakdown: {
        SkillType.vocab: MockSkillBreakdown(correct: correct, total: 1),
      },
      paywallRequired: true,
    );
  }
}

void main() {
  testWidgets('Free time and Timed control writing and vocab practice', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final vocabulary = List.generate(
      11,
      (index) => QuestionItem(
        id: 'vocab-$index',
        lessonId: 'practice_bank',
        sortOrder: index,
        type: ExerciseType.multipleChoice,
        skill: SkillType.vocab,
        grammarTag: 'Kanji Reading',
        promptJa: 'Vocab question $index',
        promptMy: '',
        options: const ['Right reading', 'Wrong reading'],
        correctAnswer: 'Right reading',
        explanationMy: '',
        conceptId: 'vocab_kanji_reading',
      ),
    );
    await db.cachePracticeQuestions(vocabulary);
    expect(
      (await db.getAllCachedQuestions()).first.conceptId,
      'vocab_kanji_reading',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          studyHubRepositoryProvider.overrideWithValue(
            _StudyHubWithVocabLesson(),
          ),
        ],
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
    expect(find.text('Free time').hitTestable(), findsOneWidget);
    expect(find.text('Timed').hitTestable(), findsOneWidget);
    expect(
      find.text('No time limit. See your pace when you finish.'),
      findsOneWidget,
    );

    final writing = find.text('Kanji writing');
    await tester.scrollUntilVisible(writing, 100);
    await Scrollable.ensureVisible(tester.element(writing), alignment: 0.45);
    await tester.pumpAndSettle();
    await tester.tap(writing);
    await tester.pumpAndSettle();
    expect(find.byType(KanjiDrawExercise), findsOneWidget);
    expect(
      tester.widget<LessonScreen>(find.byType(LessonScreen)).timeLimitSeconds,
      isNull,
    );
    final hint = find.text('Hint');
    await tester.ensureVisible(hint);
    await tester.tap(hint);
    await tester.pumpAndSettle();
    expect(find.text('Hide'), findsOneWidget);
    Navigator.of(tester.element(find.byType(KanjiDrawExercise))).pop();
    await tester.pumpAndSettle();

    final timed = find.text('Timed');
    await tester.scrollUntilVisible(timed, -140);
    await Scrollable.ensureVisible(tester.element(timed), alignment: 0.3);
    await tester.pumpAndSettle();
    await tester.tap(timed);
    await tester.pumpAndSettle();
    expect(
      find.text('The countdown pauses while you review feedback.'),
      findsOneWidget,
    );
    await tester.tap(find.text('5 questions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('10 questions'));
    await tester.pumpAndSettle();
    final vocab = find.text('Vocab practice');
    await tester.ensureVisible(vocab);
    await tester.tap(vocab);
    await tester.pumpAndSettle();
    expect(
      tester.widget<LessonScreen>(find.byType(LessonScreen)).timeLimitSeconds,
      300,
    );
    final prompt = find.textContaining('Vocab question');
    final firstPrompt = tester.widget<Text>(prompt).data;
    await tester.tap(find.text('Wrong reading'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();
    expect(find.text('Paused'), findsOneWidget);
    await tester.tap(find.text('Learn this concept'));
    await tester.pumpAndSettle();
    expect(find.text('Recognize Japanese readings'), findsOneWidget);
    expect(find.textContaining('かわ means river'), findsOneWidget);
    await tester.tap(find.text('Try a new question'));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(prompt).data, isNot(firstPrompt));
    await tester.tap(find.text('Right reading'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();
    expect(find.text('Correct'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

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
    'Free learners can finish the baseline and complete their first review plan',
    (tester) async {
      SharedPreferences.setMockInitialValues({'daily_goal_minutes': 10});
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final diagnostic = _DiagnosticRepository(db: db);

      await db.recordLessonCompletion(
        resultId: 'r1',
        lessonId: 'l1',
        xp: 60,
        accuracy: 90,
        minutesSpent: 5,
      );
      await db.upsertCachedQuestion(
        const QuestionItem(
          id: 'review_question',
          lessonId: 'l1',
          sortOrder: 1,
          type: ExerciseType.multipleChoice,
          skill: SkillType.vocab,
          grammarTag: 'greet',
          promptJa: 'ありがとう',
          promptMy: '',
          options: ['Thank you', 'See you'],
          correctAnswer: 'Thank you',
          explanationMy: '',
        ),
      );
      await db.recordQuestionAttempt(
        attemptId: 'review_attempt',
        questionId: 'review_question',
        skill: 'vocab',
        correct: false,
        now: DateTime.now().toUtc().subtract(const Duration(days: 2)),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            mockTestRepositoryProvider.overrideWithValue(diagnostic),
          ],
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

      expect(find.text('Today’s plan'), findsOneWidget);
      expect(find.text('Take free diagnostic'), findsOneWidget);
      expect(find.textContaining('day streak'), findsOneWidget);

      await tester.tap(find.text('Take free diagnostic'));
      await tester.pumpAndSettle();
      expect(diagnostic.requestedMode, 'diagnostic');
      expect(find.text('Baseline diagnostic'), findsOneWidget);
      await tester.tap(find.text('Start diagnostic'));
      await tester.pump();
      await tester.tap(find.text('Good morning'));
      await tester.pump();
      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();

      expect(find.text('100%'), findsWidgets);
      final openPlan = find.text('Open today’s plan');
      await tester.scrollUntilVisible(openPlan, 100);
      await tester.tap(openPlan);
      await tester.pumpAndSettle();

      expect(find.text('Take free diagnostic'), findsNothing);
      await tester.tap(find.text('Start review'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Thank you'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Check'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Finish'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Home'));
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();

      expect(find.text('Today’s plan complete'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Mixed practice'), 200);
      expect(find.text('Mixed practice'), findsOneWidget);
    },
  );
}
