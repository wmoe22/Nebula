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
  String _vocabQuery = '';
  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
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
    final guidesAsync = ref.watch(studyGuidesProvider);
    final vocabAsync = ref.watch(vocabSearchProvider(_vocabQuery));

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            IosHeader(title: l10n.tabStudyHub, largeTitle: true),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  CupertinoSliverRefreshControl(
                    onRefresh: () async {
                      ref.invalidate(studyGuidesProvider);
                      ref.invalidate(vocabSearchProvider(_vocabQuery));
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
                        CupertinoSearchTextField(
                          placeholder: l10n.vocabSearchPlaceholder,
                          onChanged: _updateQuery,
                        ),
                        const SizedBox(height: AppSpacing.sectionGap),
                        if (_vocabQuery.isNotEmpty)
                          const SizedBox.shrink()
                        else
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
                                  header: l10n.strategyGuidesTitle,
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
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: colors.textMuted,
                                  ),
                                ),
                              );
                            }
                            return IosGroupedSection(
                              header: l10n.vocabBankTitle,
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
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Text(
                                                v.readingHiragana,
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  color: colors.textSecondary,
                                                ),
                                              ),
                                            ),
                                            const Spacer(),
                                            if (v.pos.isNotEmpty)
                                              Text(
                                                v.pos,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: colors.textMuted,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          l10n.isBurmese && v.glossMy.isNotEmpty
                                              ? '${v.glossMy} · ${v.glossEn}'
                                              : v.glossEn,
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: colors.textSecondary,
                                          ),
                                        ),
                                        if (v.confusableNoteEn.isNotEmpty) ...[
                                          const SizedBox(height: 3),
                                          Text(
                                            '${l10n.trapNoteLabel}: ${l10n.isBurmese && v.confusableNoteMy.isNotEmpty ? v.confusableNoteMy : v.confusableNoteEn}',
                                            style: TextStyle(
                                              fontSize: 12,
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
              style: TextStyle(
                fontSize: 12,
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
              style: const TextStyle(fontSize: 15, height: 1.55),
            ),
          ],
        ),
      ),
    );
  }
}
