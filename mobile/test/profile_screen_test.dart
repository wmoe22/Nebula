import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_controller.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_state.dart';
import 'package:jlpt_n5_mobile/features/home/main_tab_shell.dart';
import 'package:jlpt_n5_mobile/main.dart';

class _FakeAuthController extends AuthController {
  @override
  AuthState build() =>
      const AuthState.authenticated(email: 'student@example.com');
}

void main() {
  testWidgets(
    'MainTabShell navigates to Profile tab on 320x568 without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      SharedPreferences.setMockInitialValues({
        'onboarding_completed': true,
        'app_locale': 'en',
      });
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            authControllerProvider.overrideWith(_FakeAuthController.new),
          ],
          child: MaterialApp(
            theme: AppTheme.light(useGoogleFonts: false),
            locale: const Locale('en'),
            supportedLocales: const [Locale('my'), Locale('en')],
            localizationsDelegates: const [
              AppLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const MainTabShell(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.text('student@example.com'), findsOneWidget);
      expect(find.text('Offline Content Manager'), findsNothing);
      expect(find.text('Sync Progress'), findsNothing);
      await tester.scrollUntilVisible(find.text('STUDY PLAN'), 200);
      expect(find.text('STUDY PLAN'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('ProfileScreen toggles language and updates daily goal', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'onboarding_completed': true,
      'app_locale': 'en',
      'daily_goal_minutes': 10,
    });
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          authControllerProvider.overrideWith(_FakeAuthController.new),
        ],
        child: const JlptN5App(useGoogleFonts: false),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Daily goal'), 200);
    await tester.drag(find.byType(ListView).last, const Offset(0, -120));
    await tester.pumpAndSettle();
    expect(find.text('10 min'), findsOneWidget);

    await tester.tap(find.text('Daily goal'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('20 min'));
    await tester.tap(find.text('20 min'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('20 min'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Language'), 200);
    await tester.drag(find.byType(ListView).last, const Offset(0, -120));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('မြန်မာ'));
    await tester.pumpAndSettle();

    expect(find.text('ပရိုဖိုင်'), findsAtLeastNWidgets(1));
    expect(find.text('မြန်မာ'), findsOneWidget);
  });
}
