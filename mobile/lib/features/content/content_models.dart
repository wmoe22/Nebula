enum ExerciseType {
  multipleChoice('multiple_choice'),
  fillInBlank('fill_in_blank'),
  sentenceReorder('sentence_reorder'),
  listening('listening'),
  kanjiDraw('kanji_draw');

  const ExerciseType(this.wireValue);
  final String wireValue;

  static ExerciseType fromWire(String raw) {
    return ExerciseType.values.firstWhere(
      (e) => e.wireValue == raw,
      orElse: () => ExerciseType.multipleChoice,
    );
  }
}

enum SkillType {
  vocab('vocab'),
  grammar('grammar'),
  reading('reading'),
  listening('listening');

  const SkillType(this.wireValue);
  final String wireValue;

  static SkillType fromWire(String raw) {
    return SkillType.values.firstWhere(
      (e) => e.wireValue == raw,
      orElse: () => SkillType.vocab,
    );
  }
}

enum QuestionDifficulty {
  easy('easy', 'Easy'),
  medium('medium', 'Medium'),
  hard('hard', 'Hard');

  const QuestionDifficulty(this.wireValue, this.label);
  final String wireValue;
  final String label;

  static QuestionDifficulty fromWire(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    return QuestionDifficulty.values.firstWhere(
      (e) => e.wireValue == normalized,
      orElse: () => QuestionDifficulty.medium,
    );
  }
}

enum UnitDownloadStatus {
  notDownloaded,
  updateAvailable,
  downloaded,
  downloading,
}

class UnitSummary {
  const UnitSummary({
    required this.id,
    required this.level,
    required this.sortOrder,
    required this.titleJa,
    required this.titleMy,
    required this.version,
  });

  factory UnitSummary.fromJson(Map<String, dynamic> json) {
    return UnitSummary(
      id: json['id'] as String,
      level: json['level'] as String,
      sortOrder: (json['sort_order'] as num).toInt(),
      titleJa: json['title_ja'] as String,
      titleMy: json['title_my'] as String,
      version: (json['version'] as num).toInt(),
    );
  }

  final String id;
  final String level;
  final int sortOrder;
  final String titleJa;
  final String titleMy;
  final int version;
}

class StudyCardExample {
  const StudyCardExample({required this.ja, required this.my});

