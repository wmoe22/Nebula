import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/content/content_models.dart';
import 'package:jlpt_n5_mobile/features/lesson/kanji_matcher.dart';
import 'package:jlpt_n5_mobile/features/lesson/lesson_screen.dart';
import 'package:jlpt_n5_mobile/features/lesson/practice_pacing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Existing question caches support English explanations and concepts',
    () async {
      final db = AppDatabase(
        NativeDatabase.memory(
          setup: (database) {
            database.execute('''
            CREATE TABLE cached_questions (
              id TEXT PRIMARY KEY, lesson_id TEXT NOT NULL,
              sort_order INTEGER NOT NULL, type TEXT NOT NULL, skill TEXT NOT NULL,
              grammar_tag TEXT NOT NULL, prompt_ja TEXT NOT NULL,
              prompt_my TEXT NOT NULL, options_json TEXT NOT NULL,
              correct_answer TEXT NOT NULL, explanation_my TEXT NOT NULL,
              audio_url TEXT, local_audio_path TEXT
            );
            INSERT INTO cached_questions VALUES (
              'q1', 'l1', 1, 'multiple_choice', 'vocab', 'Kanji Reading',
              '川', '', '["かわ", "かあ"]', 'かわ', '', null, null
            );
            PRAGMA user_version = 4;
          ''');
          },
        ),
      );
      addTearDown(db.close);

      final oldQuestion = (await db.getAllCachedQuestions()).single;
      expect(oldQuestion.correctAnswer, 'かわ');
      expect(oldQuestion.conceptId, isNull);
      expect(oldQuestion.explanationEn, isNull);
      await db.upsertCachedQuestion(
        oldQuestion.withAnswer(
          oldQuestion.correctAnswer,
          oldQuestion.explanationMy,
          englishExplanation: '川 (かわ) means river.',
        ),
      );
      expect(
        (await db.getAllCachedQuestions()).single.explanationEn,
        '川 (かわ) means river.',
      );
    },
  );

  for (final timed in [false, true]) {
    testWidgets(
      '${timed ? 'Timed' : 'Self-paced'} practice reports answering time',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        var now = DateTime(2026, 12, 8);
        final questions = [
          for (var number = 1; number <= 2; number++)
            QuestionItem(
              id: 'pacing-$number',
              lessonId: 'pacing',
              sortOrder: number,
              type: ExerciseType.multipleChoice,
              skill: SkillType.vocab,
              grammarTag: 'reading',
              promptJa: 'Question $number',
              promptMy: '',
              options: const ['Choice A', 'Choice B'],
              correctAnswer: 'Choice A',
              explanationMy: '',
              explanationEn: 'Choice A is the reading used here.',
            ),
        ];
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWithValue(db),
              practiceClockProvider.overrideWithValue(() => now),
            ],
            child: MaterialApp(
              theme: AppTheme.light(useGoogleFonts: false),
              locale: const Locale('en'),
              supportedLocales: const [Locale('en')],
              localizationsDelegates: const [
                AppLocalizationsDelegate(),
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: LessonScreen(
                lessonId: 'pacing',
                initialQuestions: questions,
                timeLimitSeconds: timed ? 60 : null,
                trackPacing: true,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        now = now.add(const Duration(seconds: 37));
        await tester.tap(find.text('Choice A'));
        await tester.pump();
        await tester.tap(find.text('Check'));
        await tester.pumpAndSettle();
        expect(find.text('Choice A is the reading used here.'), findsOneWidget);
        if (timed) expect(find.text('Paused'), findsOneWidget);

        now = now.add(const Duration(seconds: 90));
        await tester.pump(const Duration(seconds: 1));
        final next = find.widgetWithText(ElevatedButton, 'Continue');
        await tester.tap(next);
        await tester.pumpAndSettle();
        expect(find.text('Question 2'), findsOneWidget);

        now = now.add(const Duration(seconds: 8));
        await tester.tap(find.text('Choice A'));
        await tester.pump();
        await tester.tap(find.text('Check'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Finish'));
        await tester.pumpAndSettle();
        expect(find.text('45s answering'), findsOneWidget);
        expect(
          find.text('1 correct within target · 1 over target'),
          findsOneWidget,
        );
        expect(
          find.text('37s · 30s practice target · Over target'),
          findsOneWidget,
        );
        expect(find.text('8s · 30s practice target'), findsOneWidget);
      },
    );
  }

  test(
    'Kanji matcher recognizes a handwritten 一 with the bundled font',
    () async {
      final font = FontLoader('NotoJapanese')
        ..addFont(rootBundle.load('assets/fonts/NotoSansCJKJP-Practice.otf'));
      await font.load();

      final horizontal = await KanjiMatcher.evaluate(
        targetKanji: '一',
        strokes: const [
          [Offset(45, 110), Offset(175, 110)],
        ],
        canvasSize: const Size(220, 220),
      );
      final vertical = await KanjiMatcher.evaluate(
        targetKanji: '一',
        strokes: const [
          [Offset(110, 45), Offset(110, 175)],
        ],
        canvasSize: const Size(220, 220),
      );

      expect(horizontal.isMatch, isTrue);
      expect(vertical.isMatch, isFalse);
    },
  );

  test('AppDatabase saves and reads unit packs offline', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    const pack = UnitPack(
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
              promptJa: 'おはよう',
              promptMy: 'အဓိပ္ပာယ်ရွေးပါ',
              options: ['မင်္ဂလာနံနက်ခင်းပါ', 'ကျေးဇူးတင်ပါတယ်'],
              correctAnswer: 'မင်္ဂလာနံနက်ခင်းပါ',
              explanationMy: 'おはよう သည် နံနက်ခင်းနှုတ်ဆက်စကားဖြစ်သည်။',
            ),
          ],
        ),
      ],
    );

    await db.saveUnitPack(pack);

    final units = await db.getCachedUnits();
    final lessons = await db.getCachedLessonsForUnit('u1');
    final questions = await db.getCachedQuestionsForLesson('l1');

    expect(units.length, 1);
    expect(units.first.version, 1);
    expect(lessons.length, 1);
    expect(questions.length, 1);
    expect(questions.first.correctAnswer, 'မင်္ဂလာနံနက်ခင်းပါ');
  });

  testWidgets(
    'LessonScreen handles all 4 exercise types and Burmese feedback',
    (tester) async {
      const sampleQuestions = [
        QuestionItem(
          id: 'q1',
          lessonId: 'l1',
          sortOrder: 1,
          type: ExerciseType.multipleChoice,
          skill: SkillType.vocab,
          grammarTag: 'greeting',
          promptJa: 'おはよう',
          promptMy: 'အဓိပ္ပာယ်ရွေးပါ',
          options: ['မင်္ဂလာနံနက်ခင်းပါ', 'တောင်းပန်ပါတယ်'],
          correctAnswer: 'မင်္ဂလာနံနက်ခင်းပါ',
          explanationMy: 'おはよう သည် နံနက်ခင်းနှုတ်ဆက်စကားဖြစ်သည်။',
        ),
        QuestionItem(
          id: 'q2',
          lessonId: 'l1',
          sortOrder: 2,
          type: ExerciseType.fillInBlank,
          skill: SkillType.grammar,
          grammarTag: 'desu',
          promptJa: 'がくせい ___。',
          promptMy: 'ကွက်လပ်ဖြည့်ပါ',
          options: ['です', 'か'],
          correctAnswer: 'です',
          explanationMy: 'နာမ်နောက်တွင် です ထည့်ရမည်။',
        ),
        QuestionItem(
          id: 'q3',
          lessonId: 'l1',
          sortOrder: 3,
          type: ExerciseType.sentenceReorder,
          skill: SkillType.grammar,
          grammarTag: 'wa',
          promptJa: '順番に並べてください',
          promptMy: 'စကားလုံးစီပါ',
          options: ['わたし', 'は', 'です'],
          correctAnswer: 'わたし は です',
          explanationMy: 'わたし は です ဟု စီရမည်။',
        ),
        QuestionItem(
          id: 'q4',
          lessonId: 'l1',
          sortOrder: 4,
          type: ExerciseType.listening,
          skill: SkillType.listening,
          grammarTag: 'greeting',
          promptJa: '音声を聞いてください',
          promptMy: 'အသံနားထောင်ပါ',
          options: ['こんばんは', 'おはよう'],
          correctAnswer: 'こんばんは',
          explanationMy: 'こんばんは သည် ညနေခင်းနှုတ်ဆက်စကားဖြစ်သည်။',
        ),
      ];

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.light(useGoogleFonts: false),
            locale: const Locale('my'),
            supportedLocales: const [Locale('my'), Locale('en')],
            localizationsDelegates: const [
              AppLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const LessonScreen(
              lessonId: 'l1',
              initialQuestions: sampleQuestions,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Q1: wrong answer shows Burmese explanation
      await tester.tap(find.text('တောင်းပန်ပါတယ်'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('စစ်မည်'));
      await tester.pumpAndSettle();
      expect(find.text('မမှန်ပါ'), findsOneWidget);
      expect(
        find.text('おはよう သည် နံနက်ခင်းနှုတ်ဆက်စကားဖြစ်သည်။'),
        findsOneWidget,
      );

      await tester.tap(find.text('ဆက်မည်'));
      await tester.pumpAndSettle();

      // Q2: fill in blank correct
      await tester.tap(find.text('です'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('စစ်မည်'));
      await tester.pumpAndSettle();
      expect(find.text('မှန်သည်'), findsOneWidget);

      await tester.tap(find.text('ဆက်မည်'));
      await tester.pumpAndSettle();

      // Q3: sentence reorder
      await tester.tap(find.text('わたし'));
      await tester.tap(find.text('は'));
      await tester.tap(find.text('です'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('စစ်မည်'));
      await tester.pumpAndSettle();
      expect(find.text('မှန်သည်'), findsOneWidget);

      await tester.tap(find.text('ဆက်မည်'));
      await tester.pumpAndSettle();

      // Q4: listening exercise renders play button and options
      expect(find.text('ဖွင့်မည်'), findsOneWidget);
      await tester.tap(find.text('こんばんは'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('စစ်မည်'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ပြီးမည်'));
      await tester.pumpAndSettle();

      expect(find.text('ပြီးပါပြီ'), findsOneWidget);
      expect(find.text('75%'), findsOneWidget);
    },
  );

  test(
    'KanjiMatcher.evaluateStrokeGrid matches overlapping grid and rejects mismatch',
    () {
      const size = 16;
      final target = List<bool>.filled(size * size, false);
      final goodUser = List<bool>.filled(size * size, false);
      final badUser = List<bool>.filled(size * size, false);

      for (var y = 4; y <= 12; y++) {
        target[y * size + 8] = true;
        goodUser[y * size + 9] = true;
        badUser[y * size + 1] = true;
      }

      final pass = KanjiMatcher.evaluateStrokeGrid(
        targetMask: target,
        userMask: goodUser,
        size: size,
      );
      expect(pass.isMatch, isTrue);

      final fail = KanjiMatcher.evaluateStrokeGrid(
        targetMask: target,
        userMask: badUser,
        size: size,
      );
      expect(fail.isMatch, isFalse);
    },
  );
}
