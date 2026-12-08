import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

abstract final class IosHaptics {
  static Future<void> selection() => HapticFeedback.selectionClick();

  static Future<void> light() => HapticFeedback.lightImpact();

  static Future<void> medium() => HapticFeedback.mediumImpact();

  static Future<void> success() => HapticFeedback.lightImpact();

  static Future<void> warning() => HapticFeedback.mediumImpact();

  static Future<void> error() => HapticFeedback.heavyImpact();
}

enum IosFeedbackTone { info, success, warning, error }

abstract final class IosFeedback {
  static OverlayEntry? _activeEntry;
  static Timer? _dismissTimer;

  static void show(
    BuildContext context, {
    required String message,
    IosFeedbackTone tone = IosFeedbackTone.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) {
      ScaffoldMessenger.maybeOf(
        context,
      )?.showSnackBar(SnackBar(content: Text(message), duration: duration));
      return;
    }

    _dismissActive();

    final colors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final topOffset = MediaQuery.paddingOf(context).top + AppSpacing.sm;
    final (icon, accent) = switch (tone) {
      IosFeedbackTone.info => (CupertinoIcons.info_circle_fill, colors.primary),
      IosFeedbackTone.success => (
        CupertinoIcons.checkmark_circle_fill,
        colors.success,
      ),
      IosFeedbackTone.warning => (
        CupertinoIcons.exclamationmark_triangle_fill,
        colors.streakOrange,
      ),
      IosFeedbackTone.error => (CupertinoIcons.xmark_circle_fill, colors.error),
    };

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (overlayContext) {
        return Positioned(
          top: topOffset,
          left: AppSpacing.screenHorizontal,
          right: AppSpacing.screenHorizontal,
          child: Center(
            child: Semantics(
              liveRegion: true,
              child: Material(
                type: MaterialType.transparency,
                child: GestureDetector(
                  onTap: _dismissActive,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceHighest.withValues(
                        alpha: isDark ? 0.94 : 0.96,
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(
                        color: colors.border.withValues(alpha: 0.7),
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 18, color: accent),
                        const SizedBox(width: AppSpacing.sm),
                        Flexible(
                          child: Text(
                            message,
                            style: AppTypeScale.subheadline(
                              overlayContext,
                              color: colors.textPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    _activeEntry = entry;
    overlay.insert(entry);
    _dismissTimer = Timer(duration, () {
      if (_activeEntry == entry) {
        _dismissActive();
      }
    });
  }

  static void _dismissActive() {
    _dismissTimer?.cancel();
    _dismissTimer = null;
    final entry = _activeEntry;
    _activeEntry = null;
    if (entry != null && entry.mounted) {
      entry.remove();
    }
  }
}
