import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/main.dart';

void main() {
  testWidgets('Auth screen supports my/en toggle and requires sign in', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'onboarding_completed': true});
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const JlptN5App(useGoogleFonts: false),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('JLPT N5 မြန်မာ'), findsOneWidget);
    expect(find.text('ဝင်မည်'), findsOneWidget);
    expect(find.text('ဧည့်သည်အဖြစ် စတင်မည်'), findsNothing);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('JLPT N5 Prep'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Start as Guest'), findsNothing);
  });
}
