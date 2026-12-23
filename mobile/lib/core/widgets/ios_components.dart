import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'app_logo.dart';
import 'ios_feedback.dart';

class AccentIcon extends StatelessWidget {
  const AccentIcon(this.icon, {super.key, required this.color, this.size = 36});
  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: dark ? 0.16 : 0.11),
        borderRadius: BorderRadius.circular(size * 0.29),
      ),
      child: Icon(icon, size: size * 0.56, color: color),
    );
  }
}

class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.featured = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: NebulaTheme.card(context, featured: featured),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(AppRadius.card),
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// iOS-style grouped inset container with refined spacing.
class IosGroupedSection extends StatelessWidget {
  const IosGroupedSection({super.key, required this.children, this.header});

  final List<Widget> children;
  final String? header;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (header != null) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Text(
              header!.toUpperCase(),
              style: AppTypeScale.footnote(
                context,
                fontWeight: FontWeight.w600,
                color: AppColors.of(context).textSecondary,
              ),
            ),
          ),
        ],
        SurfaceCard(
          padding: EdgeInsets.zero,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1)
                  Divider(
                    height: 0.5,
                    thickness: 0.5,
                    indent: 16,
                    color: AppColors.of(context).border,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class IosGroupedRow extends StatelessWidget {
  const IosGroupedRow({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 12)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DefaultTextStyle.merge(
                    style: AppTypeScale.callout(
                      context,
                      fontWeight: FontWeight.w600,
                    ),
                    child: title,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    DefaultTextStyle.merge(
                      style: AppTypeScale.footnote(
                        context,
                        color: AppColors.of(context).textMuted,
                      ),
                      child: subtitle!,
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 8),
              trailing!,
            ] else if (onTap != null) ...[
              const SizedBox(width: 8),
              Icon(
                CupertinoIcons.chevron_forward,
                size: 16,
                color: AppColors.of(context).textMuted,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.iconColor,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            IosHaptics.selection();
            onTap();
          },
          child: SizedBox.square(
            dimension: AppSpacing.minTouchTarget,
            child: Center(
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.of(
                    context,
                  ).surfaceHigh.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? AppColors.of(context).textMuted,
                  size: 18,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class IosHeader extends StatelessWidget {
  const IosHeader({
    super.key,
    required this.title,
    this.showLogo = false,
    this.showBack = false,
    this.largeTitle = false,
    this.onBack,
    this.trailing,
  });

  final String title;
  final bool showLogo;
  final bool showBack;
  final bool largeTitle;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal,
          AppSpacing.md,
          AppSpacing.screenHorizontal,
          AppSpacing.sm,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: [
              if (showBack) ...[
                Semantics(
                  button: true,
                  label: 'Back',
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      IosHaptics.selection();
                      if (onBack != null) {
                        onBack!();
                      } else {
                        Navigator.of(context).maybePop();
                      }
                    },
                    child: SizedBox.square(
                      dimension: AppSpacing.minTouchTarget,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(
                          CupertinoIcons.chevron_back,
                          size: 22,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
              ],
              if (showLogo) ...[
                const AppLogo(size: 40),
                const SizedBox(width: AppSpacing.md),
              ],
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: (largeTitle && !showBack)
                      ? AppTypeScale.largeTitle(
                          context,
                          color: colors.textPrimary,
                        )
                      : AppTypeScale.title2(context, color: colors.textPrimary),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppSpacing.sm),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Future<T?> showIosSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  String? title,
  bool isScrollControlled = true,
  bool useRootNavigator = false,
}) {
  final colors = AppColors.of(context);
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    useRootNavigator: useRootNavigator,
    backgroundColor: colors.surfaceLow,
    clipBehavior: Clip.antiAlias,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppRadius.sheet),
      ),
    ),
    builder: (sheetContext) {
      final sheetColors = AppColors.of(sheetContext);
      return SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.sm),
              Center(
                child: Container(
                  width: 36,
                  height: 5,
                  decoration: BoxDecoration(
                    color: sheetColors.border,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ),
              if (title != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal,
                    AppSpacing.sm,
                    AppSpacing.md,
                    AppSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: AppTypeScale.headline(
                            sheetContext,
                            color: sheetColors.textPrimary,
                          ),
                        ),
                      ),
                      CircleIconButton(
                        icon: CupertinoIcons.xmark,
                        tooltip: 'Close',
                        onTap: () => Navigator.of(sheetContext).pop(),
                      ),
                    ],
                  ),
                ),
              Flexible(child: builder(sheetContext)),
            ],
          ),
        ),
      );
    },
  );
}

