import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';

class MiniLessonEntry {
  const MiniLessonEntry({
    required this.conceptId,
    required this.prerequisiteConcepts,
    required this.titleEn,
    required this.titleMy,
    required this.bodyMdEn,
    required this.bodyMdMy,
    this.examples = const [],
  });

  factory MiniLessonEntry.fromJson(Map<String, dynamic> json) {
    return MiniLessonEntry(
      conceptId: (json['concept_id'] ?? '').toString(),
      prerequisiteConcepts: [
        for (final p
            in (json['prerequisite_concepts'] as List<dynamic>? ?? const []))
          p.toString(),
      ],
      titleEn: (json['title_en'] ?? '').toString(),
      titleMy: (json['title_my'] ?? '').toString(),
      bodyMdEn: (json['body_md_en'] ?? '').toString(),
      bodyMdMy: (json['body_md_my'] ?? '').toString(),
      examples: [
        for (final e in (json['examples_json'] as List<dynamic>? ?? const []))
          if (e is Map<String, dynamic>) e,
      ],
    );
  }

  final String conceptId;
  final List<String> prerequisiteConcepts;
  final String titleEn;
  final String titleMy;
  final String bodyMdEn;
  final String bodyMdMy;
  final List<Map<String, dynamic>> examples;

  String titleFor(bool isBurmese) =>
      isBurmese && titleMy.isNotEmpty ? titleMy : titleEn;

  String bodyFor(bool isBurmese) =>
      isBurmese && bodyMdMy.isNotEmpty ? bodyMdMy : bodyMdEn;
}

class VocabBankEntry {
  const VocabBankEntry({
    required this.id,
    required this.surfaceJa,
    required this.readingHiragana,
    required this.pos,
    required this.glossEn,
    required this.glossMy,
    this.confusableGroupId,
    this.confusableNoteEn = '',
    this.confusableNoteMy = '',
    this.exampleJa = '',
    this.exampleMy = '',
  });

  factory VocabBankEntry.fromJson(Map<String, dynamic> json) {
    return VocabBankEntry(
      id: (json['id'] ?? '').toString(),
      surfaceJa: (json['word_ja'] ?? json['surface_ja'] ?? '').toString(),
      readingHiragana: (json['reading_kana'] ?? json['reading_hiragana'] ?? '')
          .toString(),
      pos: (json['pos'] ?? '').toString(),
      glossEn: (json['meaning_en'] ?? json['gloss_en'] ?? '').toString(),
      glossMy: (json['meaning_my'] ?? json['gloss_my'] ?? '').toString(),
      confusableGroupId: json['confusable_group_id']?.toString(),
      confusableNoteEn:
          (json['memory_tip_en'] ?? json['confusable_note_en'] ?? '')
              .toString(),
      confusableNoteMy:
          (json['memory_tip_my'] ?? json['confusable_note_my'] ?? '')
              .toString(),
      exampleJa: (json['example_sentence_ja'] ?? json['example_ja'] ?? '')
          .toString(),
      exampleMy: (json['example_sentence_my'] ?? json['example_my'] ?? '')
          .toString(),
    );
  }

  final String id;
  final String surfaceJa;
  final String readingHiragana;
  final String pos;
  final String glossEn;
  final String glossMy;
  final String? confusableGroupId;
  final String confusableNoteEn;
  final String confusableNoteMy;
  final String exampleJa;
  final String exampleMy;
}

class WeakConceptItem {
  const WeakConceptItem({
    required this.conceptId,
    required this.titleEn,
    required this.titleMy,
    required this.missedCount,
    required this.prerequisiteConcepts,
  });

  factory WeakConceptItem.fromJson(Map<String, dynamic> json) {
    return WeakConceptItem(
      conceptId: (json['concept_id'] ?? '').toString(),
      titleEn: (json['title_en'] ?? '').toString(),
      titleMy: (json['title_my'] ?? '').toString(),
      missedCount: (json['missed_count'] as num?)?.toInt() ?? 1,
      prerequisiteConcepts: [
        for (final p
            in (json['prerequisite_concepts'] as List<dynamic>? ?? const []))
          p.toString(),
      ],
    );
  }

  final String conceptId;
  final String titleEn;
  final String titleMy;
  final int missedCount;
  final List<String> prerequisiteConcepts;
}

class TutorCoachData {
  const TutorCoachData({
    required this.topErrorCauses,
    required this.weakConcepts,
    required this.studyHabits,
  });

  final List<({String cause, int count})> topErrorCauses;
  final List<WeakConceptItem> weakConcepts;
  final List<String> studyHabits;
}

class StudyHubRepository {
  String? get _token => AppConfig.hasSupabase
      ? Supabase.instance.client.auth.currentSession?.accessToken
      : null;

  Future<MiniLessonEntry?> fetchMiniLesson(String conceptId) async {
    final token = _token;
    if (token != null) {
      try {
        final uri = Uri.parse(
          '${AppConfig.apiBaseUrl}/study-hub/mini-lessons/${Uri.encodeComponent(conceptId)}',
        );
        final res = await http
            .get(uri, headers: {'Authorization': 'Bearer $token'})
            .timeout(const Duration(seconds: 8));
        if (res.statusCode == 200) {
          return MiniLessonEntry.fromJson(
            jsonDecode(res.body) as Map<String, dynamic>,
          );
        }
      } catch (_) {}
    }
    if (AppConfig.hasSupabase) {
      try {
        final row = await Supabase.instance.client
            .from('mini_lessons')
            .select()
            .eq('concept_id', conceptId)
            .maybeSingle();
        if (row != null) return MiniLessonEntry.fromJson(row);
      } catch (_) {}
    }
    return null;
  }

