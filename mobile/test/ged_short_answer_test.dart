import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';

GedSolution solutionFor(List<String> accepted) => parseGedSets([
  {
    'subject': 'math',
    'stimuli': <String, Object?>{},
    'questions': [
      {
        'id': 'short',
        'topic': 'Numbers',
        'prompt': 'Enter your answer.',
        'solution': {
          'answer': accepted.first,
          'accepted': accepted,
          'explanation': 'Example',
        },
      },
    ],
  },
]).single.questions.single.solution;

void main() {
  test('bare quantities reject currency and percent units', () {
    for (final key in ['1.75', '14', '11.25']) {
      final solution = solutionFor([key]);
      expect(solution.assess('0$key'), GedAnswerOutcome.correct);
      expect(solution.assess('\$$key'), GedAnswerOutcome.incorrect);
      expect(solution.assess('$key%'), GedAnswerOutcome.incorrect);
    }
  });

  test('currency is allowed only when specified in accepted answers', () {
    final currency = solutionFor([r'$7.50']);
    expect(currency.assess(r'$07.500'), GedAnswerOutcome.correct);
    expect(currency.assess('7.50'), GedAnswerOutcome.incorrect);
    final both = solutionFor(['7.5', r'$7.5']);
    expect(both.assess('7.50'), GedAnswerOutcome.correct);
    expect(both.assess(r'$7.50'), GedAnswerOutcome.correct);
    expect(both.assess('750'), GedAnswerOutcome.incorrect);
  });

  test('ignore zero padding without reducing or changing fraction syntax', () {
    final solution = solutionFor(['-3/4']);
    for (final entry in ['−03/4', '-3/04', ' -003/004 ', '-3/4']) {
      expect(solution.assess(entry), GedAnswerOutcome.correct, reason: entry);
    }
    for (final entry in ['-6/8', '-3 / 4', '-0.75', '-4/3', '3/4', '-3/0']) {
      expect(solution.assess(entry), GedAnswerOutcome.incorrect, reason: entry);
    }
  });

  test('decimal normalization preserves precision and declared units', () {
    final solution = solutionFor(['1250.50', '.50%', '4 hours']);
    for (final entry in ['1,250.500', '+1250.5', '0.5 %', '4 HOURS']) {
      expect(solution.assess(entry), GedAnswerOutcome.correct, reason: entry);
    }
    for (final entry in ['1250.50000000000001', '12,50.5', '.5', '4']) {
      expect(solution.assess(entry), GedAnswerOutcome.incorrect, reason: entry);
    }
    expect(solution.assess(' '), GedAnswerOutcome.unanswered);
  });
}
