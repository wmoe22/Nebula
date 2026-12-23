part of '../ged_app.dart';

final _gedProProvider = effectiveEntitlementProvider.select(
  (state) => state.isPro,
);

class _GedAccessPage extends ConsumerStatefulWidget {
  const _GedAccessPage({
    required this.progress,
    required this.items,
    required this.onStart,
    required this.onRetrySave,
  });

  final GedProgress progress;
  final List<GedDiagnosticItem> items;
  final ValueChanged<List<GedDiagnosticItem>> onStart;
  final VoidCallback? onRetrySave;

  @override
  ConsumerState<_GedAccessPage> createState() => _GedAccessPageState();
}

class _GedAccessPageState extends ConsumerState<_GedAccessPage> {
  bool _showSubjects = false;

  @override
  Widget build(BuildContext context) {
    final progress = widget.progress;
    final items = widget.items;
    final onRetrySave = widget.onRetrySave;
    final l10n = AppLocalizations.of(context);
    final access = ref.watch(effectiveEntitlementProvider);
    final completed =
        progress.diagnosticCompleted || access.diagnosticCompleted;
    final correct = progress.diagnosticCorrect;
    final total = progress.diagnosticTotal ?? 12;
    final run = progress.runs['diagnostic'];
    final counts = <GedSubject, int>{};
    for (final item in items) {
      counts.update(item.subject, (count) => count + 1, ifAbsent: () => 1);
    }
    final colors = AppColors.of(context);
    final firstRun = !completed && run == null;
    final subjects = firstRun && _showSubjects;
    void back() => setState(() => _showSubjects = false);
    return PopScope(
      canPop: !subjects,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && subjects) back();
      },
      child: Scaffold(
        body: SafeArea(
          child: _PageWidth(
            child: ListView(
              key: ValueKey((completed, subjects, run != null)),
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.xl,
                AppSpacing.xxl,
              ),
              children: [
                Row(
                  children: [
                    if (subjects)
                      BackButton(onPressed: back)
                    else
                      Transform.translate(
                        offset: const Offset(-12, 0),
                        child: const AppLogo(size: 56),
                      ),
                    if (completed) ...[
                      const Spacer(),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, AppSpacing.minTouchTarget),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                          ),
                        ),
                        onPressed: () => _showGedPaywall(
                          context,
                          showBaseline: correct != null,
                        ),
                        icon: const Icon(CupertinoIcons.sparkles, size: 18),
                        label: const Text('Pro'),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      IconButton(
                        tooltip: l10n.preferencesHeader,
                        icon: const Icon(CupertinoIcons.gear),
                        onPressed: () =>
                            Navigator.of(context).push<void>(SettingsRoute()),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
                if (firstRun) ...[
                  Semantics(
                    label: l10n._gedCopy(
                      subjects ? 'Step 2 of 2' : 'Step 1 of 2',
                      subjects ? 'အဆင့် ၂/၂' : 'အဆင့် ၁/၂',
                    ),
                    child: LinearProgressIndicator(
                      value: subjects ? 1 : .5,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                ],
                Semantics(
                  header: true,
                  child: Text(
                    completed
                        ? l10n._gedCopy(
                            'Diagnostic results',
                            'အရည်အချင်းစစ် ရလဒ်',
                          )
                        : subjects
                        ? l10n._gedCopy('Your diagnostic', 'အရည်အချင်းစစ်')
                        : run == null
                        ? l10n.welcome
                        : l10n.welcomeBack,
                    style: AppTypeScale.pageTitle(context),
                  ),
                ),
                SizedBox(height: completed ? AppSpacing.xl : AppSpacing.sm),
                if (completed) ...[
                  if (correct == null)
                    Text(
                      l10n._gedCopy(
                        'Your diagnostic is complete. Detailed results are saved on the device you used.',
                        'အရည်အချင်းစစ် ဖြေဆိုပြီးပါပြီ။ ရလဒ်များကို ဖြေဆိုခဲ့သော စက်တွင် သိမ်းထားသည်။',
                      ),
                    ),
                  if (correct != null) ...[
                    Text(
                      l10n._gedCopy(
                        '$correct of $total correct',
                        '$total ခုအနက် $correct ခု မှန်သည်',
                      ),
                      style: AppTypeScale.title2(context),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _BaselineCard(correct: correct, total: total),
                  ],
                  if (onRetrySave != null)
                    TextButton(
                      onPressed: onRetrySave,
                      child: Text(
                        l10n._gedCopy(
                          'Retry saving progress',
                          'တိုးတက်မှုမှတ်တမ်း ပြန်သိမ်းမည်',
                        ),
                      ),
                    ),
                ] else if (firstRun && !subjects) ...[
                  Text(
                    l10n._gedCopy(
                      'Start with a free diagnostic to see where to focus your GED prep.',
                      'ဘယ်ဘာသာကို ဦးစားပေးလေ့လာရမလဲ သိနိုင်ဖို့ အခမဲ့ အရည်အချင်းစစ်နဲ့ စတင်ပါ။',
                    ),
                    style: AppTypeScale.body(
                      context,
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  SurfaceCard(
                    child: Column(
                      spacing: AppSpacing.xl,
                      children: [
                        for (final (icon, accent, copy) in [
                          (
                            CupertinoIcons.clock,
                            NebulaTheme.accents(context).violet,
                            l10n._gedCopy(
                              'Take the test at your own pace. You can pause and come back.',
                              'အချိန်မကန့်သတ်ပါ။ ခေတ္တရပ်ပြီး ဆက်ဖြေနိုင်သည်။',
                            ),
                          ),
                          (
                            CupertinoIcons.check_mark_circled,
                            NebulaTheme.accents(context).teal,
                            l10n._gedCopy(
                              'See how many questions you got right for free.',
                              'အဖြေမှန် အရေအတွက်ကို အခမဲ့ ကြည့်ပါ။',
                            ),
                          ),
                        ])
                          Row(
                            children: [
                              AccentIcon(icon, color: accent),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Text(
                                  copy,
                                  style: AppTypeScale.callout(context),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  FilledButton(
                    onPressed: () => setState(() => _showSubjects = true),
                    child: Text(l10n.nextQuestion),
                  ),
                ] else ...[
                  Text(
                    run == null
                        ? l10n._gedCopy(
                            'Here’s what you’ll cover. There’s no time limit.',
                            'ပါဝင်သော ဘာသာရပ်များကို ကြည့်ပါ။ အချိန်မကန့်သတ်ပါ။',
                          )
                        : l10n._gedCopy(
                            'Continue your free diagnostic where you left off.',
                            'အရည်အချင်းစစ်ကို ရပ်ခဲ့သည့်နေရာမှ ဆက်ဖြေပါ။',
                          ),
                    style: AppTypeScale.body(
                      context,
                      color: colors.textSecondary,
                    ),
                  ),
                  if (counts.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xxl),
                    Text(
                      l10n._gedCopy(
                        'Questions by subject',
                        'ဘာသာရပ်အလိုက် မေးခွန်းအရေအတွက်',
                      ),
                      style: AppTypeScale.title2(context),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    IosGroupedSection(
                      children: [
                        for (final entry in counts.entries)
                          IosGroupedRow(
                            leading: _SubjectBadge(entry.key),
                            title: Text(entry.key.shortTitle),
                            trailing: Text(
                              '${entry.value}',
                              style: AppTypeScale.callout(
                                context,
                                color: colors.textSecondary,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  _PracticeAction(
                    primary: items.isNotEmpty,
                    icon: Icons.assignment_turned_in_outlined,
                    title: run != null
                        ? l10n._gedCopy('Resume test', 'ဆက်ဖြေမည်')
                        : l10n._gedCopy(
                            'Start diagnostic',
                            'အရည်အချင်းစစ် စမည်',
                          ),
                    description: items.isEmpty
                        ? l10n._gedCopy(
                            'No diagnostic questions available.',
                            'အရည်အချင်းစစ် မေးခွန်းများ မရရှိနိုင်သေးပါ။',
                          )
                        : run != null
                        ? l10n._gedCopy(
                            'Question ${run.position + 1} of ${items.length}',
                            'မေးခွန်း ${items.length} ခုအနက် ${run.position + 1} ခုမြောက်',
                          )
                        : l10n._gedCopy(
                            items.length == 1
                                ? '1 question · Untimed'
                                : '${items.length} questions · Untimed',
                            'မေးခွန်း ${items.length} ခု · အချိန်မကန့်သတ်ပါ',
                          ),
                    onTap: items.isEmpty || access.isLoading
                        ? null
                        : () => widget.onStart(items),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
                if (access.isLoading)
                  const LinearProgressIndicator()
                else if (completed) ...[
                  if (!access.subscriptionStatusKnown)
                    TextButton(
                      onPressed: () => ref.invalidate(entitlementProvider),
                      child: Text(
                        l10n._gedCopy(
                          'Check subscription again',
                          'စာရင်းသွင်းမှု ပြန်စစ်ရန်',
                        ),
                      ),
                    ),
                  if (correct == null) const _GedProOffer(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _showGedPaywall(
  BuildContext context, {
  bool showBaseline = false,
}) => showIosSheet<void>(
  context,
  builder: (_) => SingleChildScrollView(
    padding: const EdgeInsets.all(AppSpacing.xl),
    child: _GedProOffer(sheet: true, showBaseline: showBaseline),
  ),
);

class _GedProOffer extends ConsumerWidget {
  const _GedProOffer({this.sheet = false, this.showBaseline = false});
  final bool showBaseline;
  final bool sheet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final access = ref.watch(effectiveEntitlementProvider);
    if (sheet) {
      ref.listen(_gedProProvider, (_, pro) {
        if (pro && ModalRoute.of(context)?.isCurrent == true) {
          Navigator.of(context).pop();
        }
      });
    }
    final price = access.productPrice;
    final busy = access.isPurchasing || access.isLoading;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text('Nebula Pro', style: AppTypeScale.largeTitle(context)),
        if (kProProductId.isEmpty) const ProPricePreview(),
        Text(
          showBaseline
              ? l10n._gedCopy(
                  'Reveal your estimated baseline and practice all four subjects with timed tests and study guides.',
                  'ခန့်မှန်းအခြေခံရမှတ်ကို ကြည့်ပြီး ဘာသာရပ်လေးခုလုံးကို အချိန်သတ်မှတ် စာမေးပွဲများ၊ လမ်းညွှန်များဖြင့် လေ့ကျင့်ပါ။',
                )
              : l10n._gedCopy(
                  'Unlock all four GED subjects, timed tests, mistake review and study guides.',
                  'GED ဘာသာရပ် လေးခုလုံး၊ အချိန်သတ်မှတ် စာမေးပွဲများ၊ အမှားပြန်လေ့ကျင့်ခြင်းနှင့် လေ့လာနည်း လမ်းညွှန်များကို အသုံးပြုနိုင်ပါမည်။',
                ),
          style: AppTypeScale.body(context),
        ),
        if (price != null && access.storeAvailable && kProProductId.isNotEmpty)
          ElevatedButton(
            onPressed: busy
                ? null
                : ref.read(entitlementProvider.notifier).purchasePro,
            child: Text('${l10n.subscribeToPro} · $price'),
          )
        else if (!busy)
          Text(
            l10n._gedCopy(
              'New subscriptions are currently unavailable.',
              'လောလောဆယ် စာရင်းသွင်းမှုအသစ် မရနိုင်သေးပါ။',
            ),
            style: AppTypeScale.subheadline(context),
          ),
        if (busy) const LinearProgressIndicator(),
        if (access.errorMessage case final message?)
          Text(
            message,
            style: AppTypeScale.subheadline(
              context,
              color: AppColors.of(context).error,
            ),
          ),
        if (access.showRestoreOnOffer)
          OutlinedButton(
            onPressed: busy
                ? null
                : ref.read(entitlementProvider.notifier).restorePurchases,
            child: Text(l10n.restorePurchasesLabel),
          ),
        if (sheet)
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.notNowLabel),
          ),
      ],
    );
  }
}

// A linear practice scale. This is not an official GED raw-score conversion.
int _nebulaBaseline(int correct, int total) =>
    100 + (100 * correct.clamp(0, total) / total).round();

class _BaselineCard extends ConsumerWidget {
  const _BaselineCard({required this.correct, required this.total});
  final int correct;
  final int total;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pro = ref.watch(_gedProProvider);
    if (!pro) {
      return _PracticeButton(
        primary: true,
        onTap: () => _showGedPaywall(context, showBaseline: true),
        child: const _BaselineContent(),
      );
    }
    return SurfaceCard(
      featured: true,
      child: _BaselineContent(score: _nebulaBaseline(correct, total)),
    );
  }
}

class _BaselineContent extends StatelessWidget {
  const _BaselineContent({this.score});
  final int? score;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final style = AppTypeScale.largeTitle(context, color: NebulaTheme.onBanner);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(
          l10n._gedCopy(
            'Estimated Nebula baseline',
            'Nebula ခန့်မှန်းအခြေခံရမှတ်',
          ),
          style: AppTypeScale.headline(context, color: NebulaTheme.mint),
        ),
        if (score == null)
          ExcludeSemantics(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                // The true value is never placed in the locked widget tree.
                ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: Text('•••', style: style),
                ),
                Text(' / 200', style: style),
                const SizedBox(width: AppSpacing.md),
                const Icon(
                  CupertinoIcons.lock_fill,
                  color: NebulaTheme.mint,
                  size: 18,
                ),
              ],
            ),
          )
        else
          Text('$score / 200', style: style),
        Text(
          score == null
              ? l10n._gedCopy(
                  'Unlock your score with Nebula Pro',
                  'Nebula Pro ဖြင့် ရမှတ်ကို ကြည့်ပါ။',
                )
              : l10n._gedCopy(
                  'We scale your correct answers from 100 to 200. This is a practice estimate, not an official GED score.',
                  'အဖြေမှန် အချိုးအလိုက် ၁၀၀ မှ ၂၀၀ အထိ ခန့်မှန်းထားသည်။ တရားဝင် GED ရမှတ် မဟုတ်ပါ။',
                ),
          style: AppTypeScale.subheadline(context, color: NebulaTheme.onBanner),
        ),
      ],
    );
  }
}