  Future<List<VocabBankEntry>> searchVocab({
    String? query,
    String? confusableGroupId,
    List<String>? words,
  }) async {
    final token = _token;
    if (token == null) return const [];

    final params = <String, String>{
      if (query != null && query.trim().isNotEmpty) 'q': query.trim(),
      if (confusableGroupId != null && confusableGroupId.isNotEmpty)
        'confusable_group_id': confusableGroupId,
      if (words != null && words.isNotEmpty) 'words': words.join(','),
    };
    final uri = Uri.parse(
      '${AppConfig.apiBaseUrl}/study-hub/vocab',
    ).replace(queryParameters: params.isEmpty ? null : params);
    final response = await http
        .get(uri, headers: {'Authorization': 'Bearer $token'})
        .timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) {
      throw StateError('Vocabulary request failed (${response.statusCode}).');
    }
    final entries = jsonDecode(response.body) as List<dynamic>;
    return entries
        .cast<Map<String, dynamic>>()
        .map(VocabBankEntry.fromJson)
        .toList();
  }

  Future<TutorCoachData> fetchCoachInsights() async {
    final token = _token;
    if (token != null) {
      try {
        final uri = Uri.parse(
          '${AppConfig.apiBaseUrl}/study-hub/coach-insights',
        );
        final res = await http
            .get(uri, headers: {'Authorization': 'Bearer $token'})
            .timeout(const Duration(seconds: 8));
        if (res.statusCode == 200) {
          final json = jsonDecode(res.body) as Map<String, dynamic>;
          final causes = [
            for (final c
                in (json['top_error_causes'] as List<dynamic>? ?? const []))
              if (c is Map<String, dynamic>)
                (
                  cause: (c['cause'] ?? '').toString(),
                  count: (c['count'] as num?)?.toInt() ?? 0,
                ),
          ];
          final concepts = [
            for (final wc
                in (json['weak_concepts'] as List<dynamic>? ?? const []))
              if (wc is Map<String, dynamic>) WeakConceptItem.fromJson(wc),
          ];
          final habits = [
            for (final h
                in (json['study_habits'] as List<dynamic>? ?? const []))
              h.toString(),
          ];
          return TutorCoachData(
            topErrorCauses: causes,
            weakConcepts: concepts,
            studyHabits: habits,
          );
        }
      } catch (_) {}
    }
    return const TutorCoachData(
      topErrorCauses: [],
      weakConcepts: [],
      studyHabits: [
        'Take the Free Baseline Diagnostic to map your starting JLPT N5 error profile.',
      ],
    );
  }
}

final studyHubRepositoryProvider = Provider<StudyHubRepository>(
  (_) => StudyHubRepository(),
);

final coachInsightsProvider = FutureProvider<TutorCoachData>(
  (ref) => ref.watch(studyHubRepositoryProvider).fetchCoachInsights(),
);

final vocabSearchProvider = FutureProvider.autoDispose
    .family<List<VocabBankEntry>, String>((ref, query) {
      return ref.watch(studyHubRepositoryProvider).searchVocab(query: query);
    });

Future<void> showMiniLessonSheet(
  BuildContext context,
  WidgetRef ref,
  String conceptId,
) async {
  final l10n = AppLocalizations.of(context);
  final lesson = await ref
      .read(studyHubRepositoryProvider)
      .fetchMiniLesson(conceptId);
  if (!context.mounted) return;

  await showIosSheet<void>(
    context,
    builder: (sheetCtx) {
      final colors = AppColors.of(sheetCtx);
      if (lesson == null) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            l10n.isBurmese ? 'မရသေးပါ' : 'Not available yet.',
            style: TextStyle(color: colors.textSecondary),
          ),
        );
      }
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Text(
                    l10n.isBurmese ? 'လေ့လာရန်' : 'Concept',
                    style: AppTypeScale.caption1(
                      context,
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              lesson.titleFor(l10n.isBurmese),
              style: Theme.of(
                sheetCtx,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            if (lesson.prerequisiteConcepts.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                l10n.isBurmese ? 'မတိုင်မီ လိုအပ်သည်' : 'Before this',
                style: AppTypeScale.caption1(
                  context,
                  fontWeight: FontWeight.w700,
                  color: colors.textMuted,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final prereq in lesson.prerequisiteConcepts)
                    ActionChip(
                      label: Text(
                        prereq,
                        style: AppTypeScale.caption1(context),
                      ),
                      onPressed: () {
                        Navigator.of(sheetCtx).pop();
                        showMiniLessonSheet(context, ref, prereq);
                      },
                    ),
                ],
              ),
            ],
            const SizedBox(height: 14),
            Text(
              lesson.bodyFor(l10n.isBurmese),
              style: AppTypeScale.subheadline(
                context,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
      );
    },
  );
}
