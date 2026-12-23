import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import 'entitlement_repository.dart';

Future<bool> showPaywallSheet(
  BuildContext context,
  WidgetRef ref, {
  String? headline,
}) async {
  await showIosSheet<void>(
    context,
    builder: (sheetContext) => _PaywallSheetBody(
      headline: headline ?? AppLocalizations.of(context).paywallDefaultHeadline,
    ),
  );
  return ref.read(entitlementProvider).isPro;
}

class _PaywallSheetBody extends ConsumerWidget {
  const _PaywallSheetBody({required this.headline});

  final String headline;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.of(context);
    final ent = ref.watch(entitlementProvider);

    ref.listen<EntitlementState>(entitlementProvider, (prev, next) {
      if (prev?.isPro != true && next.isPro && context.mounted) {
        IosHaptics.success();
        Navigator.of(context).pop();
      }
    });

    final l10n = AppLocalizations.of(context);

    final ctaLabel = ent.productPrice != null
        ? '${l10n.subscribeToPro} (${ent.productPrice})'
        : l10n.subscribeToPro;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            headline,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 14),
          for (final feature in l10n.paywallFeatures)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.checkmark,
                    size: 16,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      feature,
                      style: AppTypeScale.subheadline(
                        context,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (ent.errorMessage != null) ...[
            const SizedBox(height: 6),
            Text(
              ent.errorMessage!,
              textAlign: TextAlign.center,
              style: AppTypeScale.caption1(
                context,
                fontWeight: FontWeight.w600,
                color: colors.error,
              ),
            ),
          ],
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: ent.isPurchasing
                ? null
                : () async {
                    IosHaptics.selection();
                    await ref.read(entitlementProvider.notifier).purchasePro();
                  },
            child: ent.isPurchasing
                ? const CupertinoActivityIndicator()
                : Text(ctaLabel),
          ),
          const SizedBox(height: 8),
          if (ent.showRestoreOnOffer)
            TextButton(
              onPressed: ent.isPurchasing
                  ? null
                  : () async {
                      IosHaptics.selection();
                      await ref
                          .read(entitlementProvider.notifier)
                          .restorePurchases();
                    },
              child: Text(l10n.restorePurchasesLabel),
            ),
          TextButton(
            onPressed: ent.isPurchasing
                ? null
                : () => Navigator.of(context).pop(),
            child: Text(l10n.notNowLabel),
          ),
        ],
      ),
    );
  }
}
