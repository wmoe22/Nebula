import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app_database.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/bottom_nav_geometry.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../content/content_models.dart';
import '../lesson/lesson_screen.dart';
import 'mistake_bank_repository.dart';

class MistakeBankScreen extends ConsumerStatefulWidget {
  const MistakeBankScreen({super.key});

  @override
  ConsumerState<MistakeBankScreen> createState() => _MistakeBankScreenState();
}

class _MistakeBankScreenState extends ConsumerState<MistakeBankScreen> {
  SkillType? _selectedSkill;

  String _skillLabel(SkillType skill, AppLocalizations l10n) {
    return switch (skill) {
      SkillType.vocab => l10n.vocabSkill,
      SkillType.grammar => l10n.grammarSkill,
      SkillType.reading => l10n.readingSkill,
      SkillType.listening => l10n.listeningSkill,
    };
  }

  Future<void> _practiceItem(BuildContext context, MistakeEntry item) async {
    IosHaptics.light();
    await Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => LessonScreen(
          lessonId: 'mistake_review',
          initialQuestions: [item.question],
          isReviewSession: true,
        ),
      ),
    );
    ref.invalidate(mistakeBankProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final mistakesAsync = ref.watch(mistakeBankProvider);
    final offsetDays = ref.watch(mistakeTimeOffsetDaysProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            IosHeader(
              title: l10n.mistakeBank,
              largeTitle: true,
              trailing: kDebugMode
                  ? CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        IosHaptics.selection();
                        final notifier = ref.read(
                          mistakeTimeOffsetDaysProvider.notifier,
                        );
                        showCupertinoModalPopup<void>(
                          context: context,
                          builder: (sheetContext) => CupertinoActionSheet(
                            title: const Text('Time Control'),
                            actions: [
                              CupertinoActionSheetAction(
                                onPressed: () {
                                  Navigator.of(sheetContext).pop();
                                  notifier.addDays(1);
                                },
                                child: const Text('+1 Day'),
                              ),
                              CupertinoActionSheetAction(
                                onPressed: () {
                                  Navigator.of(sheetContext).pop();
                                  notifier.addDays(3);
                                },
                                child: const Text('+3 Days'),
                              ),
                              CupertinoActionSheetAction(
                                onPressed: () {
                                  Navigator.of(sheetContext).pop();
                                  notifier.addDays(7);
                                },
                                child: const Text('+7 Days'),
                              ),
                              CupertinoActionSheetAction(
                                isDestructiveAction: true,
                                onPressed: () {
                                  Navigator.of(sheetContext).pop();
                                  notifier.reset();
                                },
                                child: const Text('Reset (Today)'),
                              ),
                            ],
                            cancelButton: CupertinoActionSheetAction(
                              onPressed: () => Navigator.of(sheetContext).pop(),
                              child: const Text('Cancel'),
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: offsetDays > 0
                              ? AppColors.of(context).primaryContainer
                              : AppColors.of(context).surfaceHigh,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: offsetDays > 0
                                ? AppColors.of(context).primary
                                : AppColors.of(context).border,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.clock,
                              size: 16,
                              color: offsetDays > 0
                                  ? AppColors.of(context).primary
                                  : AppColors.of(context).textPrimary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              offsetDays == 0 ? 'Today' : '+${offsetDays}d',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: offsetDays > 0
                                    ? AppColors.of(context).primary
                                    : AppColors.of(context).textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : null,
            ),
            Expanded(
              child: mistakesAsync.when(
                loading: () =>
                    const Center(child: CupertinoActivityIndicator()),
                error: (_, _) => IosStateView.error(
                  title: l10n.mistakeBank,
                  message: l10n.loadFailedLabel,
                  onRetry: () => ref.invalidate(mistakeBankProvider),
                ),
                data: (state) {
                  final counts = state.dueCountBySkill;
                  final dueItems = state.dueForSkill(_selectedSkill);
                  final upcomingItems = state.upcomingItems
                      .where(
                        (item) =>
                            _selectedSkill == null ||
                            item.question.skill == _selectedSkill,
                      )
                      .toList();
                  return ListView(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      12,
                      20,
                      BottomNavGeometry.contentBottomClearance(context),
                    ),
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: CupertinoSlidingSegmentedControl<String>(
                          groupValue: _selectedSkill?.name ?? 'all',
                          children: {
                            'all': Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 6,
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  '${l10n.allSkillsFilter} · ${state.dueItems.length}',
                                  maxLines: 1,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ),
                            for (final skill in SkillType.values)
                              skill.name: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 6,
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    '${_skillLabel(skill, l10n)} · ${counts[skill] ?? 0}',
                                    maxLines: 1,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ),
                          },
                          onValueChanged: (val) {
                            if (val == null) return;
                            IosHaptics.selection();
                            setState(() {
                              _selectedSkill = val == 'all'
                                  ? null
                                  : SkillType.values.byName(val);
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      SurfaceCard(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              '${dueItems.length} ${l10n.dueForReview}',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppColors.of(context).streakOrange,
                              ),
                            ),
                            const SizedBox(height: 14),
                            ElevatedButton(
                              onPressed: dueItems.isEmpty
                                  ? null
                                  : () async {
                                      IosHaptics.light();
                                      final questions = dueItems
                                          .map((e) => e.question)
                                          .toList();
                                      await Navigator.of(context).push(
                                        CupertinoPageRoute<void>(
                                          builder: (_) => LessonScreen(
                                            lessonId: 'mistake_review',
                                            initialQuestions: questions,
                                            isReviewSession: true,
                                          ),
                                        ),
                                      );
                                      ref.invalidate(mistakeBankProvider);
                                    },
                              child: Text(l10n.startReview),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (dueItems.isEmpty && upcomingItems.isEmpty)
                        IosStateView.empty(
                          title: l10n.noMistakesDue,
                          icon: CupertinoIcons.checkmark_seal,
                        ),
                      if (dueItems.isNotEmpty)
                        IosGroupedSection(
                          children: [
                            for (final item in dueItems)
                              _MistakeRow(
                                item: item,
                                isDue: true,
                                onTap: () => _practiceItem(context, item),
                              ),
                          ],
                        ),
                      if (upcomingItems.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        IosGroupedSection(
                          header: l10n.upcomingReviews,
                          children: [
                            for (final item in upcomingItems)
                              _MistakeRow(item: item, isDue: false),
                          ],
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MistakeRow extends StatelessWidget {
  const _MistakeRow({required this.item, required this.isDue, this.onTap});

  final MistakeEntry item;
  final bool isDue;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dateStr = AppDatabase.formatDateKey(item.nextReviewAt.toLocal());
    return IosGroupedRow(
      onTap: onTap,
      title: Text(
        item.question.promptJa,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      subtitle: Text(item.question.explanationMy),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color:
              (isDue
                      ? AppColors.of(context).error
                      : AppColors.of(context).primary)
                  .withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          dateStr,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: isDue
                ? AppColors.of(context).error
                : AppColors.of(context).primary,
          ),
        ),
      ),
    );
  }
}
