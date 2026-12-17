import 'ged_missing_reference.dart';

enum GedSubject { math, languageArts, socialStudies, science }

enum GedAnswerOutcome {
  correct('Correct'),
  incorrect('Incorrect'),
  unanswered('Unanswered'),
  selfReview('Self-review');

  const GedAnswerOutcome(this.label);

  final String label;
}

class GedSolution {
  const GedSolution({
    required this.answer,
    required this.explanation,
    required this.acceptedAnswers,
  });

  final String answer;
  final String explanation;
  final Set<String> acceptedAnswers;

  bool get isScored => acceptedAnswers.isNotEmpty;

  GedAnswerOutcome assess(String? response) {
    if (response == null || response.trim().isEmpty) {
      return GedAnswerOutcome.unanswered;
    }
    if (!isScored) return GedAnswerOutcome.selfReview;
    return acceptedAnswers.contains(_normalizeAnswer(response))
        ? GedAnswerOutcome.correct
        : GedAnswerOutcome.incorrect;
  }
}

String _normalizeAnswer(String answer) {
  final text = answer
      .trim()
      .toLowerCase()
      .replaceAll('−', '-')
      .replaceAll(RegExp(r'\s+'), ' ');
  if (RegExp(r'^[a-e](?:[\s,.;→>-]*[a-e]){2,}$').hasMatch(text)) {
    return text.replaceAll(RegExp(r'[^a-e]'), '');
  }
  final numeric = RegExp(
    r'^([+-]?)\s*\$?((?:\d{1,3}(?:,\d{3})+|\d+)(?:\.\d+)?|\.\d+)\s*(%?)$',
  ).firstMatch(text);
  if (numeric == null) return text;
  final value = double.tryParse(
    '${numeric[1]}${numeric[2]}'.replaceAll(',', ''),
  );
  return value == null ? text : '$value${numeric[3]}';
}

String gedChoiceLabel(int index, String choice) =>
    '${String.fromCharCode(65 + index)}. $choice';

class GedSet {
  const GedSet({
    required this.subject,
    required this.questions,
    this.missingReferences = const [],
  });

  final List<GedMissingReference> missingReferences;

  final GedSubject subject;
  final List<GedQuestion> questions;

  Iterable<GedQuestion> get availableQuestions =>
      questions.where((question) => !question.reserveForTest);
}

sealed class GedQuestion {
  const GedQuestion({
    required this.id,
    required this.topic,
    required this.number,
    required this.prompt,
    required this.stimulus,
    this.skill,
    this.variantGroup,
    this.passageGroup,
    this.reserveForTest = false,
    this.expectedSeconds,
    this.isDiagnostic = false,
    this.figure,
    required this.solution,
  });

  final String id;
  final String topic;
  final int? number;
  final String prompt;
  final String? stimulus;
  final String? skill;
  final String? variantGroup;
  final String? passageGroup;
  final bool reserveForTest;
  final int? expectedSeconds;
  final bool isDiagnostic;
  final ({String asset, String description})? figure;
  final GedSolution solution;

  String get label => number == null ? 'Extended response' : 'Question $number';
}

class GedChoiceQuestion extends GedQuestion {
  const GedChoiceQuestion({
    required super.id,
    required super.topic,
    required int super.number,
    required super.prompt,
    required super.stimulus,
    super.skill,
    super.variantGroup,
    super.passageGroup,
    super.reserveForTest,
    super.expectedSeconds,
    super.isDiagnostic,
    super.figure,
    required super.solution,
    required this.choices,
    this.dropdown = false,
    this.regions = const [],
  });

  final List<String> choices;
  final bool dropdown;
  final List<({double x, double y, double width, double height})> regions;
}

class GedWrittenQuestion extends GedQuestion {
  const GedWrittenQuestion({
    this.orderOptions = const [],
    required super.id,
    required super.topic,
    required super.number,
    required super.prompt,
    required super.stimulus,
    super.skill,
    super.variantGroup,
    super.passageGroup,
    super.reserveForTest,
    super.expectedSeconds,
    super.isDiagnostic,
    super.figure,
    required super.solution,
  });

  final List<String> orderOptions;

  bool get isExtendedResponse => number == null;
}

class GedDiagnosticItem {
  const GedDiagnosticItem({required this.question, required this.subject});

  final GedChoiceQuestion question;
  final GedSubject subject;
}

List<GedDiagnosticItem> buildGedDiagnostic(List<GedSet> sets) => [
  for (final subject in const [
    GedSubject.math,
    GedSubject.languageArts,
    GedSubject.science,
    GedSubject.socialStudies,
  ])
    for (final set in sets.where((set) => set.subject == subject))
      for (final question in set.questions.whereType<GedChoiceQuestion>())
        if (!question.reserveForTest &&
            question.isDiagnostic &&
            question.solution.isScored)
          GedDiagnosticItem(question: question, subject: subject),
];

List<GedSet> parseGedSets(Object? catalog) {
  if (catalog is! List<Object?>) {
    throw const FormatException('Expected a list of GED practice sets.');
  }

  final sets = catalog.map(_parseSet).toList(growable: false);
  if (sets.map((set) => set.subject).toSet().length != sets.length) {
    throw const FormatException('Duplicate GED subject.');
  }
  return List.unmodifiable(sets.where((set) => set.questions.isNotEmpty));
}

