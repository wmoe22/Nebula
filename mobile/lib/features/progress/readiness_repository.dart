import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app_database.dart';
import '../content/content_models.dart';
import '../question_bank/question_bank_repository.dart';

const int kN5PassingThresholdPercent = 60;
const int kN5MaxScore = 180;
const int kN5PassingScore = 80;

class SkillReadiness {
  const SkillReadiness({
    required this.skill,
    required this.accuracyPercent,
    required this.attempts,
  });

  final SkillType skill;
  final int accuracyPercent;
  final int attempts;
}

class TopFocusArea {
  const TopFocusArea({
    required this.skill,
    required this.accuracyPercent,
    required this.attempts,
    required this.topicTitleEn,
    required this.topicTitleMy,
    required this.insightEn,
    required this.insightMy,
  });

  final SkillType skill;
  final int accuracyPercent;
  final int attempts;
  final String topicTitleEn;
  final String topicTitleMy;
  final String insightEn;
  final String insightMy;
}

class ReadinessSummary {
  const ReadinessSummary({required this.overallPercent, required this.skills});

  final int overallPercent;
  final List<SkillReadiness> skills;

  int get totalAttempts => skills.fold<int>(0, (sum, s) => sum + s.attempts);

  bool get hasMinimumConfidence =>
      totalAttempts >= 8 &&
      SkillType.values.every(
        (skill) => skills.any((row) => row.skill == skill && row.attempts >= 2),
      );

  bool get isPassing => overallPercent >= kN5PassingThresholdPercent;

  int get predictedN5Score => ((overallPercent / 100.0) * kN5MaxScore).round();

  int get pointsToPass =>
      (kN5PassingThresholdPercent - overallPercent).clamp(0, 100);

  List<SkillReadiness> get weakSkills {
    final attempted = skills.where((s) => s.attempts > 0).toList();
    if (attempted.isEmpty) return const [];
    final belowThreshold =
        attempted
            .where((s) => s.accuracyPercent < kN5PassingThresholdPercent)
            .toList()
          ..sort((a, b) => a.accuracyPercent.compareTo(b.accuracyPercent));
    if (belowThreshold.isNotEmpty) return belowThreshold;
    final below100 = attempted.where((s) => s.accuracyPercent < 100).toList()
      ..sort((a, b) => a.accuracyPercent.compareTo(b.accuracyPercent));
    if (below100.isEmpty) return const [];
    final lowest = below100.first.accuracyPercent;
    return below100.where((s) => s.accuracyPercent == lowest).toList();
  }

  SkillType? get primaryWeakSkill =>
      weakSkills.isNotEmpty ? weakSkills.first.skill : null;

  static const Map<
    SkillType,
    ({String titleEn, String titleMy, String insightEn, String insightMy})
  >
  _focusMeta = {
    SkillType.grammar: (
      titleEn: 'Particles',
      titleMy: 'ဝိဘတ်',
      insightEn: 'Appears often in N5 Section 2 & sentence building',
      insightMy: 'N5 အပိုင်း ၂ သဒ္ဒါနှင့် ဝါကျတည်ဆောက်မှုတွင် အမေးများသည်',
    ),
    SkillType.vocab: (
      titleEn: 'Words & kanji',
      titleMy: 'ဝေါဟာရနှင့် ခန်းဂျိ',
      insightEn: 'Tested directly in N5 Section 1 & Reading',
      insightMy: 'N5 အပိုင်း ၁ ဝေါဟာရနှင့် စာဖတ်ခြင်းတွင် တိုက်ရိုက်မေးသည်',
    ),
    SkillType.reading: (
      titleEn: 'Short passages',
      titleMy: 'စာပိုဒ်တို',
      insightEn: 'High-weight questions in N5 Section 2',
      insightMy: 'N5 အပိုင်း ၂ တွင် အမှတ်များစွာ ပါဝင်သောအပိုင်းဖြစ်သည်',
    ),
    SkillType.listening: (
      titleEn: 'Conversations',
      titleMy: 'နေ့စဉ်စကားပြော',
      insightEn: 'Separate Section 3 passing score required',
      insightMy: 'အပိုင်း ၃ နားထောင်ခြင်း အောင်မှတ်သီးသန့် လိုအပ်သည်',
    ),
  };

