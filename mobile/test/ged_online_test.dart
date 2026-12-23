import 'package:flutter/material.dart';
import 'package:jlpt_n5_mobile/features/entitlements/entitlement_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/widgets/ios_components.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_controller.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_state.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_source.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

class _CountingCatalog extends FixtureSource {
  _CountingCatalog({this.failures = 0});
  final int failures;
  int calls = 0;

  @override
  Future<List<GedSet>> load() async {
    if (++calls <= failures) throw Exception('Disconnected');
    return super.load();
  }
}

class _ChangingPlan extends EntitlementController {
  @override
  EntitlementState build() =>
      const EntitlementState(isLoading: true, subscriptionStatusKnown: false);

  void confirm({required bool pro}) => state = EntitlementState(isPro: pro);

  @override
  Future<void> refresh() async => confirm(pro: true);
}

class _Learner extends AuthController {
  @override
  AuthState build() => const AuthState.authenticated(userId: 'learner');
}

class _EmptyCatalog extends GedSource {
  _EmptyCatalog(this.failed);
  final bool failed;
  @override
  Future<List<GedSet>> load() async {
    if (failed) throw Exception('Disconnected');
    return [];
  }
}

void main() {
  testWidgets('a transient practice failure retries automatically', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final source = _CountingCatalog(failures: 1);
    await tester.pumpWidget(gedTestApp(source: source));
    await tester.pumpAndSettle();
    expect(source.calls, 2);
    expect(find.text('Full Test'), findsOneWidget);
  });

  for (final trigger in ['startup', 'resume', 'timer']) {
    testWidgets(
      'Pro on $trigger skips diagnostic and reuses the loaded catalog',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final plan = _ChangingPlan();
        final source = _CountingCatalog();
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              entitlementProvider.overrideWith(() => plan),
              gedSourceProvider.overrideWithValue(source),
            ],
            child: const GedPrepApp(home: GedHomePage(accountId: 'fixture')),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));
        expect(find.text('Welcome'), findsNothing);
        expect(find.text('Full Test'), findsNothing);
        if (trigger == 'startup') {
          plan.confirm(pro: true);
        } else {
          plan.confirm(pro: false);
          await tester.pumpAndSettle();
          expect(find.text('Welcome'), findsOneWidget);
          if (trigger == 'resume') {
            tester.binding.handleAppLifecycleStateChanged(
              AppLifecycleState.inactive,
            );
            await tester.pump(const Duration(seconds: 31));
            expect(find.text('Welcome'), findsOneWidget);
            tester.binding.handleAppLifecycleStateChanged(
              AppLifecycleState.resumed,
            );
          } else {
            await tester.pump(const Duration(seconds: 30));
          }
        }
        await tester.pumpAndSettle();
        expect(source.calls, 1);
        expect(find.text('Full Test'), findsOneWidget);
        expect(find.text('Diagnostic Test'), findsNothing);
        expect(find.text('Welcome'), findsNothing);
      },
    );
  }

  for (final failed in [false, true]) {
    testWidgets(
      'Settings and sign out remain accessible on ${failed ? "error" : "empty catalog"}',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authControllerProvider.overrideWith(_Learner.new),
              gedSourceProvider.overrideWithValue(_EmptyCatalog(failed)),
            ],
            child: const GedPrepApp(home: GedHomePage(accountId: 'learner')),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Try again'), findsOneWidget);
        expect(
          find.textContaining(failed ? 'Could not load' : 'No questions'),
          findsOneWidget,
        );
        await tester.tap(find.byTooltip('Settings'));
        await tester.pumpAndSettle();
        for (final label in [
          'Contact support',
          'Privacy policy',
          'Terms of service',
        ]) {
          await tester.scrollUntilVisible(find.text(label), 100);
          final row = find.widgetWithText(IosGroupedRow, label);
          expect(tester.widget<IosGroupedRow>(row).onTap, isNotNull);
        }
        await tester.scrollUntilVisible(find.text('Sign out'), -100);
        await tester.tap(find.text('Sign out'));
        await tester.pumpAndSettle();
        expect(find.text('Sign out'), findsWidgets);
        expect(find.textContaining('Sign out?'), findsOneWidget);
      },
    );
  }
}