GedSet _parseSet(Object? value) {
  if (value case {
    'subject': final String name,
    'stimuli': final Map<String, Object?> stimuli,
    'questions': final List<Object?> questions,
  }) {
    final subject = GedSubject.values.asNameMap()[name];
    if (subject == null) throw FormatException('Unknown GED subject $name.');
    final items = questions
        .map((item) => _parseQuestion(subject, item, stimuli))
        .toList();
    if (items.map((item) => item.id).toSet().length != items.length) {
      throw FormatException('Duplicate question ID in GED subject $name.');
    }
    return GedSet(
      subject: subject,
      questions: List.unmodifiable(items),
      missingReferences: GedMissingReference.parseList(
        value['missingReferences'],
        items.map((item) => item.number),
      ),
    );
  }
  throw const FormatException('Invalid GED practice set.');
}

GedQuestion _parseQuestion(
  GedSubject subject,
  Object? value,
  Map<String, Object?> stimuli,
) {
  if (value is! Map<String, Object?>) {
    throw const FormatException('Expected a GED question.');
  }
  final prompt = value['prompt'];
  if (prompt is! String || prompt.trim().isEmpty) {
    throw const FormatException('Expected a non-empty GED question prompt.');
  }

  final topic = value['topic'];
  if (topic is! String || topic.trim().isEmpty) {
    throw const FormatException('Expected a GED question topic.');
  }

  final number = value['number'];
  if (number != null && (number is! int || number < 1)) {
    throw const FormatException('Invalid GED question number.');
  }
  final id = value['id'] as String;
  final skill = value['skill'] as String?;
  final diagnostic = value['diagnostic'] == true;
  final figure = switch (value['figure']) {
    {'asset': final String asset, 'description': final String description} => (
      asset: asset,
      description: description,
    ),
    null => null,
    _ => throw const FormatException('Invalid question figure.'),
  };

  final stimulusId = value['stimulus'];
  final stimulus = stimuli[stimulusId];
  if (stimulusId != null && (stimulus is! String || stimulus.trim().isEmpty)) {
    throw FormatException('Unknown or empty GED stimulus $stimulusId.');
  }
  final passage = stimulus is String ? stimulus : null;

  if (!value.containsKey('choices')) {
    return GedWrittenQuestion(
      orderOptions: List<String>.from(
        value['orderOptions'] as List? ?? const [],
      ),
      id: id,
      topic: topic,
      number: number is int ? number : null,
      prompt: prompt,
      stimulus: passage,
      passageGroup: stimulusId == null
          ? value['passageGroup'] as String?
          : '${subject.name}.$stimulusId',
      skill: skill,
      variantGroup: value['variantGroup'] as String?,
      reserveForTest: value['reserveForTest'] == true,
      expectedSeconds: value['expectedSeconds'] as int?,
      isDiagnostic: diagnostic,
      figure: figure,
      solution: _parseSolution(value['solution']),
    );
  }

  final choices = value['choices'];
  if (number is int &&
      choices is List<Object?> &&
      choices.length >= 2 &&
      choices.every((choice) => choice is String && choice.trim().isNotEmpty)) {
    final options = List<String>.unmodifiable(choices.cast<String>());
    return GedChoiceQuestion(
      id: id,
      topic: topic,
      number: number,
      prompt: prompt,
      stimulus: passage,
      passageGroup: stimulusId == null
          ? value['passageGroup'] as String?
          : '${subject.name}.$stimulusId',
      skill: skill,
      variantGroup: value['variantGroup'] as String?,
      reserveForTest: value['reserveForTest'] == true,
      expectedSeconds: value['expectedSeconds'] as int?,
      isDiagnostic: diagnostic,
      figure: figure,
      choices: options,
      dropdown: value['format'] == 'dropdown',
      regions: [
        for (final region in value['regions'] as List? ?? const [])
          if (region case [final num x, final num y, final num w, final num h])
            (
              x: x.toDouble(),
              y: y.toDouble(),
              width: w.toDouble(),
              height: h.toDouble(),
            ),
      ],
      solution: _parseSolution(value['solution'], choices: options),
    );
  }
  throw const FormatException('Invalid GED answer choices.');
}

GedSolution _parseSolution(Object? value, {List<String>? choices}) {
  if (value is! Map<String, Object?>) {
    throw const FormatException('Expected a GED worked solution.');
  }
  final answer = value['answer'];
  final explanation = value['explanation'];
  if (answer is! String ||
      answer.trim().isEmpty ||
      explanation is! String ||
      explanation.trim().isEmpty) {
    throw const FormatException('Expected a non-empty GED worked solution.');
  }

  if (choices != null) {
    final index = choices.indexOf(answer);
    if (index < 0) {
      throw const FormatException('GED solution does not match its choices.');
    }
    final label = gedChoiceLabel(index, answer);
    return GedSolution(
      answer: label,
      explanation: explanation,
      acceptedAnswers: value['selfReview'] == true
          ? const {}
          : {_normalizeAnswer(label)},
    );
  }

  final accepted = value['accepted'];
  if (accepted != null &&
      (accepted is! List<Object?> ||
          accepted.any((entry) => entry is! String || entry.trim().isEmpty))) {
    throw const FormatException('Invalid GED short-answer key.');
  }
  return GedSolution(
    answer: answer,
    explanation: explanation,
    acceptedAnswers: accepted is List<Object?>
        ? {for (final entry in accepted.cast<String>()) _normalizeAnswer(entry)}
        : const {},
  );
}