Future<DateTime?> showIosDatePicker(
  BuildContext context, {
  required DateTime initialDate,
  DateTime? minimumDate,
  DateTime? maximumDate,
  String cancelLabel = 'Cancel',
  String doneLabel = 'Done',
}) {
  var selected = initialDate;
  return showCupertinoModalPopup<DateTime>(
    context: context,
    builder: (popupContext) {
      final colors = AppColors.of(popupContext);
      return Container(
        color: colors.surfaceLow,
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: colors.border, width: 0.5),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.minTouchTarget,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CupertinoButton(
                        minimumSize: const Size(
                          AppSpacing.minTouchTarget,
                          AppSpacing.minTouchTarget,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                        ),
                        onPressed: () => Navigator.of(popupContext).pop(),
                        child: Text(
                          cancelLabel,
                          style: AppTypeScale.callout(
                            popupContext,
                            color: colors.textSecondary,
                          ),
                        ),
                      ),
                      CupertinoButton(
                        minimumSize: const Size(
                          AppSpacing.minTouchTarget,
                          AppSpacing.minTouchTarget,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                        ),
                        onPressed: () {
                          IosHaptics.selection();
                          Navigator.of(popupContext).pop(selected);
                        },
                        child: Text(
                          doneLabel,
                          style: AppTypeScale.headline(
                            popupContext,
                            color: colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 216,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: initialDate,
                  minimumDate: minimumDate,
                  maximumDate: maximumDate,
                  onDateTimeChanged: (value) => selected = value,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Future<bool?> showIosConfirmDialog(
  BuildContext context, {
  required String title,
  String? message,
  String cancelLabel = 'Cancel',
  String confirmLabel = 'Confirm',
  bool isDestructive = false,
}) {
  return showCupertinoDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return CupertinoAlertDialog(
        title: Text(title),
        content: message != null ? Text(message) : null,
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(cancelLabel),
          ),
          CupertinoDialogAction(
            isDestructiveAction: isDestructive,
            onPressed: () {
              IosHaptics.selection();
              Navigator.of(dialogContext).pop(true);
            },
            child: Text(confirmLabel),
          ),
        ],
      );
    },
  );
}

enum _IosStateKind { loading, empty, error }

class IosStateView extends StatelessWidget {
  const IosStateView.loading({super.key, this.message})
    : _kind = _IosStateKind.loading,
      title = null,
      icon = null,
      actionLabel = null,
      onAction = null,
      useOutlinedButton = false;

  const IosStateView.empty({
    super.key,
    required String this.title,
    this.message,
    this.icon = CupertinoIcons.tray,
    this.actionLabel,
    this.onAction,
    this.useOutlinedButton = true,
  }) : _kind = _IosStateKind.empty;

  const IosStateView.error({
    super.key,
    required String this.title,
    this.message,
    this.icon = CupertinoIcons.exclamationmark_circle,
    String retryLabel = 'Retry',
    VoidCallback? onRetry,
    this.useOutlinedButton = false,
  }) : _kind = _IosStateKind.error,
       actionLabel = retryLabel,
       onAction = onRetry;

  final _IosStateKind _kind;
  final String? title;
  final String? message;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool useOutlinedButton;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    if (_kind == _IosStateKind.loading) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CupertinoActivityIndicator(radius: 14),
              if (message != null) ...[
                const SizedBox(height: AppSpacing.md),
                Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: AppTypeScale.subheadline(
                    context,
                    color: colors.textMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    final iconColor = _kind == _IosStateKind.error
        ? colors.error
        : NebulaTheme.accents(context).teal;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              AccentIcon(icon!, size: 56, color: iconColor),
              const SizedBox(height: AppSpacing.md),
            ],
            if (title != null)
              Text(
                title!,
                textAlign: TextAlign.center,
                style: AppTypeScale.headline(
                  context,
                  color: colors.textPrimary,
                ),
              ),
            if (message != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: AppTypeScale.subheadline(
                  context,
                  color: colors.textMuted,
                ),
              ),
            ],
            if (onAction != null && actionLabel != null) ...[
              const SizedBox(height: AppSpacing.xl),
              if (useOutlinedButton)
                OutlinedButton(onPressed: onAction, child: Text(actionLabel!))
              else
                ElevatedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
