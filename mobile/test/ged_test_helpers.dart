import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jlpt_n5_mobile/features/entitlements/entitlement_repository.dart';
import 'package:jlpt_n5_mobile/features/ged/ged_app.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress.dart';

Future<GedProgress> waitForGedProgress(
  WidgetTester tester,
  bool Function(GedProgress) isReady,
) async {
  var progress = await loadGedProgress('fixture');
  for (var i = 0; i < 50 && !isReady(progress); i++) {
    // Initial asset reads and platform writes can complete outside fake time.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump();
    progress = await loadGedProgress('fixture');
  }
  return progress;
}

String fixtureText(String path) => File(path).readAsStringSync();

Future<List<GedSet>> loadGedSets([AssetBundle? bundle]) async {
  const key = 'assets/ged/practice_sets.json';
  final sets =
      jsonDecode(
            bundle == null ? fixtureText(key) : await bundle.loadString(key),
          )
          as List;
  for (final set in sets) {
    final subject = GedSubject.values.byName(set['subject']);
    for (final question in set['questions']) {
      if (question['id'] != null) continue;
      final number = question['number'];
      question['id'] = '${subject.name}.${number ?? 'essay'}';
      question['diagnostic'] = _previewDiagnostic[subject]!.contains(number);
      if (subject == GedSubject.math && (number == 8 || number == 30)) {
        question['skill'] = 'unit-rates';
      }
    }
  }
  return parseGedSets(sets);
}

const _previewDiagnostic = {
  GedSubject.math: {1, 2, 32},
  GedSubject.languageArts: {1, 12, 15},
  GedSubject.science: {2, 9, 21},
  GedSubject.socialStudies: {7, 15, 28},
};

class FixtureSource extends GedSource {
  FixtureSource([this.bundle]);
  final AssetBundle? bundle;
  bool online = true;
  @override
  Future<bool> available() async => online;
  @override
  Future<List<GedSet>> load() => loadGedSets(bundle);
  @override
  Future<Uint8List> figure(String path) async => bundle == null
      ? File(path).readAsBytesSync()
      : (await bundle!.load(path)).buffer.asUint8List();
}

class FixturePro extends EntitlementController {
  @override
  EntitlementState build() => const EntitlementState(isPro: true);
}

class FixtureFree extends EntitlementController {
  @override
  EntitlementState build() => const EntitlementState();
}

Widget gedTestApp({
  bool pro = true,
  Key? key,
  AssetBundle? bundle,
  GedSource? source,
}) => ProviderScope(
  key: key,
  overrides: [
    entitlementProvider.overrideWith(pro ? FixturePro.new : FixtureFree.new),
    gedSourceProvider.overrideWithValue(source ?? FixtureSource(bundle)),
  ],
  child: const GedPrepApp(home: GedHomePage(accountId: 'fixture')),
);
