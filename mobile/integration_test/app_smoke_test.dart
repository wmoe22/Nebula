import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:jlpt_n5_mobile/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app boots to auth/onboarding without Supabase config', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: JlptN5App(useGoogleFonts: false)),
    );
    await tester.pumpAndSettle(const Duration(seconds: 10));

    // Without Supabase env the router must land unauthenticated users on
    // the auth (or onboarding) flow — never a blank screen or crash.
    final hasAuthFields = find.byType(TextField).evaluate().length >= 2;
    final hasOnboardingActions = find.textContaining('5').evaluate().isNotEmpty;
    expect(
      hasAuthFields || hasOnboardingActions,
      isTrue,
      reason: 'expected auth fields or onboarding goals on first screen',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('app renders at a small low-end viewport without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320 * 2, 568 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const ProviderScope(child: JlptN5App(useGoogleFonts: false)),
    );
    await tester.pumpAndSettle(const Duration(seconds: 10));

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