  factory StudyCardExample.fromJson(Map<String, dynamic> json) {
    return StudyCardExample(
      ja: json['ja'] as String? ?? '',
      my: json['my'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'ja': ja, 'my': my};

  final String ja;
  final String my;
}

class StudyCardVocabItem {
  const StudyCardVocabItem({
    required this.ja,
    required this.reading,
    required this.my,
  });

  factory StudyCardVocabItem.fromJson(Map<String, dynamic> json) {
    return StudyCardVocabItem(
      ja: json['ja'] as String? ?? '',
      reading: json['reading'] as String? ?? '',
      my: json['my'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'ja': ja, 'reading': reading, 'my': my};

  final String ja;
  final String reading;
  final String my;
}

class StudyCard {
  const StudyCard({
    required this.id,
    required this.cardType,
    required this.titleJa,
    required this.titleMy,
    this.grammarPattern,
    this.grammarTag,
    required this.bodyMy,
    this.examples = const [],
    this.items = const [],
  });

  factory StudyCard.fromJson(Map<String, dynamic> json) {
    final rawExamples = (json['examples'] as List<dynamic>? ?? []);
    final rawItems = (json['items'] as List<dynamic>? ?? []);
    return StudyCard(
      id: json['id'] as String? ?? '',
      cardType: json['card_type'] as String? ?? 'grammar',
      titleJa: json['title_ja'] as String? ?? '',
      titleMy: json['title_my'] as String? ?? '',
      grammarPattern: json['grammar_pattern'] as String?,
      grammarTag: json['grammar_tag'] as String?,
      bodyMy: json['body_my'] as String? ?? '',
      examples: rawExamples
          .map((e) => StudyCardExample.fromJson(e as Map<String, dynamic>))
          .toList(),
      items: rawItems
          .map((e) => StudyCardVocabItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'card_type': cardType,
    'title_ja': titleJa,
    'title_my': titleMy,
    if (grammarPattern != null) 'grammar_pattern': grammarPattern,
    if (grammarTag != null) 'grammar_tag': grammarTag,
    'body_my': bodyMy,
    'examples': examples.map((e) => e.toJson()).toList(),
    'items': items.map((e) => e.toJson()).toList(),
  };

  final String id;
  final String cardType;
  final String titleJa;
  final String titleMy;
  final String? grammarPattern;
  final String? grammarTag;
  final String bodyMy;
  final List<StudyCardExample> examples;
  final List<StudyCardVocabItem> items;
}

class LessonItem {
  const LessonItem({
    required this.id,
    required this.unitId,
    required this.sortOrder,
    required this.titleJa,
    required this.titleMy,
    this.studyCards = const [],
    this.questions = const [],
  });

  factory LessonItem.fromJson(Map<String, dynamic> json) {
    final rawCards = (json['study_cards'] as List<dynamic>? ?? []);
    final rawQuestions = (json['questions'] as List<dynamic>? ?? []);
    return LessonItem(
      id: json['id'] as String,
      unitId: json['unit_id'] as String,
      sortOrder: (json['sort_order'] as num).toInt(),
      titleJa: json['title_ja'] as String,
      titleMy: json['title_my'] as String,
      studyCards: rawCards
          .map((c) => StudyCard.fromJson(c as Map<String, dynamic>))
          .toList(),
      questions: rawQuestions
          .map((q) => QuestionItem.fromJson(q as Map<String, dynamic>))
          .toList(),
    );
  }

  final String id;
  final String unitId;
  final int sortOrder;
  final String titleJa;
  final String titleMy;
  final List<StudyCard> studyCards;
  final List<QuestionItem> questions;
}

class QuestionItem {
  const QuestionItem({
    required this.id,
    required this.lessonId,
    required this.sortOrder,
    required this.type,
    required this.skill,
    required this.grammarTag,
    required this.promptJa,
    required this.promptMy,
    required this.options,
    required this.correctAnswer,
    required this.explanationMy,
    this.explanationEn,
    this.conceptId,
    this.difficulty = QuestionDifficulty.medium,
    this.audioUrl,
    this.localAudioPath,
  });

  factory QuestionItem.fromJson(Map<String, dynamic> json) {
    final rawOptions = (json['options'] as List<dynamic>? ?? []);
    return QuestionItem(
      id: json['id'] as String,
      lessonId: json['lesson_id'] as String,
      sortOrder: (json['sort_order'] as num).toInt(),
      type: ExerciseType.fromWire(json['type'] as String),
      skill: SkillType.fromWire(json['skill'] as String),
      grammarTag: (json['grammar_tag'] as String?) ?? '',
      promptJa: json['prompt_ja'] as String,
      promptMy: json['prompt_my'] as String,
      options: rawOptions.map((o) => o.toString()).toList(),
      correctAnswer: json['correct_answer'] as String,
      explanationMy: json['explanation_my'] as String,
      explanationEn: json['explanation_en'] as String?,
      conceptId: json['concept_id'] as String?,
      difficulty: QuestionDifficulty.fromWire(json['difficulty']?.toString()),
      audioUrl: json['audio_url'] as String?,
    );
  }

  final String id;
  final String lessonId;
  final int sortOrder;
  final ExerciseType type;
  final SkillType skill;
  final String grammarTag;
  final String promptJa;
  final String promptMy;
  final List<String> options;
  final String correctAnswer;
  final String explanationMy;
  final String? explanationEn;
  final String? conceptId;
  final QuestionDifficulty difficulty;
  final String? audioUrl;
  final String? localAudioPath;

  QuestionItem withAnswer(
    String answer,
    String explanation, {
    String? englishExplanation,
  }) => QuestionItem(
    id: id,
    lessonId: lessonId,
    sortOrder: sortOrder,
    type: type,
    skill: skill,
    grammarTag: grammarTag,
    promptJa: promptJa,
    promptMy: promptMy,
    options: options,
    correctAnswer: answer,
    explanationMy: explanation,
    explanationEn: englishExplanation ?? explanationEn,
    conceptId: conceptId,
    difficulty: difficulty,
    audioUrl: audioUrl,
    localAudioPath: localAudioPath,
  );
}

class UnitPack {
  const UnitPack({required this.unit, required this.lessons});

  factory UnitPack.fromJson(Map<String, dynamic> json) {
    final rawLessons = (json['lessons'] as List<dynamic>? ?? []);
    return UnitPack(
      unit: UnitSummary.fromJson(json['unit'] as Map<String, dynamic>),
      lessons: rawLessons
          .map((l) => LessonItem.fromJson(l as Map<String, dynamic>))
          .toList(),
    );
  }

  final UnitSummary unit;
  final List<LessonItem> lessons;
}
