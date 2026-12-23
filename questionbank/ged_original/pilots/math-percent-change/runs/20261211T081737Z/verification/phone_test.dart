import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_catalog.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PilotBundle extends CachingAssetBundle {
  PilotBundle(this.catalog);

  final Object catalog;

  @override
  Future<ByteData> load(String key) async {
    if (key == 'assets/ged/practice_sets.json') {
      return ByteData.sublistView(
        Uint8List.fromList(utf8.encode(jsonEncode(catalog))),
      );
    }
    return rootBundle.load(key);
  }
}

void main() {
  final run = Platform.environment['GED_PERCENT_RUN']!;
  final batch = Platform.environment['GED_PERCENT_BATCH'] ?? 'submission';
  final cases =
      jsonDecode(
            File('$run/verification/$batch-fixtures.json').readAsStringSync(),
          )
          as List<dynamic>;

  for (final item in cases.cast<Map<String, dynamic>>()) {
    final slot = item['slot'] as String;
    testWidgets('$slot at 320 logical pixels', (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 800);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final bundle = PilotBundle(item['catalog'] as Object);
      final catalog = await loadGedSets(bundle);
      final solution = catalog.first.questions.single.solution;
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
            '$run/verification/$batch-$slot$suffix.png',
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

      await tap(find.text('Mixed practice · all topics'));
      await tap(find.text('New questions · 1'));
      checkText(find.text(item['prompt'] as String));
      if (item['passage'] case final String passage) {
        final stimulus = find.text(passage);
        checkText(stimulus);
        print('$slot full passage bounds ${tester.getSize(stimulus)}');
      }
      await save('');
      final choices = (item['choices'] as List<dynamic>).cast<String>();
      if (choices.isEmpty) {
        final field = find.byType(TextFormField);
        expect(field, findsOneWidget);
        await tester.ensureVisible(field);
        await tester.enterText(field, item['entry'] as String);
        await tester.pumpAndSettle();
      } else {
        for (final (index, text) in choices.indexed) {
          final option = find.text(gedChoiceLabel(index, text));
          await tester.ensureVisible(option);
          checkText(option);
        }
        final answer = item['entry'] as String;
        final answerLabel = gedChoiceLabel(choices.indexOf(answer), answer);
        expect(solution.answer, answerLabel);
        await tap(find.text(answerLabel));
      }
      if (slot == 'PC2') await save('-response');
      await tap(find.widgetWithText(FilledButton, 'Finish'));
      expect(find.text('1 of 1 correct'), findsWidgets);
      expect(tester.takeException(), isNull);
      print('$slot practice submission reached 1 of 1 correct');
    });
  }
}
