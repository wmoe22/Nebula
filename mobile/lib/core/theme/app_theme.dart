import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'hig_tokens.dart';

export 'hig_tokens.dart';

abstract final class NebulaTheme {
  static const onBanner = Color(0xFFF9F8F4);
  static const mint = Color(0xFFA8F0C6);
  static const banner = RadialGradient(
    center: Alignment(0.88, -1),
    radius: 4.2,
    colors: [Color(0xFF375562), Color(0xFF0D152D), Color(0xFF192750)],
    stops: [0, 0.32, 1],
  );

  static const navy = Color(0xFF192750);

  static BoxDecoration card(BuildContext context, {bool featured = false}) {
    final colors = AppColors.of(context);
    return BoxDecoration(
      borderRadius: BorderRadius.circular(AppRadius.card),
      color: featured ? null : colors.surfaceLow,
      gradient: featured ? banner : null,
      border: featured
          ? null
          : Border.all(color: colors.border.withValues(alpha: 0.65)),
      boxShadow: [
        BoxShadow(
          color: Theme.of(
            context,
          ).shadowColor.withValues(alpha: featured ? 0.13 : 0.06),
          offset: const Offset(0, 5),
          blurRadius: 14,
        ),
      ],
    );
  }

  static const light = (
    violet: Color(0xFF5145ED),
    coral: Color(0xFFC83E17),
    teal: Color(0xFF007E6C),
    amber: Color(0xFFAC6500),
  );
  static ({Color violet, Color coral, Color teal, Color amber}) accents(
    BuildContext context,
  ) => Theme.of(context).brightness == Brightness.dark ? dark : light;

  static const dark = (
    violet: Color(0xFFB8B2FF),
    coral: Color(0xFFFFAB90),
    teal: Color(0xFF6DE6CA),
    amber: Color(0xFFFFCE73),
  );
}

