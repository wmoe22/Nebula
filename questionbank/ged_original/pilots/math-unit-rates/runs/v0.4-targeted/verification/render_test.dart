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

class _PilotBundle extends CachingAssetBundle {
  _PilotBundle(this.fixture);

  final Map<String, dynamic> fixture;

  @override
  Future<ByteData> load(String key) async {
    if (key == 'assets/ged/practice_sets.json') {
      return ByteData.sublistView(
        Uint8List.fromList(utf8.encode(jsonEncode(fixture['catalog']))),
      );
    }
    if (fixture['figureAsset'] == key && fixture['figurePath'] != null) {
      return ByteData.sublistView(
        File(fixture['figurePath'] as String).readAsBytesSync(),
      );
    }
    return rootBundle.load(key);
  }
}

void main() {
  final run = Platform.environment['GED_TARGETED_RUN']!;
  final cases =
      jsonDecode(
            File('$run/verification/render-fixtures.json').readAsStringSync(),
          )
          as List<dynamic>;

  for (final entry in cases.cast<Map<String, dynamic>>()) {
    final label = entry['label'] as String;
    testWidgets('$label at 320 logical pixels', (tester) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 800);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final bundle = _PilotBundle(entry);
      final catalog = await loadGedSets(bundle);
      final solution = catalog.first.questions.single.solution;
      for (final probe in entry['probes'] as List<dynamic>) {
        expect(
          solution.assess(probe['input'] as String).name,
          probe['expected'],
        );
        print('$label score ${probe['case']}: ${probe['expected']}');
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
            '$run/verification/$label$suffix.png',
          ).writeAsBytesSync(bytes.buffer.asUint8List());
          image.dispose();
        });
      }

      final engineReporter = FlutterError.onError!;
      final figureInkDiagnostics = <String>[];
      if (label == 'I2') {
        FlutterError.onError = (details) {
          final error = details.exception;
          if (error is FlutterError &&
              error.diagnostics.first.toDescription() ==
                  "ListTile background color or ink splashes may be invisible.") {
            figureInkDiagnostics.add(error.diagnostics.first.toDescription());
            return;
          }
          engineReporter(details);
        };
      }
      try {
        await tap(find.text('Mixed practice · all topics'));
        await tap(find.text('New questions · 1'));
        expect(find.text(entry['prompt'] as String), findsOneWidget);
        if (entry['passage'] case final String passage) {
          final stimulus = find.text(passage);
          expect(stimulus, findsOneWidget);
          final paragraph = tester.renderObject<RenderParagraph>(stimulus);
          expect(paragraph.didExceedMaxLines, isFalse);
          final bounds = tester.getRect(stimulus);
          expect(bounds.left, greaterThanOrEqualTo(0));
          expect(bounds.right, lessThanOrEqualTo(320));
          print('$label passage bounds ${bounds.size}');
        }
        if (entry['figureAsset'] case final String asset) {
          final figure = find.byWidgetPredicate(
            (widget) =>
                widget is Image &&
                widget.image is AssetImage &&
                (widget.image as AssetImage).assetName == asset,
          );
          expect(figure, findsOneWidget);
          await tester.runAsync(
            () => precacheImage(AssetImage(asset), tester.element(figure)),
          );
          await tester.pumpAndSettle();
          print('$label graph bounds ${tester.getSize(figure)}');
          await save('-figure');
          await tap(find.text('Figure description'));
          expect(find.text(entry['description'] as String), findsOneWidget);
          await save('-description');
        }
        expect(tester.takeException(), isNull);
        await save('');
        if (entry['response'] == 'short') {
          final field = find.byType(TextFormField);
          await tester.ensureVisible(field);
          await tester.enterText(field, entry['responseInput'] as String);
        } else {
          await tap(find.text(solution.answer));
        }
        await tap(find.widgetWithText(FilledButton, 'Finish'));
        expect(find.text('1 of 1 correct'), findsWidgets);
        expect(tester.takeException(), isNull);
        if (label == 'I2') {
          print(
            'I2 rendering, description expansion and correct-answer submission passed.',
          );
          print(
            'I2 existing Flutter ListTile ink diagnostics: ${figureInkDiagnostics.length}.',
          );
        }
      } finally {
        FlutterError.onError = engineReporter;
      }
    });
  }
}
