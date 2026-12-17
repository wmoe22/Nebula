import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jlpt_n5_mobile/core/l10n/app_localizations.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/features/study_guides/study_hub_repository.dart';
import 'package:jlpt_n5_mobile/features/study_guides/study_hub_screen.dart';

class _VocabRepository extends StudyHubRepository {
  final queries = <String?>[];

  @override
  Future<List<VocabBankEntry>> searchVocab({
    String? query,
    String? confusableGroupId,
    List<String>? words,
  }) async {
    queries.add(query);
    return const [
      VocabBankEntry(
        id: 'kawa',
        surfaceJa: '川',
        readingHiragana: 'かわ',
        pos: 'noun',
        glossEn: 'river',
        glossMy: '',
      ),
    ];
  }
}

void main() {
  testWidgets('Guides and Vocab have separate content and preserve a search', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repo = _VocabRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [studyHubRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: AppTheme.light(useGoogleFonts: false),
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const StudyHubScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Eliminate first'), findsOneWidget);
    expect(find.byType(CupertinoSearchTextField), findsNothing);
    expect(repo.queries, isEmpty);

    await tester.tap(find.text('Vocab'));
    await tester.pumpAndSettle();
    expect(find.text('Eliminate first'), findsNothing);
    expect(find.text('river'), findsOneWidget);
    await tester.enterText(find.byType(CupertinoSearchTextField), 'かわ');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(repo.queries.last, 'かわ');

    await tester.tap(find.text('Guides'));
    await tester.pumpAndSettle();
    expect(find.text('Eliminate first'), findsOneWidget);
    await tester.tap(find.text('Vocab'));
    await tester.pumpAndSettle();
    final field = tester.widget<CupertinoSearchTextField>(
      find.byType(CupertinoSearchTextField),
    );
    expect(field.controller!.text, 'かわ');
    expect(tester.takeException(), isNull);
  });
}
