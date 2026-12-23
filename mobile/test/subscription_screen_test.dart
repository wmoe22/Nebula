import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/entitlements/entitlement_repository.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:jlpt_n5_mobile/features/profile/subscription_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Account extends EntitlementController {
  _Account(this.initial);
  final EntitlementState initial;
  @override
  EntitlementState build() => initial;
}

void main() {
  for (final plan in ['first purchase', 'active', 'expired']) {
    final pro = plan == 'active';
    testWidgets('Subscription shows account and billing options, $plan', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'app_locale': 'en'});
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 568);
      addTearDown(tester.view.reset);
      final account = EntitlementState(
        isPro: pro,
        expiresAt: switch (plan) {
          'active' => DateTime.now().add(const Duration(days: 30)),
          'expired' => DateTime.now().subtract(const Duration(days: 1)),
          _ => null,
        },
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            entitlementProvider.overrideWith(() => _Account(account)),
          ],
          child: const GedPrepApp(home: SubscriptionScreen()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(pro ? 'Nebula Pro' : 'Free'), findsOneWidget);
      expect(
        find.textContaining('Access until'),
        pro ? findsOneWidget : findsNothing,
      );
      if (!pro && kProProductId.isEmpty) {
        expect(find.text(r'$9.99'), findsOneWidget);
        expect(find.text(r'$79.99'), findsOneWidget);
      }
      await tester.scrollUntilVisible(
        find.text('Billing and cancellation'),
        220,
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Restore purchases'),
        plan == 'first purchase' ? findsNothing : findsOneWidget,
      );
      expect(find.text('Google Play'), findsNothing);
      await tester.tap(find.text('Billing and cancellation'));
      await tester.pumpAndSettle();
      expect(find.text('Restore purchases'), findsOneWidget);
      expect(find.text('Google Play'), findsOneWidget);
      expect(find.text('App Store'), findsOneWidget);
    });
  }
}
