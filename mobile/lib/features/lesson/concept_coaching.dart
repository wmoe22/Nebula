import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';
import '../content/content_models.dart';
import '../question_bank/question_bank_repository.dart';
import '../study_guides/study_hub_repository.dart';

String? teachableConcept(QuestionItem question, {String? conceptId}) {
  final id = (conceptId ?? question.conceptId)?.trim();
  if (id == null || id.isEmpty) return null;
  // Older imports gave unclassified grammar questions a vocabulary fallback.
  if (question.skill != SkillType.vocab && id.startsWith('vocab_')) return null;
  return id;
}

class ConceptCoachingButton extends ConsumerWidget {
  const ConceptCoachingButton({
    super.key,
    required this.question,
    required this.sessionQuestionIds,
    required this.onPractice,
    this.conceptId,
  });

  final QuestionItem question;
  final Set<String> sessionQuestionIds;
  final ValueChanged<QuestionItem> onPractice;
  final String? conceptId;

  Future<QuestionItem?> _findRetry(WidgetRef ref, String id) async {
    try {
      final bank = await ref.read(questionBankProvider.future);
      final prompt = question.promptJa.replaceAll(RegExp(r'\s+'), '');
      for (final candidate in bank.allQuestions) {
        if (candidate.conceptId == id &&
            candidate.skill == question.skill &&
            candidate.id != question.id &&
            !sessionQuestionIds.contains(candidate.id) &&
            candidate.promptJa.replaceAll(RegExp(r'\s+'), '') != prompt &&
            candidate.correctAnswer.trim().isNotEmpty &&
            candidate.options.contains(candidate.correctAnswer) &&
            (candidate.skill != SkillType.listening ||
                (candidate.audioUrl?.isNotEmpty == true &&
                    candidate.audioUrl != question.audioUrl))) {
          return candidate;
        }
      }
    } catch (_) {
      // The mini-lesson is still useful when the practice bank is unavailable.
    }
    return null;
  }

  Future<void> _open(BuildContext context, WidgetRef ref, String id) async {
    final lesson = ref.read(studyHubRepositoryProvider).fetchMiniLesson(id);
    final retry = _findRetry(ref, id);
    final next = await showIosSheet<QuestionItem>(
      context,
      title: 'Learn this concept',
      builder: (sheetContext) {
        return FutureBuilder<MiniLessonEntry?>(
          future: lesson,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            final entry = snapshot.data;
            if (entry == null || entry.bodyMdEn.trim().isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'An English lesson is unavailable for this question.',
                ),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (entry.titleEn.trim().isNotEmpty)
                    Text(entry.titleEn, style: AppTypeScale.headline(context)),
                  const SizedBox(height: 8),
                  Text(entry.bodyMdEn.replaceAll(RegExp(r'\*\*|`'), '')),
                  for (final example in entry.examples.take(2))
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        [example['ja'], example['en']]
                            .whereType<String>()
                            .where((part) => part.trim().isNotEmpty)
                            .join('\n'),
                      ),
                    ),
                  const SizedBox(height: 16),
                  FutureBuilder<QuestionItem?>(
                    future: retry,
                    builder: (context, snapshot) {
                      final candidate = snapshot.data;
                      if (candidate == null) return const SizedBox.shrink();
                      return ElevatedButton(
                        onPressed: () =>
                            Navigator.of(sheetContext).pop(candidate),
                        child: const Text('Try a new question'),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
    if (next != null && context.mounted) onPractice(next);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = teachableConcept(question, conceptId: conceptId);
    if (id == null || AppLocalizations.of(context).isBurmese) {
      return const SizedBox.shrink();
    }
    return TextButton(
      onPressed: () => _open(context, ref, id),
      child: const Text('Learn this concept'),
    );
  }
}
