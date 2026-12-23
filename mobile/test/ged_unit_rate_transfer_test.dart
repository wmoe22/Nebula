import 'dart:ui' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/widgets/home_dock.dart';
import 'package:jlpt_n5_mobile/features/ged/catalog/ged_catalog.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress.dart';
import 'package:jlpt_n5_mobile/features/ged/practice/ged_set_selection.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ged_test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'unit-rate transfer counts actual unseen, unassigned bank items',
    () async {
      final math = (await loadGedSets()).firstWhere(
        (s) => s.subject == GedSubject.math,
      );
      List<String> checks(Set<String> exposed, Set<String> assigned) =>
          selectGedSet(
            math,
            skill: 'unit-rates',
            limit: 2,
            exposed: exposed,
            assigned: assigned,
          ).map((q) => q.id).toList();
      expect(checks({}, {}), unorderedEquals(['math.8', 'math.30']));
      expect(checks({'math.8'}, {}), ['math.30']);
      expect(checks({'math.8'}, {'math.30'}), isEmpty);
    },
  );

  testWidgets(
    'lesson offers one fresh item, saves the check and reports exhaustion',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await const GedProgress(exposed: {'math.8'}).save('fixture');
      tester.view.physicalSize = const Size(600, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(gedTestApp());
      await tester.runAsync(() async {
        for (
          var i = 0;
          i < 100 && find.byType(HomeDock).evaluate().isEmpty;
          i++
        ) {
          await Future<void>.delayed(const Duration(milliseconds: 10));
          await tester.pump();
        }
      });
      await tester.pumpAndSettle();
      Future<void> tap(String label) async {
        final target = find.text(label).last;
        await tester.ensureVisible(target);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      await tap('Study');
      await tap('Unit rates');
      await tap('Try with help');
      await tap(r'$1.50');
      await tap('Check');
      await tap('Try on your own');
      await tap('6 km/h');
      await tap('Next');
      await tap(r'$10.50');
      await tap('See feedback');
      await tap('Try fresh unit-rate questions');
      expect(find.textContaining('One unseen question'), findsOneWidget);
      await tap('Start check');
      final opened = await waitForGedProgress(
        tester,
        (progress) => progress.runs.isNotEmpty,
      );
      expect(opened.runs.values.single.ids, ['math.30']);
      expect(find.text('Last available question'), findsOneWidget);
      await tap('Finish');
      expect(find.text('Practice results'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tap('Try fresh unit-rate questions');
      expect(
        find.textContaining('No unseen unit-rate questions'),
        findsOneWidget,
      );
      expect(find.text('Start check'), findsNothing);
    },
  );
}
