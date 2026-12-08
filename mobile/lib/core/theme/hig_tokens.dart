import 'dart:math' as math;

import 'package:flutter/material.dart';

const appFontFallbacks = ['MasterpieceUniRound', 'NotoJapanese'];

abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double sectionGap = 20.0;
  static const double screenHorizontal = 20.0;
  static const double minTouchTarget = 44.0;
}

abstract final class AppRadius {
  static const double sm = 10.0;
  static const double md = 14.0;
  static const double lg = 18.0;
  static const double card = 20.0;
  static const double sheet = 24.0;
  static const double pill = 9999.0;
}

abstract final class AppTypeScale {
  static TextStyle largeTitle(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
  }) => _resolve(
    context,
    base: Theme.of(context).textTheme.headlineLarge,
    fontSize: 34.0,
    defaultWeight: FontWeight.w700,
    burmeseHeight: 1.55,
    defaultLetterSpacing: -0.4,
    color: color,
    fontWeight: fontWeight,
  );

  static TextStyle title2(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
  }) => _resolve(
    context,
    base: Theme.of(context).textTheme.headlineSmall,
    fontSize: 22.0,
    defaultWeight: FontWeight.w700,
    burmeseHeight: 1.55,
    defaultLetterSpacing: -0.25,
    color: color,
    fontWeight: fontWeight,
  );

  static TextStyle headline(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
  }) => _resolve(
    context,
    base: Theme.of(context).textTheme.titleMedium,
    fontSize: 17.0,
    defaultWeight: FontWeight.w600,
    burmeseHeight: 1.55,
    defaultLetterSpacing: -0.2,
    color: color,
    fontWeight: fontWeight,
  );

  static TextStyle body(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
  }) => _resolve(
    context,
    base: Theme.of(context).textTheme.bodyLarge,
    fontSize: 17.0,
    defaultWeight: FontWeight.w400,
    burmeseHeight: 1.65,
    defaultLetterSpacing: -0.1,
    color: color,
    fontWeight: fontWeight,
  );

  static TextStyle callout(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
  }) => _resolve(
    context,
    base: Theme.of(context).textTheme.bodyMedium,
    fontSize: 16.0,
    defaultWeight: FontWeight.w400,
    burmeseHeight: 1.65,
    defaultLetterSpacing: -0.1,
    color: color,
    fontWeight: fontWeight,
  );

  static TextStyle subheadline(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
  }) => _resolve(
    context,
    base: Theme.of(context).textTheme.bodyMedium,
    fontSize: 15.0,
    defaultWeight: FontWeight.w400,
    burmeseHeight: 1.6,
    defaultLetterSpacing: -0.05,
    color: color,
    fontWeight: fontWeight,
  );

  static TextStyle footnote(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
  }) => _resolve(
    context,
    base: Theme.of(context).textTheme.bodySmall,
    fontSize: 13.0,
    defaultWeight: FontWeight.w400,
    burmeseHeight: 1.55,
    defaultLetterSpacing: 0.0,
    color: color,
    fontWeight: fontWeight,
  );

  static TextStyle caption1(
    BuildContext context, {
    Color? color,
    FontWeight? fontWeight,
  }) => _resolve(
    context,
    base: Theme.of(context).textTheme.labelSmall,
    fontSize: 12.0,
    defaultWeight: FontWeight.w500,
    burmeseHeight: 1.45,
    defaultLetterSpacing: 0.0,
    color: color,
    fontWeight: fontWeight,
  );

  static TextStyle _resolve(
    BuildContext context, {
    required TextStyle? base,
    required double fontSize,
    required FontWeight defaultWeight,
    required double burmeseHeight,
    double? defaultLetterSpacing,
    Color? color,
    FontWeight? fontWeight,
  }) {
    final isBurmese =
        Localizations.maybeLocaleOf(context)?.languageCode == 'my';
    final effectiveSize = math.max(11.0, fontSize);
    return (base ?? const TextStyle()).copyWith(
      fontSize: effectiveSize,
      fontWeight: isBurmese ? FontWeight.w400 : (fontWeight ?? defaultWeight),
      fontFamilyFallback: appFontFallbacks,
      height: isBurmese ? burmeseHeight : base?.height,
      letterSpacing: isBurmese ? 0 : defaultLetterSpacing,
      color: color ?? base?.color,
    );
  }
}
