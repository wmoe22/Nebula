import 'package:flutter_test/flutter_test.dart';

import 'package:jlpt_n5_mobile/features/content/content_models.dart';
import 'package:jlpt_n5_mobile/features/question_bank/question_bank_repository.dart';

List<QuestionItem> _sampleQuestions() {
  return const [
    QuestionItem(
      id: 'q1',
      lessonId: 'l1',
      sortOrder: 1,
      type: ExerciseType.multipleChoice,
      skill: SkillType.grammar,
      grammarTag: 'particle_wa',
      promptJa: 'わたし___がくせいです。',
      promptMy: 'ကွက်လပ်ဖြည့်ပါ',
      options: ['は', 'を', 'に', 'で'],
      correctAnswer: 'は',
      explanationMy: 'は သည် ကတ္တားညွှန်း ဖြစ်သည်။',
    ),
    QuestionItem(
      id: 'q2',
      lessonId: 'l1',
      sortOrder: 2,
      type: ExerciseType.fillInBlank,
      skill: SkillType.grammar,
      grammarTag: 'particle_wo',
      promptJa: 'みず___のみます。',
      promptMy: 'ကွက်လပ်ဖြည့်ပါ',
      options: ['は', 'を', 'に', 'で'],
      correctAnswer: 'を',
      explanationMy: 'を သည် ကံပုဒ်ညွှန်း ဖြစ်သည်။',
    ),
    QuestionItem(
      id: 'q3',
      lessonId: 'l1',
      sortOrder: 3,
      type: ExerciseType.multipleChoice,
      skill: SkillType.grammar,
      grammarTag: 'particle_wa',
      promptJa: 'きょう___あついです。',
      promptMy: 'ကွက်လပ်ဖြည့်ပါ',
      options: ['は', 'が', 'も', 'へ'],
      correctAnswer: 'は',
      explanationMy: 'は ကို ခေါင်းစဉ်ပြရာတွင် သုံးသည်။',
    ),
    QuestionItem(
      id: 'q4',
      lessonId: 'l2',
      sortOrder: 1,
      type: ExerciseType.listening,
      skill: SkillType.vocab,
      grammarTag: '   ',
      promptJa: 'おはよう',
      promptMy: 'နားထောင်ပြီး ရွေးပါ',
      options: ['မင်္ဂလာနံနက်ခင်း', 'မင်္ဂလာညနေခင်း'],
      correctAnswer: 'မင်္ဂလာနံနက်ခင်း',
      explanationMy: 'おはよう ဆိုသည်မှာ မင်္ဂလာနံနက်ခင်း ဖြစ်သည်။',
    ),
  ];
}

void main() {
  test(
    'QuestionBankData computes counts and filters by domain, sub-domain, and type',
    () {
      final data = QuestionBankData(allQuestions: _sampleQuestions());

      expect(subDomainOf(_sampleQuestions()[0]), 'particle_wa');
      expect(subDomainOf(_sampleQuestions()[3]), 'listening');

      expect(data.countByDomain, {
        SkillType.vocab: 1,
        SkillType.grammar: 3,
        SkillType.reading: 0,
        SkillType.listening: 0,
      });

      expect(data.subDomainsFor(SkillType.grammar), [
        'particle_wa',
        'particle_wo',
      ]);
      expect(data.subDomainsFor(null), [
        'particle_wa',
        'listening',
        'particle_wo',
      ]);

      expect(data.filter(domain: SkillType.vocab).map((q) => q.id), ['q4']);
      expect(
        data
            .filter(
              domain: SkillType.grammar,
              subDomain: 'particle_wa',
              exerciseType: ExerciseType.multipleChoice,
            )
            .map((q) => q.id),
        ['q1', 'q3'],
      );
      expect(
        data
            .filter(
              domain: SkillType.grammar,
              exerciseType: ExerciseType.fillInBlank,
            )
            .map((q) => q.id),
        ['q2'],
      );
    },
  );
}
