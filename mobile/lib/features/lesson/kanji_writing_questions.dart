import '../content/content_models.dart';

const _characters = [
  (kanji: '一', reading: 'いち', meaning: 'one'),
  (kanji: '水', reading: 'みず', meaning: 'water'),
  (kanji: '山', reading: 'やま', meaning: 'mountain'),
  (kanji: '川', reading: 'かわ', meaning: 'river'),
  (kanji: '木', reading: 'き', meaning: 'tree'),
  (kanji: '雨', reading: 'あめ', meaning: 'rain'),
  (kanji: '手', reading: 'て', meaning: 'hand'),
  (kanji: '牛', reading: 'うし', meaning: 'cow'),
  (kanji: '母', reading: 'はは', meaning: 'mother'),
  (kanji: '父', reading: 'ちち', meaning: 'father'),
  (kanji: '上', reading: 'うえ', meaning: 'above'),
  (kanji: '中', reading: 'なか', meaning: 'inside'),
  (kanji: '下', reading: 'した', meaning: 'below'),
  (kanji: '口', reading: 'くち', meaning: 'mouth'),
  (kanji: '日', reading: 'ひ', meaning: 'sun'),
];

List<QuestionItem> kanjiWritingQuestions(int count) {
  final characters = [..._characters]..shuffle();
  return [
    for (final (index, character) in characters.take(count).indexed)
      QuestionItem(
        id: 'kanji-writing-${character.kanji}',
        lessonId: 'kanji_writing',
        sortOrder: index + 1,
        type: ExerciseType.kanjiDraw,
        skill: SkillType.vocab,
        grammarTag: 'kanji_writing',
        promptJa: '${character.reading} · ${character.meaning}',
        promptMy: 'Write the kanji by hand. Use Hint to see its shape.',
        options: const [],
        correctAnswer: character.kanji,
        explanationMy: '',
        explanationEn:
            '${character.kanji} (${character.reading}) means ${character.meaning}.',
      ),
  ];
}
