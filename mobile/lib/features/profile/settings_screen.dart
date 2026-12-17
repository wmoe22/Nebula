import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_mode_controller.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';
import '../auth/auth_controller.dart';
import '../entitlements/entitlement_repository.dart';
import 'account_deletion.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key, this.showSubscription = true});

  final bool showSubscription;

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _accountBusy = false;
  bool _savingTheme = false;

  String _themeName(AppLocalizations l10n, ThemeMode mode) => switch (mode) {
    ThemeMode.system => l10n.systemThemeLabel,
    ThemeMode.light => l10n.lightThemeLabel,
    ThemeMode.dark => l10n.darkThemeLabel,
  };

  Future<void> _pickTheme(ThemeMode current) async {
    final l10n = AppLocalizations.of(context);
    final selected = await showIosSheet<ThemeMode>(
      context,
      title: l10n.themeLabel,
      builder: (sheetContext) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: IosGroupedSection(
          children: [
            for (final mode in ThemeMode.values)
              IosGroupedRow(
                title: Text(_themeName(l10n, mode)),
                trailing: mode == current
                    ? const Icon(CupertinoIcons.checkmark)
                    : null,
                onTap: () => Navigator.of(sheetContext).pop(mode),
              ),
          ],
        ),
      ),
    );
    if (selected == null || selected == current || !mounted) return;
    setState(() => _savingTheme = true);
    try {
      await ref.read(themeModeProvider.notifier).setMode(selected);
    } catch (_) {
      if (mounted) {
        IosFeedback.show(
          context,
          message: l10n.themeSaveFailed,
          tone: IosFeedbackTone.error,
        );
      }
    } finally {
      if (mounted) setState(() => _savingTheme = false);
    }
  }

  Future<void> _openLink(Uri uri) async {
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } catch (_) {}
    if (!mounted) return;
    IosFeedback.show(
      context,
      message: AppLocalizations.of(context).settingsLinkFailed,
      tone: IosFeedbackTone.error,
    );
  }

  Future<void> _manageSubscription() {
    final l10n = AppLocalizations.of(context);
    return showIosSheet<void>(
      context,
      title: l10n.manageSubscription,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: IosGroupedSection(
          children: [
            IosGroupedRow(
              title: const Text('App Store'),
              onTap: () => _openLink(
                Uri.https('apps.apple.com', '/account/subscriptions'),
              ),
            ),
            IosGroupedRow(
              title: const Text('Google Play'),
              onTap: () => _openLink(
                Uri.https('play.google.com', '/store/account/subscriptions'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmAccountAction({required bool delete}) async {
    final l10n = AppLocalizations.of(context);
    final accountId = ref.read(authControllerProvider).userId;
    final confirmed = await showIosConfirmDialog(
      context,
      title: delete ? l10n.deleteAccountConfirmTitle : l10n.signOutConfirmTitle,
      message: !delete
          ? l10n.signOutConfirmBody
          : widget.showSubscription
          ? l10n.deleteAccountConfirmBody
          : l10n.deleteStudyAccountConfirmBody,
      confirmLabel: delete ? l10n.deleteAccount : l10n.signOut,
      cancelLabel: l10n.cancelLabel,
      isDestructive: true,
    );
    if (confirmed != true ||
        !mounted ||
        _accountBusy ||
        ref.read(authControllerProvider).userId != accountId) {
      return;
    }

    setState(() => _accountBusy = true);
    try {
      if (delete) {
        await ref.read(deleteAccountProvider)();
      } else {
        await ref.read(authControllerProvider.notifier).signOut();
      }
    } catch (_) {
      if (mounted) {
        IosFeedback.show(
          context,
          message: delete ? l10n.deleteAccountFailed : l10n.signOutFailed,
          tone: IosFeedbackTone.error,
        );
      }
    } finally {
      if (mounted) setState(() => _accountBusy = false);
    }
  }

  Widget _linkRow(String label, Uri? url, IconData icon) {
    return IosGroupedRow(
      leading: Icon(icon, color: AppColors.of(context).primary, size: 20),
      title: Text(label),
      subtitle: url == null
          ? Text(AppLocalizations.of(context).settingsLinkUnavailable)
          : null,
      onTap: url == null ? null : () => _openLink(url),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final auth = ref.watch(authControllerProvider);
    final themeMode = ref.watch(themeModeProvider);
    final entitlement = widget.showSubscription
        ? ref.watch(entitlementProvider)
        : null;

    return PopScope(
      canPop: !_accountBusy,
      child: Scaffold(
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              IosHeader(title: l10n.preferencesHeader, showBack: true),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal,
                    12,
                    AppSpacing.screenHorizontal,
                    24,
                  ),
                  children: [
                    IosGroupedSection(
                      header: l10n.appearanceLabel,
                      children: [
                        IosGroupedRow(
                          leading: Icon(
                            CupertinoIcons.circle_lefthalf_fill,
                            color: colors.primary,
                            size: 20,
                          ),
                          title: Text(l10n.themeLabel),
                          trailing: Text(
                            _themeName(
                              l10n,
                              themeMode.value ?? ThemeMode.system,
                            ),
                          ),
                          onTap: themeMode.isLoading || _savingTheme
                              ? null
                              : () => _pickTheme(
                                  themeMode.value ?? ThemeMode.system,
                                ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sectionGap),
                    IosGroupedSection(
                      header: l10n.accountHeader,
                      children: [
                        if (auth.email case final String email)
                          IosGroupedRow(
                            leading: Icon(
                              CupertinoIcons.envelope,
                              color: colors.primary,
                              size: 20,
                            ),
                            title: Text(l10n.emailLabel),
                            subtitle: Text(email),
                          ),
                        if (_accountBusy) const LinearProgressIndicator(),
                        IosGroupedRow(
                          leading: Icon(
                            CupertinoIcons.square_arrow_right,
                            color: colors.error,
                            size: 20,
                          ),
                          title: Text(
                            l10n.signOut,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: colors.error,
                            ),
                          ),
                          onTap: _accountBusy || !auth.canAccessApp
                              ? null
                              : () => _confirmAccountAction(delete: false),
                        ),
                        IosGroupedRow(
                          leading: Icon(
                            CupertinoIcons.trash,
                            color: colors.error,
                            size: 20,
                          ),
                          title: Text(
                            l10n.deleteAccount,
                            style: TextStyle(color: colors.error),
                          ),
                          subtitle:
                              auth.canAccessApp && !AppConfig.hasAccountApi
                              ? Text(l10n.settingsLinkUnavailable)
                              : null,
                          onTap:
                              _accountBusy ||
                                  !auth.canAccessApp ||
                                  auth.userId == null ||
                                  !AppConfig.hasSupabase ||
                                  !AppConfig.hasAccountApi
                              ? null
                              : () => _confirmAccountAction(delete: true),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sectionGap),
                    IosGroupedSection(
                      header: l10n.supportAndLegal,
                      children: [
                        _linkRow(
                          l10n.contactSupport,
                          AppConfig.supportUrl,
                          CupertinoIcons.question_circle,
                        ),
                        _linkRow(
                          l10n.privacyPolicy,
                          AppConfig.privacyPolicyUrl,
                          CupertinoIcons.lock,
                        ),
                        _linkRow(
                          l10n.termsOfService,
                          AppConfig.termsOfServiceUrl,
                          CupertinoIcons.doc_text,
                        ),
                      ],
                    ),
                    if (entitlement != null) ...[
                      const SizedBox(height: AppSpacing.sectionGap),
                      IosGroupedSection(
                        header: l10n.subscriptionHeader,
                        children: [
                          IosGroupedRow(
                            leading: Icon(
                              CupertinoIcons.creditcard,
                              color: colors.primary,
                              size: 20,
                            ),
                            title: Text(l10n.subscriptionStatus),
                            subtitle: Text(switch (entitlement) {
                              EntitlementState(isLoading: true) =>
                                l10n.subscriptionChecking,
                              EntitlementState(
                                subscriptionStatusKnown: false,
                              ) =>
                                l10n.subscriptionUnknown,
                              EntitlementState(isPro: true) => 'Pro',
                              _ => l10n.subscriptionFree,
                            }),
                            onTap:
                                entitlement.isLoading ||
                                    entitlement.subscriptionStatusKnown
                                ? null
                                : () => ref.invalidate(entitlementProvider),
                          ),
                          IosGroupedRow(
                            title: Text(l10n.manageSubscription),
                            onTap: _manageSubscription,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
