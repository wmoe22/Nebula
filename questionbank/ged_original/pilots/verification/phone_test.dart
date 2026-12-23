import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PilotBundle extends CachingAssetBundle {
  PilotBundle(this.catalog, this.asset, this.figurePath);

  final Object catalog;
  final String? asset;
  final String? figurePath;

  @override
  Future<ByteData> load(String key) async {
    if (key == 'assets/ged/practice_sets.json') {
      return ByteData.sublistView(
        Uint8List.fromList(utf8.encode(jsonEncode(catalog))),
      );
    }
    if (key == asset) {
      return ByteData.sublistView(File(figurePath!).readAsBytesSync());
    }
    return rootBundle.load(key);
  }
}

void main() {
  final run = Platform.environment['GED_PILOT_RUN']!;
  final batch = Platform.environment['GED_PILOT_BATCH'] ?? 'submission';
  final cases =
      jsonDecode(
            File('$run/verification/$batch-fixtures.json').readAsStringSync(),
          )
          as List<dynamic>;

  for (final item in cases.cast<Map<String, dynamic>>()) {
    final slot = item['slot'] as String;
    testWidgets('$slot at 320 logical pixels', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final dark = Platform.environment['GED_PILOT_DARK'] == '1';
      tester.platformDispatcher.platformBrightnessTestValue = dark
          ? Brightness.dark
          : Brightness.light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      if (dark) {
        tester.platformDispatcher.textScaleFactorTestValue = 1.2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      }
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 800);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final bundle = PilotBundle(
        item['catalog'] as Object,
        item['asset'] as String?,
        item['figurePath'] as String?,
      );
      final catalog = await loadGedSets(bundle);
      final subject = GedSubject.values.byName(item['subject'] as String);
      final question = catalog
          .singleWhere((set) => set.subject == subject)
          .questions
          .singleWhere((question) => question.id == item['id']);
      final solution = question.solution;
      final probes = item['probes'] as Map<String, dynamic>;
      for (final probe in probes.entries) {
        expect(solution.assess(probe.key).name, probe.value);
        print('$slot scoring "${probe.key}" → ${probe.value}');
      }

      final font = FontLoader('Geist')
        ..addFont(rootBundle.load('assets/fonts/Geist-Variable.ttf'));
      await tester.runAsync(font.load);
      final screenshot = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: screenshot,
          child: DefaultAssetBundle(
            bundle: bundle,
            child: const ProviderScope(child: GedPrepApp()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      Future<void> tap(Finder finder) async {
        await tester.ensureVisible(finder);
        await tester.pumpAndSettle();
        await tester.tap(finder);
        await tester.pumpAndSettle();
      }

      Future<void> save(String suffix) async {
        await tester.runAsync(() async {
          final boundary =
              screenshot.currentContext!.findRenderObject()
                  as RenderRepaintBoundary;
          final image = boundary.toImageSync(pixelRatio: 1);
          final bytes = (await image.toByteData(
            format: ui.ImageByteFormat.png,
          ))!;
          File(
            '$run/verification/$batch-$slot$suffix${dark ? '-dark' : ''}.png',
          ).writeAsBytesSync(bytes.buffer.asUint8List());
          image.dispose();
        });
      }

      void checkText(Finder finder) {
        expect(finder, findsOneWidget);
        final paragraph = tester.renderObject<RenderParagraph>(finder);
        expect(paragraph.didExceedMaxLines, isFalse);
        final bounds = tester.getRect(finder);
        expect(bounds.left, greaterThanOrEqualTo(0));
        expect(bounds.right, lessThanOrEqualTo(320));
        for (final box in paragraph.getBoxesForSelection(
          TextSelection(
            baseOffset: 0,
            extentOffset: paragraph.text.toPlainText().length,
          ),
        )) {
          expect(bounds.left + box.left, greaterThanOrEqualTo(0));
          expect(bounds.left + box.right, lessThanOrEqualTo(320));
        }
      }

      final tab = switch (subject) {
        GedSubject.math => 'Math',
        GedSubject.languageArts => 'RLA',
        GedSubject.science => 'Science',
        GedSubject.socialStudies => 'Social',
      };
      await tap(find.widgetWithText(FilledButton, tab));
      await tap(find.text('Mixed practice · all topics'));
      await tap(find.text('New questions · 1'));

      final pageScroll = find.byType(Scrollable).first;
      Future<void> resetScroll() async {
        tester.state<ScrollableState>(pageScroll).position.jumpTo(0);
        await tester.pumpAndSettle();
      }

      Future<void> reveal(Finder finder) async {
        await tester.scrollUntilVisible(finder, 240, scrollable: pageScroll);
        await tester.pumpAndSettle();
      }

      await save('');
      if (item['passage'] case final String passage) {
        final stimulus = find.text(passage);
        await reveal(stimulus);
        checkText(stimulus);
        print('$slot full passage bounds ${tester.getSize(stimulus)}');
      }
      if (bundle.asset case final String asset) {
        await resetScroll();
        final figure = find.byWidgetPredicate(
          (widget) =>
              widget is Image &&
              widget.image is AssetImage &&
              (widget.image as AssetImage).assetName == asset,
        );
        await reveal(figure);
        await tester.runAsync(
          () => precacheImage(AssetImage(asset), tester.element(figure)),
        );
        await tester.pumpAndSettle();
        final rendered = tester.getRect(figure);
        expect(rendered.left, greaterThanOrEqualTo(0));
        expect(rendered.right, lessThanOrEqualTo(320));
        expect(rendered.height, greaterThan(0));
        await save('-figure');
        final description = find.text('Figure description');
        await reveal(description);
        await tap(description);
        checkText(find.text(item['description'] as String));
        await tap(description);
      }
      final prompt = find.text(item['prompt'] as String);
      await reveal(prompt);
      checkText(prompt);
      final choices = (item['choices'] as List<dynamic>).cast<String>();
      final format = item['format'] as String;
      if (choices.isEmpty) {
        final field = find.byType(TextFormField);
        await reveal(field);
        await tester.enterText(field, item['entry'] as String);
        await tester.pumpAndSettle();
      } else if (format == 'dropdown') {
        final dropdown = find.byType(DropdownButtonFormField<int>);
        await reveal(dropdown);
        await tap(dropdown);
        await save('-dropdown');
        for (final text in choices) {
          final option = find.text(text).last;
          await tester.ensureVisible(option);
          checkText(option);
        }
        await tap(find.text(item['entry'] as String).last);
      } else {
        for (final (index, text) in choices.indexed) {
          final option = find.text(gedChoiceLabel(index, text));
          await reveal(option);
          checkText(option);
        }
        final answer = item['entry'] as String;
        final answerLabel = gedChoiceLabel(choices.indexOf(answer), answer);
        expect(solution.answer, answerLabel);
        await resetScroll();
        await reveal(find.text(answerLabel));
        await tap(find.text(answerLabel));
      }
      await save('-response');
      await tap(find.widgetWithText(FilledButton, 'Finish'));
      if (format == 'essay') {
        expect(find.text('1 for self-review'), findsWidgets);
        await save('-result');
        await tap(
          find.widgetWithText(OutlinedButton, 'Review written response 1'),
        );
        checkText(find.text(item['entry'] as String));
        checkText(find.text('Model response'));
        expect(find.text(solution.answer), findsOneWidget);
        final rubric = find.text(item['explanation'] as String);
        final reviewScroll = find.byType(Scrollable).first;
        await tester.scrollUntilVisible(rubric, 360, scrollable: reviewScroll);
        await tester.pumpAndSettle();
        checkText(find.text('Rubric guidance'));
        checkText(rubric);
        await save('-rubric');
      } else {
        expect(find.text('1 of 1 correct'), findsWidgets);
      }
      expect(tester.takeException(), isNull);
      print('$slot production practice path passed ($format)');
    });
  }
}
