import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/content/content_models.dart';
import 'package:jlpt_n5_mobile/features/lesson/kanji_matcher.dart';
import 'package:jlpt_n5_mobile/features/lesson/lesson_screen.dart';

void main() {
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
