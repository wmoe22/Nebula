import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_controller.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_state.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_source.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
        await tester.tap(find.text('Sign out'));
        await tester.pumpAndSettle();
        expect(find.text('Sign out'), findsWidgets);
        expect(find.textContaining('Sign out?'), findsOneWidget);
      },
    );
  }
}
