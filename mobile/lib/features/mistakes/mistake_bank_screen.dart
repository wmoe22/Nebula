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

enum _ReviewWhen { all, due, upcoming }

class MistakeBankScreen extends ConsumerStatefulWidget {
  const MistakeBankScreen({super.key});

  @override
  ConsumerState<MistakeBankScreen> createState() => _MistakeBankScreenState();
}

class _MistakeBankScreenState extends ConsumerState<MistakeBankScreen> {
  SkillType? _selectedSkill;
  _ReviewWhen _when = _ReviewWhen.all;
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  String _skillLabel(SkillType skill, AppLocalizations l10n) {
    return switch (skill) {
      SkillType.vocab => l10n.vocabSkill,
      SkillType.grammar => l10n.grammarSkill,
      SkillType.reading => l10n.readingSkill,
      SkillType.listening => l10n.listeningSkill,
    };
  }

  bool _matches(MistakeEntry entry, String query) {
    final question = entry.question;
    return (_selectedSkill == null || question.skill == _selectedSkill) &&
        (query.isEmpty ||
            [
              question.promptJa,
              question.promptMy,
              question.grammarTag.replaceAll('_', ' '),
              question.correctAnswer,
              ...question.options,
              question.explanationMy,
              question.explanationEn ?? '',
            ].any((value) => value.toLowerCase().contains(query)));
  }

  void _clearFilters() {
    _search.clear();
    setState(() {
      _selectedSkill = null;
      _when = _ReviewWhen.all;
    });
  }

  Future<void> _showFilters(AppLocalizations l10n) async {
    FocusScope.of(context).unfocus();
    var skill = _selectedSkill;
    var when = _when;
    final selection =
        await showIosSheet<({SkillType? skill, _ReviewWhen when})>(
          context,
          title: 'Filter mistakes',
          builder: (sheetContext) => StatefulBuilder(
            builder: (context, update) => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      IosGroupedSection(
                        header: 'Schedule',
                        children: [
                          for (final option in _ReviewWhen.values)
                            IosGroupedRow(
                              title: Text(switch (option) {
                                _ReviewWhen.all => 'Any time',
                                _ReviewWhen.due => 'Due now',
                                _ReviewWhen.upcoming => 'Upcoming',
                              }),
                              trailing: when == option
                                  ? const Icon(CupertinoIcons.checkmark)
                                  : null,
                              onTap: () => update(() => when = option),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sectionGap),
                      IosGroupedSection(
                        header: l10n.skillSectionLabel,
                        children: [
                          for (final option in <SkillType?>[
                            null,
                            ...SkillType.values,
                          ])
                            IosGroupedRow(
                              title: Text(
                                option == null
                                    ? l10n.practiceAllSkillsLabel
                                    : _skillLabel(option, l10n),
                              ),
                              trailing: skill == option
                                  ? const Icon(CupertinoIcons.checkmark)
                                  : null,
                              onTap: () => update(() => skill = option),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(
                      sheetContext,
                    ).pop((skill: skill, when: when)),
                    child: const Text('Apply filters'),
                  ),
                ),
              ],
            ),
          ),
        );
    if (!mounted || selection == null) return;
    setState(() {
      _selectedSkill = selection.skill;
      _when = selection.when;
    });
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
    if (mounted) ref.invalidate(mistakeBankProvider);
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
                          borderRadius: BorderRadius.circular(AppRadius.md),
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
                              style: AppTypeScale.caption1(
                                context,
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
                  final query = l10n.isBurmese
                      ? ''
                      : _search.text.trim().toLowerCase();
                  final when = l10n.isBurmese ? _ReviewWhen.all : _when;
                  final hasFilters =
                      _selectedSkill != null || when != _ReviewWhen.all;
                  final counts = state.dueCountBySkill;
                  final dueItems = when == _ReviewWhen.upcoming
                      ? <MistakeEntry>[]
                      : state.dueItems
                            .where((item) => _matches(item, query))
                            .toList();
                  final upcomingItems = when == _ReviewWhen.due
                      ? <MistakeEntry>[]
                      : state.upcomingItems
                            .where((item) => _matches(item, query))
                            .toList();
                  return ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.fromLTRB(
                      20,
                      12,
                      20,
                      BottomNavGeometry.contentBottomClearance(context),
                    ),
                    children: [
                      if (!l10n.isBurmese) ...[
                        Row(
                          children: [
                            Expanded(
                              child: CupertinoSearchTextField(
                                controller: _search,
                                placeholder: 'Search mistakes',
                                onChanged: (_) => setState(() {}),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(
                                  0,
                                  AppSpacing.minTouchTarget,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                              ),
                              onPressed: () => _showFilters(l10n),
                              icon: const Icon(
                                CupertinoIcons.slider_horizontal_3,
                                size: 17,
                              ),
                              label: Text(hasFilters ? 'Filters on' : 'Filter'),
                            ),
                          ],
                        ),
                      ] else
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
                                    style: AppTypeScale.caption1(context),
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
                                      style: AppTypeScale.caption1(context),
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
                      if (when != _ReviewWhen.upcoming &&
                          (dueItems.isNotEmpty ||
                              (query.isEmpty && !hasFilters) ||
                              l10n.isBurmese))
                        SurfaceCard(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                '${dueItems.length} ${l10n.dueForReview}',
                                style: AppTypeScale.title2(
                                  context,
                                  fontWeight: FontWeight.w700,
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
                                        if (mounted) {
                                          ref.invalidate(mistakeBankProvider);
                                        }
                                      },
                                child: Text(l10n.startReview),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 20),
                      if (dueItems.isEmpty && upcomingItems.isEmpty)
                        IosStateView.empty(
                          title:
                              !l10n.isBurmese &&
                                  (hasFilters || query.isNotEmpty)
                              ? 'No matching mistakes'
                              : l10n.noMistakesDue,
                          actionLabel:
                              !l10n.isBurmese &&
                                  (hasFilters || query.isNotEmpty)
                              ? 'Clear search and filters'
                              : null,
                          onAction:
                              !l10n.isBurmese &&
                                  (hasFilters || query.isNotEmpty)
                              ? _clearFilters
                              : null,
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
      subtitle: Text(
        AppLocalizations.of(context).isBurmese
            ? item.question.explanationMy
            : item.question.explanationEn ?? item.question.explanationMy,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color:
              (isDue
                      ? AppColors.of(context).error
                      : AppColors.of(context).primary)
                  .withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Text(
          dateStr,
          style: AppTypeScale.caption1(
            context,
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
