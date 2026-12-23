import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jlpt_n5_mobile/core/theme/app_theme.dart';
import 'package:jlpt_n5_mobile/core/widgets/ios_components.dart';
import 'package:jlpt_n5_mobile/core/widgets/ios_feedback.dart';

double _linearizeChannel(double channel) {
  return channel <= 0.04045
      ? channel / 12.92
      : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();
}

double _relativeLuminance(Color color) {
  final r = _linearizeChannel(color.r);
  final g = _linearizeChannel(color.g);
  final b = _linearizeChannel(color.b);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

double _contrastRatio(Color foreground, Color background) {
  final l1 = _relativeLuminance(foreground);
  final l2 = _relativeLuminance(background);
  final lighter = math.max(l1, l2);
  final darker = math.min(l1, l2);
  return (lighter + 0.05) / (darker + 0.05);
}

void _expectMonochromeDarkTokens(AppPalette palette) {
  expect(palette.background, const Color(0xFF141414));
  expect(palette.surfaceLow, const Color(0xFF222222));
  expect(palette.surfaceHigh, const Color(0xFF2C2C2C));
  expect(palette.textPrimary, const Color(0xFFF4F4F4));
  expect(palette.textSecondary, const Color(0xFFC1C1C1));
  expect(palette.controlBorder, const Color(0xFF888888));
  expect(palette.primary, const Color(0xFFE5E5E5));
  expect(palette.primaryDark, const Color(0xFFFFFFFF));
  expect(palette.focusRing, const Color(0xFFB4B4B4));
  expect(palette.primaryContainer, const Color(0xFF3C3C3C));
}

void main() {
  test('Latin display and reading fonts stay consistent in both themes', () {
    for (final theme in [
      AppTheme.light(isBurmese: false),
      AppTheme.dark(isBurmese: false),
    ]) {
      expect(theme.textTheme.headlineLarge?.fontFamily, 'InstrumentSerif');
      expect(theme.textTheme.bodyLarge?.fontFamily, 'InstrumentSans');
      expect(theme.textTheme.labelLarge?.fontFamily, 'InstrumentSans');
    }
  });

  test('Practice descriptions stay legible across the banner gradient', () {
    for (final stop in NebulaTheme.banner.colors) {
      final description = Color.alphaBlend(
        NebulaTheme.onBanner.withValues(alpha: 0.8),
        stop,
      );
      expect(_contrastRatio(description, stop), greaterThanOrEqualTo(4.5));
    }
  });

  test('AppPalette.dark matches exact 10 tokens', () {
    _expectMonochromeDarkTokens(AppPalette.dark);
  });

  test('Input boundaries stay visible in both themes', () {
    for (final theme in [
      AppTheme.light(useGoogleFonts: false),
      AppTheme.dark(useGoogleFonts: false),
    ]) {
      final input = theme.inputDecorationTheme;
      for (final border in [input.enabledBorder, input.focusedBorder]) {
        expect(
          _contrastRatio(border!.borderSide.color, input.fillColor!),
          greaterThanOrEqualTo(3),
        );
      }
    }
  });

  test('WCAG AA contrast holds for light semantic colors on white', () {
    const white = Color(0xFFFFFFFF);
    expect(
      _contrastRatio(AppPalette.light.streakOrange, white),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      _contrastRatio(AppPalette.light.success, white),
      greaterThanOrEqualTo(4.5),
    );
  });

  testWidgets('IosHeader back button and CircleIconButton meet 44x44 target', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(useGoogleFonts: false),
        home: Scaffold(
          body: IosHeader(
            title: 'Test',
            showBack: true,
            trailing: CircleIconButton(
              icon: Icons.add,
              tooltip: 'Add',
              onTap: () {},
            ),
          ),
        ),
      ),
    );

    final backSize = tester.getSize(
      find.ancestor(
        of: find.byIcon(CupertinoIcons.chevron_back),
        matching: find.byType(GestureDetector),
      ),
    );
    expect(backSize.width, greaterThanOrEqualTo(44));
    expect(backSize.height, greaterThanOrEqualTo(44));

    final circleButtonSize = tester.getSize(find.byType(CircleIconButton));
    expect(circleButtonSize.width, greaterThanOrEqualTo(44));
    expect(circleButtonSize.height, greaterThanOrEqualTo(44));
  });

  testWidgets('IosStateView loading and error states behave as expected', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(useGoogleFonts: false),
        home: const Scaffold(body: IosStateView.loading()),
      ),
    );

    expect(find.byType(CupertinoActivityIndicator), findsOneWidget);

    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(useGoogleFonts: false),
        home: Scaffold(
          body: IosStateView.error(
            title: 'Load failed',
            retryLabel: 'Retry',
            onRetry: () => retried = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(retried, isTrue);
  });

  testWidgets('showIosSheet opens with title and child and closes on tap', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(useGoogleFonts: false),
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () {
                showIosSheet<void>(
                  context,
                  title: 'Sheet Title',
                  builder: (_) => const Text('Sheet Body'),
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Sheet Title'), findsOneWidget);
    expect(find.text('Sheet Body'), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(find.text('Sheet Title'), findsNothing);
    expect(find.text('Sheet Body'), findsNothing);
  });

  testWidgets('IosFeedback.show displays message in overlay pill', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(useGoogleFonts: false),
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () {
                IosFeedback.show(context, message: 'Saved changes');
              },
              child: const Text('Trigger'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Trigger'));
    await tester.pump();

    expect(find.text('Saved changes'), findsOneWidget);

    await tester.pump(const Duration(seconds: 4));
    expect(find.text('Saved changes'), findsNothing);
  });
}
