import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/bottom_nav_geometry.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import 'study_guides_repository.dart';
import 'study_hub_repository.dart';

class StudyHubScreen extends ConsumerStatefulWidget {
  const StudyHubScreen({super.key});

  @override
  ConsumerState<StudyHubScreen> createState() => _StudyHubScreenState();
}

class _StudyHubScreenState extends ConsumerState<StudyHubScreen> {
  bool _showVocab = false;
  String _vocabQuery = '';
  final _search = TextEditingController();
  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _updateQuery(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted && _vocabQuery != value.trim()) {
        setState(() => _vocabQuery = value.trim());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final splitTabs = !l10n.isBurmese;
    final showGuides = splitTabs ? !_showVocab : _vocabQuery.isEmpty;
    final guidesAsync = showGuides ? ref.watch(studyGuidesProvider) : null;
    final vocabAsync = (!splitTabs || _showVocab)
        ? ref.watch(vocabSearchProvider(_vocabQuery))
        : null;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            IosHeader(title: l10n.tabStudyHub, largeTitle: true),
            if (splitTabs)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: SizedBox(
                  width: double.infinity,
                  child: CupertinoSlidingSegmentedControl<bool>(
                    groupValue: _showVocab,
                    backgroundColor: colors.surfaceHigh,
                    thumbColor: colors.surfaceLow,
                    children: {
                      for (final (vocab, label) in [
                        (false, l10n.strategyGuidesTitle),
                        (true, l10n.vocabBankTitle),
                      ])
                        vocab: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(label),
                        ),
                    },
                    onValueChanged: (vocab) {
                      if (vocab == null || vocab == _showVocab) return;
                      FocusScope.of(context).unfocus();
                      setState(() => _showVocab = vocab);
                    },
                  ),
                ),
              ),
            if (splitTabs && _showVocab)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
                child: CupertinoSearchTextField(
                  controller: _search,
                  placeholder: l10n.vocabSearchPlaceholder,
                  onChanged: _updateQuery,
                ),
              ),
            Expanded(
              child: CustomScrollView(
                key: ValueKey(splitTabs && _showVocab),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  CupertinoSliverRefreshControl(
                    onRefresh: () async {
                      if (guidesAsync != null) {
                        ref.invalidate(studyGuidesProvider);
                      }
                      if (vocabAsync != null) {
                        ref.invalidate(vocabSearchProvider(_vocabQuery));
                      }
                    },
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.screenHorizontal,
                      8,
                      AppSpacing.screenHorizontal,
                      BottomNavGeometry.contentBottomClearance(context),
                    ),
                    sliver: SliverList.list(
                      children: [
                        if (!splitTabs) ...[
                          CupertinoSearchTextField(
                            controller: _search,
                            placeholder: l10n.vocabSearchPlaceholder,
                            onChanged: _updateQuery,
                          ),
                          const SizedBox(height: AppSpacing.sectionGap),
                        ],
                        if (guidesAsync != null)
                          guidesAsync.when(
                            loading: () => const IosStateView.loading(),
                            error: (_, _) => IosStateView.error(
                              title: l10n.strategyGuidesTitle,
                              message: l10n.loadFailedLabel,
                              onRetry: () =>
                                  ref.invalidate(studyGuidesProvider),
                            ),
                            data: (guides) {
                              if (guides.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppSpacing.sectionGap,
                                ),
                                child: IosGroupedSection(
                                  header: splitTabs
                                      ? null
                                      : l10n.strategyGuidesTitle,
                                  children: [
                                    for (final guide in guides)
                                      IosGroupedRow(
                                        title: Text(
                                          guide.titleFor(
                                            isBurmese: l10n.isBurmese,
                                          ),
                                        ),
                                        subtitle: Text(
                                          guide.summaryFor(
                                            isBurmese: l10n.isBurmese,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        onTap: () => _openGuide(context, guide),
                                      ),
                                  ],
                                ),
                              );
                            },
                          ),
                        if (vocabAsync != null)
                          vocabAsync.when(
                            loading: () => const IosStateView.loading(),
                            error: (_, _) => IosStateView.error(
                              title: l10n.vocabBankTitle,
                              message: l10n.loadFailedLabel,
                              onRetry: () => ref.invalidate(
                                vocabSearchProvider(_vocabQuery),
                              ),
                            ),
                            data: (entries) {
                              if (entries.isEmpty) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: Text(
                                    l10n.noVocabMatches,
                                    style: AppTypeScale.footnote(
                                      context,
                                      color: colors.textMuted,
                                    ),
                                  ),
                                );
                              }
                              return IosGroupedSection(
                                header: splitTabs ? null : l10n.vocabBankTitle,
                                children: [
                                  for (final v in entries)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 12,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  v.surfaceJa,
                                                  style: AppTypeScale.callout(
                                                    context,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Flexible(
                                                child: Text(
                                                  v.readingHiragana,
                                                  style: AppTypeScale.footnote(
                                                    context,
                                                    color: colors.textSecondary,
                                                  ),
                                                ),
                                              ),
                                              const Spacer(),
                                              if (v.pos.isNotEmpty)
                                                Text(
                                                  v.pos,
                                                  style: AppTypeScale.caption1(
                                                    context,
                                                    color: colors.textMuted,
                                                  ),
                                                ),
                                            ],
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            l10n.isBurmese &&
                                                    v.glossMy.isNotEmpty
                                                ? '${v.glossMy} · ${v.glossEn}'
                                                : v.glossEn,
                                            style: AppTypeScale.footnote(
                                              context,
                                              color: colors.textSecondary,
                                            ),
                                          ),
                                          if (v
                                              .confusableNoteEn
                                              .isNotEmpty) ...[
                                            const SizedBox(height: 3),
                                            Text(
                                              '${l10n.trapNoteLabel}: ${l10n.isBurmese && v.confusableNoteMy.isNotEmpty ? v.confusableNoteMy : v.confusableNoteEn}',
                                              style: AppTypeScale.caption1(
                                                context,
                                                color: colors.textMuted,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openGuide(BuildContext context, StudyGuideEntry guide) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final categoryLabel = switch (guide.category) {
      'elimination' => l10n.isBurmese ? 'ဖယ်ရှားခြင်း' : 'Elimination',
      'distractor_patterns' => l10n.isBurmese ? 'ထောင်ချောက်' : 'Traps',
      'time_management' => l10n.isBurmese ? 'အချိန်' : 'Time',
      'guessing' ||
      'skip_strategy' => l10n.isBurmese ? 'ကျော်ရန်' : 'Skip & guess',
      _ => l10n.isBurmese ? 'နည်းဗျူဟာ' : 'Strategy',
    };
    IosHaptics.selection();
    showIosSheet<void>(
      context,
      builder: (sheetCtx) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              categoryLabel,
              style: AppTypeScale.caption1(
                context,
                fontWeight: FontWeight.w600,
                color: colors.textMuted,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              guide.titleFor(isBurmese: l10n.isBurmese),
              style: Theme.of(
                sheetCtx,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Text(
              guide.bodyFor(isBurmese: l10n.isBurmese),
              style: AppTypeScale.subheadline(context),
            ),
          ],
        ),
      ),
    );
  }
}