  TopFocusArea get topFocusArea {
    final SkillType targetSkill;
    if (primaryWeakSkill != null) {
      targetSkill = primaryWeakSkill!;
    } else {
      final attempted = skills.where((s) => s.attempts > 0).toList()
        ..sort((a, b) => a.accuracyPercent.compareTo(b.accuracyPercent));
      targetSkill = attempted.isNotEmpty
          ? attempted.first.skill
          : SkillType.grammar;
    }

    final readiness = skills.firstWhere(
      (s) => s.skill == targetSkill,
      orElse: () =>
          SkillReadiness(skill: targetSkill, accuracyPercent: 0, attempts: 0),
    );
    final meta = _focusMeta[targetSkill]!;
    return TopFocusArea(
      skill: targetSkill,
      accuracyPercent: readiness.accuracyPercent,
      attempts: readiness.attempts,
      topicTitleEn: meta.titleEn,
      topicTitleMy: meta.titleMy,
      insightEn: meta.insightEn,
      insightMy: meta.insightMy,
    );
  }
}

ReadinessSummary computeLocalReadiness(
  List<LocalQuestionAttempt> attempts, {
  int recentWindow = 30,
}) {
  final bySkill = <SkillType, List<bool>>{
    for (final s in SkillType.values) s: <bool>[],
  };

  for (final row in attempts) {
    final skill = SkillType.fromWire(row.skill);
    final bucket = bySkill[skill]!;
    if (bucket.length < recentWindow) {
      bucket.add(row.correct);
    }
  }

  final skills = <SkillReadiness>[];
  final nonEmptyScores = <int>[];
  for (final skill in SkillType.values) {
    final bucket = bySkill[skill]!;
    if (bucket.isEmpty) {
      skills.add(SkillReadiness(skill: skill, accuracyPercent: 0, attempts: 0));
      continue;
    }
    final pct = ((bucket.where((ok) => ok).length / bucket.length) * 100)
        .round();
    nonEmptyScores.add(pct);
    skills.add(
      SkillReadiness(
        skill: skill,
        accuracyPercent: pct,
        attempts: bucket.length,
      ),
    );
  }

  final overall = nonEmptyScores.isEmpty
      ? 0
      : (nonEmptyScores.reduce((a, b) => a + b) / nonEmptyScores.length)
            .round();

  return ReadinessSummary(overallPercent: overall, skills: skills);
}

final readinessProvider = FutureProvider<ReadinessSummary>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final attempts = await db.getRecentQuestionAttempts();
  return computeLocalReadiness(attempts);
});

class PracticeRequest {
  const PracticeRequest({this.skill, this.count = 5});

  final SkillType? skill;
  final int count;

  @override
  bool operator ==(Object other) =>
      other is PracticeRequest && other.skill == skill && other.count == count;

  @override
  int get hashCode => Object.hash(skill, count);
}

final customPracticeQuestionsProvider =
    FutureProvider.family<List<QuestionItem>, PracticeRequest>((
      ref,
      req,
    ) async {
      final bank = await ref.watch(questionBankProvider.future);
      final db = ref.watch(appDatabaseProvider);
      final attempts = await db.getRecentQuestionAttempts(limit: 1000);
      final seenIds = attempts.map((a) => a.questionId).toSet();

      bool matchesSkill(QuestionItem q) =>
          req.skill == null || q.skill == req.skill;

      final matching = bank.allQuestions.where(matchesSkill).toList();
      final nonKanji = matching
          .where((q) => q.type != ExerciseType.kanjiDraw)
          .toList();
      final pool = (nonKanji.isNotEmpty ? nonKanji : matching).toList();

      final rng = Random();
      final unseen = pool.where((q) => !seenIds.contains(q.id)).toList()
        ..shuffle(rng);
      final seen = pool.where((q) => seenIds.contains(q.id)).toList()
        ..shuffle(rng);

      return [...unseen, ...seen].take(req.count).toList();
    });

final targetedPracticeQuestionsProvider =
    FutureProvider.family<List<QuestionItem>, SkillType?>((ref, skill) {
      return ref.watch(
        customPracticeQuestionsProvider(PracticeRequest(skill: skill)).future,
      );
    });