class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceLowest,
    required this.surfaceLow,
    required this.surfaceHigh,
    required this.surfaceHighest,
    required this.primary,
    required this.primaryDark,
    required this.onPrimary,
    required this.primaryContainer,
    required this.secondary,
    required this.streakOrange,
    required this.success,
    required this.error,
    required this.errorContainer,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.controlBorder,
    required this.focusRing,
    required this.disabledFg,
  });

  final Color background;
  final Color surface;
  final Color surfaceLowest;
  final Color surfaceLow;
  final Color surfaceHigh;
  final Color surfaceHighest;
  final Color primary;
  final Color primaryDark;
  final Color onPrimary;
  final Color primaryContainer;
  final Color secondary;
  final Color streakOrange;
  final Color success;
  final Color error;
  final Color errorContainer;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color controlBorder;
  final Color focusRing;
  final Color disabledFg;

  static const light = AppPalette(
    background: Color(0xFFF9F8F4),
    surface: Color(0xFFF9F8F4),
    surfaceLowest: Color(0xFFF9F8F4),
    surfaceLow: Color(0xFFFFFFFF),
    surfaceHigh: Color(0xFFF0EFEB),
    surfaceHighest: Color(0xFFF0EFEB),
    primary: Color(0xFF17212B),
    primaryDark: Color(0xFF2C3945),
    onPrimary: Color(0xFFF9F8F4),
    primaryContainer: Color(0xFFE3E7E5),
    secondary: Color(0xFF465867),
    streakOrange: Color(0xFF8F5A00),
    success: Color(0xFF127437),
    error: Color(0xFFB91C1C),
    errorContainer: Color(0xFFFEE2E2),
    textPrimary: Color(0xFF0B141C),
    textSecondary: Color(0xFF4D5963),
    textMuted: Color(0xFF4D5963),
    border: Color(0xFFD8D9D5),
    controlBorder: Color(0xFF7A8288),
    focusRing: Color(0xFF465867),
    disabledFg: Color(0xFF4D5963),
  );

  static const dark = AppPalette(
    background: Color(0xFF141414),
    surface: Color(0xFF141414),
    surfaceLowest: Color(0xFF141414),
    surfaceLow: Color(0xFF222222),
    surfaceHigh: Color(0xFF2C2C2C),
    surfaceHighest: Color(0xFF2C2C2C),
    primary: Color(0xFFE5E5E5),
    primaryDark: Color(0xFFFFFFFF),
    onPrimary: Color(0xFF141414),
    primaryContainer: Color(0xFF3C3C3C),
    secondary: Color(0xFFB4B4B4),
    streakOrange: Color(0xFFF5C542),
    success: Color(0xFF34D399),
    error: Color(0xFFFF867E),
    errorContainer: Color(0xFF3A1214),
    textPrimary: Color(0xFFF4F4F4),
    textSecondary: Color(0xFFC1C1C1),
    textMuted: Color(0xFFC1C1C1),
    border: Color(0xFF3A3A3A),
    controlBorder: Color(0xFF888888),
    focusRing: Color(0xFFB4B4B4),
    disabledFg: Color(0xFFC1C1C1),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceLowest,
    Color? surfaceLow,
    Color? surfaceHigh,
    Color? surfaceHighest,
    Color? primary,
    Color? primaryDark,
    Color? onPrimary,
    Color? primaryContainer,
    Color? secondary,
    Color? streakOrange,
    Color? success,
    Color? error,
    Color? errorContainer,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? border,
    Color? controlBorder,
    Color? focusRing,
    Color? disabledFg,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceLowest: surfaceLowest ?? this.surfaceLowest,
      surfaceLow: surfaceLow ?? this.surfaceLow,
      surfaceHigh: surfaceHigh ?? this.surfaceHigh,
      surfaceHighest: surfaceHighest ?? this.surfaceHighest,
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      secondary: secondary ?? this.secondary,
      streakOrange: streakOrange ?? this.streakOrange,
      success: success ?? this.success,
      error: error ?? this.error,
      errorContainer: errorContainer ?? this.errorContainer,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      controlBorder: controlBorder ?? this.controlBorder,
      focusRing: focusRing ?? this.focusRing,
      disabledFg: disabledFg ?? this.disabledFg,
    );
  }

  @override
  AppPalette lerp(covariant ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceLowest: Color.lerp(surfaceLowest, other.surfaceLowest, t)!,
      surfaceLow: Color.lerp(surfaceLow, other.surfaceLow, t)!,
      surfaceHigh: Color.lerp(surfaceHigh, other.surfaceHigh, t)!,
      surfaceHighest: Color.lerp(surfaceHighest, other.surfaceHighest, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer: Color.lerp(
        primaryContainer,
        other.primaryContainer,
        t,
      )!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      streakOrange: Color.lerp(streakOrange, other.streakOrange, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      controlBorder: Color.lerp(controlBorder, other.controlBorder, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      disabledFg: Color.lerp(disabledFg, other.disabledFg, t)!,
    );
  }
}

class AppColors {
  const AppColors._();

  static AppPalette of(BuildContext context) =>
      Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
}

class AppTheme {
  const AppTheme._();

  static ThemeData light({bool isBurmese = true, bool useGoogleFonts = true}) =>
      _build(
        palette: AppPalette.light,
        brightness: Brightness.light,
        isBurmese: isBurmese,
        useGoogleFonts: useGoogleFonts,
      );

  static ThemeData dark({bool isBurmese = true, bool useGoogleFonts = true}) =>
      _build(
        palette: AppPalette.dark,
        brightness: Brightness.dark,
        isBurmese: isBurmese,
        useGoogleFonts: useGoogleFonts,
      );

  static ThemeData _build({
    required AppPalette palette,
    required Brightness brightness,
    required bool isBurmese,
    required bool useGoogleFonts,
  }) {
    final defaultFontFamily = useGoogleFonts
        ? 'InstrumentSans'
        : (isBurmese ? 'MasterpieceUniRound' : null);

    final displayFontFamily = useGoogleFonts && !isBurmese
        ? 'InstrumentSerif'
        : defaultFontFamily;

    final colorScheme = brightness == Brightness.light
        ? ColorScheme.light(
            surface: palette.surface,
            onSurface: palette.textPrimary,
            primary: palette.primary,
            onPrimary: palette.onPrimary,
            primaryContainer: palette.primaryContainer,
            onPrimaryContainer: palette.primary,
            secondary: palette.secondary,
            onSecondary: palette.onPrimary,
            error: palette.error,
            onError: palette.background,
            errorContainer: palette.errorContainer,
            onErrorContainer: palette.error,
            outline: palette.textMuted,
            outlineVariant: palette.border,
          )
        : ColorScheme.dark(
            surface: palette.surface,
            onSurface: palette.textPrimary,
            primary: palette.primary,
            onPrimary: palette.onPrimary,
            primaryContainer: palette.primaryContainer,
            onPrimaryContainer: palette.primary,
            secondary: palette.secondary,
            onSecondary: palette.onPrimary,
            error: palette.error,
            onError: palette.background,
            errorContainer: palette.errorContainer,
            onErrorContainer: palette.error,
            outline: palette.textMuted,
            outlineVariant: palette.border,
          );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: defaultFontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: palette.background,

      extensions: [palette],
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
        },
      ),
      cupertinoOverrideTheme: CupertinoThemeData(
        brightness: brightness,
        primaryColor: palette.primary,
        scaffoldBackgroundColor: palette.background,
        barBackgroundColor: palette.surfaceLowest,
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            color: palette.textPrimary,
            letterSpacing: isBurmese ? 0 : null,
          ),
          actionTextStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            color: palette.textPrimary,
            letterSpacing: isBurmese ? 0 : null,
          ),
          tabLabelTextStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            fontSize: 11,
            letterSpacing: isBurmese ? 0 : 0.1,
          ),
          navTitleTextStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            color: palette.textPrimary,
            letterSpacing: isBurmese ? 0 : null,
          ),
          navLargeTitleTextStyle: TextStyle(
            fontFamily: displayFontFamily,
            fontWeight: FontWeight.w400,
            fontFamilyFallback: appFontFallbacks,
            color: palette.textPrimary,
            letterSpacing: isBurmese ? 0 : null,
          ),
          dateTimePickerTextStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            color: palette.textPrimary,
            letterSpacing: isBurmese ? 0 : null,
          ),
          pickerTextStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            color: palette.textPrimary,
            letterSpacing: isBurmese ? 0 : null,
          ),
        ),
      ),
    );

    TextStyle fontFor({
      TextStyle? style,
      double? height,
      double? size,
      bool display = false,
    }) {
      return (style ?? const TextStyle()).copyWith(
        fontFamily: display ? displayFontFamily : defaultFontFamily,
        fontWeight: display ? FontWeight.w400 : null,
        fontSize: size,
        height: height,
        letterSpacing: isBurmese ? 0 : style?.letterSpacing,
        fontFamilyFallback: appFontFallbacks,
      );
    }

    final textTheme = base.textTheme.copyWith(
      displayLarge: fontFor(
        display: true,
        style: base.textTheme.displayLarge,
        height: isBurmese ? 1.5 : null,
      ),
      displayMedium: fontFor(
        display: true,
        style: base.textTheme.displayMedium,
        height: isBurmese ? 1.5 : null,
      ),
      displaySmall: fontFor(
        display: true,
        style: base.textTheme.displaySmall,
        height: isBurmese ? 1.5 : null,
      ),
      headlineLarge: fontFor(
        display: true,
        style: base.textTheme.headlineLarge,
        size: AppTypeScale.largeTitleSize,
        height: isBurmese ? 1.55 : null,
      ),
      headlineMedium: fontFor(
        style: base.textTheme.headlineMedium,
        height: isBurmese ? 1.55 : null,
      ),
      headlineSmall: fontFor(
        style: base.textTheme.headlineSmall,
        size: AppTypeScale.titleSize,
        height: isBurmese ? 1.55 : null,
      ),
      titleLarge: fontFor(
        style: base.textTheme.titleLarge,
        size: AppTypeScale.titleSize,
        height: isBurmese ? 1.55 : null,
      ),
      titleMedium: fontFor(
        style: base.textTheme.titleMedium,
        size: AppTypeScale.bodySize,
        height: isBurmese ? 1.55 : null,
      ),
      titleSmall: fontFor(
        style: base.textTheme.titleSmall,
        size: AppTypeScale.subheadlineSize,
        height: isBurmese ? 1.5 : null,
      ),
      labelLarge: fontFor(
        style: base.textTheme.labelLarge,
        size: AppTypeScale.subheadlineSize,
        height: isBurmese ? 1.5 : null,
      ),
      labelMedium: fontFor(
        style: base.textTheme.labelMedium,
        size: AppTypeScale.footnoteSize,
        height: isBurmese ? 1.45 : null,
      ),
      labelSmall: fontFor(
        style: base.textTheme.labelSmall,
        size: AppTypeScale.captionSize,
        height: isBurmese ? 1.45 : null,
      ),
      bodyLarge: fontFor(
        style: base.textTheme.bodyLarge,
        size: AppTypeScale.bodySize,
        height: isBurmese ? 1.65 : null,
      ),
      bodyMedium: fontFor(
        style: base.textTheme.bodyMedium,
        size: AppTypeScale.calloutSize,
        height: isBurmese ? 1.65 : null,
      ),
      bodySmall: fontFor(
        style: base.textTheme.bodySmall,
        size: AppTypeScale.footnoteSize,
        height: isBurmese ? 1.6 : null,
      ),
    );

    final lightMode = brightness == Brightness.light;
    final action = lightMode ? NebulaTheme.navy : NebulaTheme.mint;
    final onAction = lightMode ? NebulaTheme.onBanner : NebulaTheme.navy;
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
    );

    return base.copyWith(
      textTheme: textTheme.apply(
        bodyColor: palette.textPrimary,
        displayColor: palette.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: palette.background,
        foregroundColor: palette.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: palette.surfaceLow,
        surfaceTintColor: Colors.transparent,
        elevation: 3,
        shadowColor: base.shadowColor.withValues(alpha: 0.16),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: BorderSide(color: palette.border, width: 0.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: palette.surfaceLow,
        selectedColor: palette.primaryContainer,
        disabledColor: palette.surfaceHigh,
        side: BorderSide(color: palette.border),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.sm)),
        ),
        labelStyle: textTheme.labelMedium,
        secondaryLabelStyle: textTheme.labelMedium,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: buttonShape,
          backgroundColor: action,
          foregroundColor: onAction,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: action,
          foregroundColor: onAction,
          disabledBackgroundColor: palette.surfaceHigh,
          disabledForegroundColor: palette.textSecondary,
          minimumSize: const Size(double.infinity, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: buttonShape,
          textStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            fontSize: AppTypeScale.calloutSize,
            fontWeight: isBurmese ? FontWeight.w400 : FontWeight.w600,
            letterSpacing: isBurmese ? 0 : -0.2,
          ),
          elevation: 0,
          splashFactory: NoSplash.splashFactory,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.textPrimary,
          minimumSize: const Size(double.infinity, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          side: BorderSide(color: palette.controlBorder, width: 1),
          shape: buttonShape,
          splashFactory: NoSplash.splashFactory,
          textStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            fontSize: AppTypeScale.calloutSize,
            fontWeight: isBurmese ? FontWeight.w400 : FontWeight.w600,
            letterSpacing: isBurmese ? 0 : -0.2,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: palette.primary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          splashFactory: NoSplash.splashFactory,
          textStyle: TextStyle(
            fontFamily: defaultFontFamily,
            fontFamilyFallback: appFontFallbacks,
            fontWeight: isBurmese ? FontWeight.w400 : FontWeight.w600,
            letterSpacing: isBurmese ? 0 : null,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(color: palette.border, thickness: 0.5),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: palette.surfaceHighest,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: palette.textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: palette.primary,
        linearTrackColor: palette.surfaceHigh,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.pill)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surfaceLow,
        labelStyle: TextStyle(color: palette.textMuted),
        hintStyle: TextStyle(color: palette.textMuted),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide(color: palette.controlBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide(color: palette.controlBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide(color: palette.focusRing, width: 1.5),
        ),
      ),
    );
  }
}
