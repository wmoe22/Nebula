import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../../core/db/app_database.dart';
import '../content/content_models.dart';

String subDomainOf(QuestionItem q) =>
    q.grammarTag.trim().isNotEmpty ? q.grammarTag.trim() : q.type.wireValue;

class QuestionBankData {
  const QuestionBankData({required this.allQuestions});

  final List<QuestionItem> allQuestions;

  Map<SkillType, int> get countByDomain {
    final counts = <SkillType, int>{
      for (final skill in SkillType.values) skill: 0,
    };
    for (final q in allQuestions) {
      counts[q.skill] = (counts[q.skill] ?? 0) + 1;
    }
    return counts;
  }

  Map<String, int> countBySubDomain(SkillType? domain) {
    final counts = <String, int>{};
    for (final q in allQuestions) {
      if (domain != null && q.skill != domain) continue;
      final sub = subDomainOf(q);
      counts[sub] = (counts[sub] ?? 0) + 1;
    }
    return counts;
  }

  List<String> subDomainsFor(SkillType? domain) {
    final entries = countBySubDomain(domain).entries.toList()
      ..sort((a, b) {
        final byCount = b.value.compareTo(a.value);
        return byCount != 0 ? byCount : a.key.compareTo(b.key);
      });
    return [for (final entry in entries) entry.key];
  }

  List<QuestionItem> filter({
    SkillType? domain,
    String? subDomain,
    ExerciseType? exerciseType,
    QuestionDifficulty? difficulty,
  }) {
    return allQuestions.where((q) {
      if (domain != null && q.skill != domain) return false;
      if (subDomain != null && subDomainOf(q) != subDomain) return false;
      if (exerciseType != null && q.type != exerciseType) return false;
      if (difficulty != null && q.difficulty != difficulty) return false;
      return true;
    }).toList();
  }
}

QuestionItem _questionFromBankRow(Map<String, dynamic> row) {
  final rawChoices =
      (row['choices'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList()
        ..sort((a, b) {
          final ao = int.tryParse((a['order'] ?? '0').toString()) ?? 0;
          final bo = int.tryParse((b['order'] ?? '0').toString()) ?? 0;
          return ao.compareTo(bo);
        });
  final options = [for (final c in rawChoices) (c['text'] ?? '').toString()];

  final passage = ((row['passage_ja'] as String?) ?? '').trim();
  final promptJa = (row['prompt_ja'] as String?) ?? '';
  final fullPrompt = passage.isNotEmpty ? '$passage\n\n$promptJa' : promptJa;
  final skillWire = (row['skill'] as String?) ?? 'vocab';

  return QuestionItem(
    id: (row['id'] ?? '').toString(),
    lessonId: (row['exam_set_id'] ?? '').toString(),
    sortOrder: (row['order_index'] as num?)?.toInt() ?? 0,
    type: skillWire == 'listening'
        ? ExerciseType.listening
        : ExerciseType.multipleChoice,
    skill: SkillType.fromWire(skillWire),
    grammarTag: (row['category'] as String?) ?? '',
    promptJa: fullPrompt,
    promptMy:
        (row['prompt_my'] as String?) ??
        (row['instruction_ja'] as String?) ??
        '',
    options: options,
    correctAnswer: (row['correct_answer'] as String?) ?? '',
    explanationMy:
        (row['explanation_my'] as String?) ??
        (row['explanation'] as String?) ??
        '',
    explanationEn: row['explanation'] as String?,
    conceptId: row['concept_id'] as String?,
    difficulty: QuestionDifficulty.fromWire(row['difficulty']?.toString()),
    audioUrl: row['audio_url'] as String?,
  );
}

Future<List<QuestionItem>> fetchRemoteQuestionBank() async {
  if (!AppConfig.hasSupabase) return const [];
  final client = Supabase.instance.client;
  if (client.auth.currentSession == null) return const [];

  final rows = await client
      .schema('questionbank')
      .from('questions')
      .select(
        'id,exam_set_id,order_index,skill,category,difficulty,concept_id,'
        'instruction_ja,passage_ja,prompt_ja,prompt_my,'
        'choices,correct_answer,explanation,explanation_my,audio_url',
      )
      .eq('is_published', true)
      .order('order_index', ascending: true);

  return [
    for (final row in (rows as List<dynamic>).whereType<Map<String, dynamic>>())
      _questionFromBankRow(row),
  ];
}

final questionBankProvider = FutureProvider<QuestionBankData>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  try {
    final remote = await fetchRemoteQuestionBank();
    if (remote.isNotEmpty) {
      await db.cachePracticeQuestions(remote);
      return QuestionBankData(allQuestions: remote);
    }
  } catch (_) {
    final cached = await db.getAllCachedQuestions();
    if (cached.isEmpty) rethrow;
    return QuestionBankData(allQuestions: cached);
  }
  return QuestionBankData(allQuestions: await db.getAllCachedQuestions());
});
