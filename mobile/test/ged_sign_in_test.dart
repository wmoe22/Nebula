import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/config/app_config.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_controller.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_screen.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_state.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Guest extends AuthController {
  @override
  AuthState build() => const AuthState.unauthenticated();
}

void main() {
  for (final language in ['en', 'my']) {
    for (final mode in [Brightness.light, Brightness.dark]) {
      testWidgets(
        'GED sign-in at 200% on a small phone in $language, ${mode.name}',
        (tester) async {
          tester.view.devicePixelRatio = 1;
          tester.view.physicalSize = const Size(320, 568);
          tester.platformDispatcher.textScaleFactorTestValue = 2;
          addTearDown(tester.view.reset);
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          SharedPreferences.setMockInitialValues({
            'app_locale': language,
            'app_theme_mode': mode.name,
          });
          await tester.pumpWidget(
            ProviderScope(
              overrides: [authControllerProvider.overrideWith(_Guest.new)],
              child: const GedPrepApp(
                home: AuthScreen(presentation: AuthPresentation.ged),
              ),
            ),
          );
          await tester.pumpAndSettle();
          final context = tester.element(find.text('GED Prep'));
          expect(Theme.of(context).brightness, mode);
          expect(Localizations.localeOf(context).languageCode, language);
          final labels = AppLocalizations.of(context);
          Future<void> reach(String label) async {
            final target = find.text(label);
            await Scrollable.ensureVisible(
              tester.element(target),
              alignment: .5,
            );
            await tester.pumpAndSettle();
            expect(target.hitTestable(), findsOneWidget);
          }

          await reach(labels.signIn);
          if (AppConfig.hasSupabase) {
            await reach(labels.forgotPassword);
            await tester.tap(find.text(labels.forgotPassword));
            await tester.pumpAndSettle();
            expect(find.text(labels.resetPassword), findsOneWidget);
            expect(find.byType(BackButton), findsOneWidget);
            await tester.tap(find.byType(BackButton));
            await tester.pumpAndSettle();
          }
          await reach(labels.switchToSignUp);
          await tester.tap(find.text(labels.switchToSignUp));
          await tester.pumpAndSettle();
          await reach(labels.signUp);
        },
      );
    }
  }
}
