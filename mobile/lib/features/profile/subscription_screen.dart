import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../entitlements/entitlement_repository.dart';
import '../entitlements/pro_benefits.dart';

class SubscriptionScreen extends ConsumerWidget {
  const SubscriptionScreen({super.key});

  Future<void> _openBilling(BuildContext context, Uri link) async {
    try {
      if (await launchUrl(link, mode: LaunchMode.externalApplication)) return;
    } catch (_) {}
    if (context.mounted) {
      IosFeedback.show(
        context,
        message: AppLocalizations.of(context).settingsLinkFailed,
        tone: IosFeedbackTone.error,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final labels = AppLocalizations.of(context);
    final my = labels.isBurmese;
    final account = ref.watch(effectiveEntitlementProvider);
    final busy = account.isLoading || account.isPurchasing;
    final restoreButton = OutlinedButton(
      onPressed: busy
          ? null
          : ref.read(entitlementProvider.notifier).restorePurchases,
      child: Text(labels.restorePurchasesLabel, textAlign: TextAlign.center),
    );
    final known = account.subscriptionStatusKnown && !account.isLoading;
    final plan = switch (account) {
      EntitlementState(isLoading: true) => labels.subscriptionChecking,
      EntitlementState(subscriptionStatusKnown: false) =>
        labels.subscriptionUnknown,
      EntitlementState(isPro: true) => 'Nebula Pro',
      _ => labels.subscriptionFree,
    };
    final price = account.productPrice;
    final expires = account.expiresAt?.toLocal();
    final date = expires == null
        ? null
        : MaterialLocalizations.of(context).formatFullDate(expires);
    return Scaffold(
      appBar: AppBar(title: Text(labels.subscriptionHeader)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              children: [
                SurfaceCard(
                  featured: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        my ? 'လက်ရှိအစီအစဉ်' : 'Current plan',
                        style: AppTypeScale.callout(
                          context,
                          color: NebulaTheme.mint,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        plan,
                        style: AppTypeScale.largeTitle(
                          context,
                          color: NebulaTheme.onBanner,
                        ),
                      ),
                      if (known && account.isPro && date != null)
                        Text(
                          my
                              ? '$date အထိ အသုံးပြုနိုင်သည်'
                              : 'Access until $date',
                          style: AppTypeScale.body(
                            context,
                            color: NebulaTheme.onBanner,
                          ),
                        ),
                      if (known && !account.isPro) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          my
                              ? 'အရည်အချင်းစစ် တစ်ကြိမ် အခမဲ့ ဖြေဆိုပြီး ရလဒ်များကို ပြန်ကြည့်နိုင်ပါသည်။'
                              : '\$0 · One diagnostic and your results.',
                          style: AppTypeScale.callout(
                            context,
                            color: NebulaTheme.onBanner,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (!known && !busy)
                  TextButton(
                    onPressed: () => ref.invalidate(entitlementProvider),
                    child: Text(my ? 'ပြန်စစ်ရန်' : 'Check subscription again'),
                  ),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  my
                      ? 'Nebula Pro အကျိုးခံစားခွင့်များ'
                      : 'Nebula Pro benefits',
                  style: AppTypeScale.title2(context),
                ),
                const SizedBox(height: AppSpacing.md),
                if (known && !account.isPro && kProProductId.isEmpty) ...[
                  const ProPricePreview(),
                  const SizedBox(height: AppSpacing.md),
                ],
                const ProBenefits(),
                const SizedBox(height: AppSpacing.xl),
                if (known && !account.isPro)
                  if (account.storeAvailable &&
                      price != null &&
                      kProProductId.isNotEmpty)
                    FilledButton(
                      onPressed: busy
                          ? null
                          : ref.read(entitlementProvider.notifier).purchasePro,
                      child: Text('${labels.subscribeToPro} · $price'),
                    )
                  else
                    Text(
                      my
                          ? 'လောလောဆယ် စာရင်းသွင်းမှုအသစ် မရနိုင်သေးပါ။'
                          : 'New subscriptions are currently unavailable.',
                      style: AppTypeScale.subheadline(context),
                    ),
                if (busy) const LinearProgressIndicator(),
                if (account.errorMessage case final message?)
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      message,
                      style: AppTypeScale.callout(
                        context,
                        color: AppColors.of(context).error,
                      ),
                    ),
                  ),
                const SizedBox(height: AppSpacing.md),
                if (account.showRestoreOnOffer) restoreButton,
                const SizedBox(height: AppSpacing.xxl),
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: Text(
                    my
                        ? 'ငွေပေးချေမှုနှင့် ပယ်ဖျက်ခြင်း'
                        : 'Billing and cancellation',
                    style: AppTypeScale.headline(context),
                  ),
                  children: [
                    if (!account.showRestoreOnOffer) restoreButton,
                    Text(
                      my
                          ? 'ငွေပေးချေမှု ပြောင်းလဲရန် သို့မဟုတ် ပယ်ဖျက်ရန် ဝယ်ယူခဲ့သည့် စတိုးကို ရွေးပါ။'
                          : 'To change billing or cancel, open the store where you subscribed.',
                      style: AppTypeScale.subheadline(context),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    IosGroupedSection(
                      children: [
                        for (final (name, link) in [
                          (
                            'App Store',
                            Uri.https(
                              'apps.apple.com',
                              '/account/subscriptions',
                            ),
                          ),
                          (
                            'Google Play',
                            Uri.https(
                              'play.google.com',
                              '/store/account/subscriptions',
                            ),
                          ),
                        ])
                          IosGroupedRow(
                            title: Text(name),
                            trailing: const Icon(CupertinoIcons.arrow_up_right),
                            onTap: () => _openBilling(context, link),
                          ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
