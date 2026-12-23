import 'package:flutter/cupertino.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';

class ProBenefits extends StatelessWidget {
  const ProBenefits({super.key});

  @override
  Widget build(BuildContext context) {
    final my = AppLocalizations.of(context).isBurmese;
    final accents = NebulaTheme.accents(context);
    final benefits = [
      (
        CupertinoIcons.chart_bar,
        accents.teal,
        my
            ? 'ခန့်မှန်းအခြေခံရမှတ်ကို ကြည့်ရန်'
            : 'See your estimated baseline out of 200',
      ),
      (
        CupertinoIcons.square_grid_2x2,
        accents.violet,
        my ? 'GED လေးဘာသာလုံး လေ့ကျင့်ရန်' : 'Practice all four GED subjects',
      ),
      (
        CupertinoIcons.timer,
        accents.amber,
        my ? 'အချိန်သတ်မှတ်၍ စမ်းဖြေရန်' : 'Take timed tests',
      ),
      (
        CupertinoIcons.arrow_counterclockwise,
        accents.coral,
        my
            ? 'မှားခဲ့သော မေးခွန်းများ ပြန်လေ့ကျင့်ရန်'
            : 'Review missed questions',
      ),
      (
        CupertinoIcons.book,
        accents.teal,
        my ? 'လေ့လာနည်း လမ်းညွှန်များ ဖတ်ရန်' : 'Read study guides',
      ),
    ];
    return SurfaceCard(
      child: Column(
        spacing: AppSpacing.lg,
        children: [
          for (final (icon, color, label) in benefits)
            Row(
              children: [
                AccentIcon(icon, color: color),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(label, style: AppTypeScale.callout(context)),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// Matches the example prices in the landing page's Overview.tsx.
/// Never use preview prices to initiate a purchase.
class ProPricePreview extends StatelessWidget {
  const ProPricePreview({super.key});

  @override
  Widget build(BuildContext context) {
    final my = AppLocalizations.of(context).isBurmese;
    return SurfaceCard(
      featured: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            my ? 'နမူနာစျေးနှုန်းများ (USD)' : 'Example prices (USD)',
            style: AppTypeScale.callout(context, color: NebulaTheme.mint),
          ),
          for (final (period, amount) in [
            (my ? 'လစဉ်' : 'Monthly', r'$9.99'),
            (my ? 'နှစ်စဉ်' : 'Yearly', r'$79.99'),
          ])
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.sm,
              children: [
                Text(
                  period,
                  style: AppTypeScale.body(
                    context,
                    color: NebulaTheme.onBanner,
                  ),
                ),
                Text(
                  amount,
                  style: AppTypeScale.title2(
                    context,
                    color: NebulaTheme.onBanner,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
