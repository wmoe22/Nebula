import 'package:flutter/cupertino.dart' show CupertinoTextField;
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

  @override
  Future<void> signUpWithEmail(String email, String password) async {
    state = const AuthState.unauthenticated(errorMessage: 'check_email');
  }

  @override
  Future<void> resendConfirmation(String email) async {
    expect(email, 'learner@example.com');
    state = const AuthState.unauthenticated(
      errorMessage: 'over_email_send_rate_limit',
    );
  }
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
          expect(find.bySemanticsLabel('Nebula'), findsOneWidget);
          final context = tester.element(find.text('Nebula GED Prep'));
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

          expect(find.text(labels.welcomeBack), findsOneWidget);
          expect(find.text(labels.gedSignInIntro), findsOneWidget);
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
          expect(find.text(labels.welcome), findsOneWidget);
          expect(find.text(labels.gedSignUpIntro), findsOneWidget);
          await reach(labels.signUp);
          if (AppConfig.hasSupabase) {
            final fields = find.byType(CupertinoTextField);
            await tester.enterText(fields.first, ' learner@example.com ');
            await tester.enterText(fields.last, 'test-password');
            await reach(labels.signUp);
            await tester.tap(find.text(labels.signUp));
            await tester.pumpAndSettle();
            await reach(labels.resendConfirmation);
            await tester.tap(find.text(labels.resendConfirmation));
            await tester.pumpAndSettle();
            expect(
              find.text(labels.authFeedback('over_email_send_rate_limit')),
              findsOneWidget,
            );
            await tester.enterText(fields.first, 'changed@example.com');
            await tester.pumpAndSettle();
            expect(find.text(labels.resendConfirmation), findsNothing);
          }
        },
      );
    }
  }
}
