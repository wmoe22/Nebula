import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/ios_components.dart';
import 'auth_controller.dart';
import 'password_recovery_screen.dart';

enum AuthPresentation { jlpt, ged }

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key, this.presentation = AuthPresentation.jlpt});

  final AuthPresentation presentation;

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _pendingEmail;
  bool _isSignUp = false;
  bool _passwordVisible = false;
  bool _missingFields = false;
  bool _passwordReset = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (ref.read(authControllerProvider).isSubmitting ||
        !AppConfig.hasSupabase) {
      return;
    }
    final missingFields =
        _emailController.text.trim().isEmpty ||
        _passwordController.text.isEmpty;
    setState(() {
      _pendingEmail = null;
      _missingFields = missingFields;
      _passwordReset = false;
    });
    if (missingFields) return;
    final email = _emailController.text.trim();
    final controller = ref.read(authControllerProvider.notifier);
    if (_isSignUp) {
      await controller.signUpWithEmail(
        _emailController.text,
        _passwordController.text,
      );
    } else {
      await controller.signInWithEmail(
        _emailController.text,
        _passwordController.text,
      );
    }
    if (!mounted || _emailController.text.trim() != email) return;
    final feedback = ref.read(authControllerProvider).errorMessage;
    if (feedback == 'check_email' || feedback == 'email_not_confirmed') {
      setState(() {
        _pendingEmail = email;
        _isSignUp = false;
      });
    }
  }

  Future<void> _recoverPassword() async {
    final recoveredEmail = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) =>
            PasswordRecoveryScreen(initialEmail: _emailController.text.trim()),
      ),
    );
    if (recoveredEmail == null || !mounted) return;
    _emailController.text = recoveredEmail;
    _passwordController.clear();
    setState(() {
      _pendingEmail = null;
      _missingFields = false;
      _passwordReset = true;
      _isSignUp = false;
    });
  }

  void _setMode(bool signUp) {
    ref.read(authControllerProvider.notifier).clearFeedback();
    setState(() {
      _isSignUp = signUp;
      _pendingEmail = null;
      _missingFields = false;
      _passwordReset = false;
      _passwordVisible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isGed = widget.presentation == AuthPresentation.ged;
    final auth = ref.watch(authControllerProvider);
    final message = _passwordReset
        ? l10n.passwordResetComplete
        : _missingFields
        ? l10n.authFieldsRequired
        : auth.errorMessage == null
        ? null
        : l10n.authFeedback(auth.errorMessage);
    final informational = _passwordReset || auth.errorMessage == 'check_email';

    final languageButton = CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      onPressed: () => ref
          .read((isGed ? gedLocaleProvider : localeProvider).notifier)
          .toggle(),
      child: Text(
        l10n.toggleLanguageLabel,
        style: TextStyle(
          color: AppColors.of(context).primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(alignment: Alignment.centerRight, child: languageButton),
              const SizedBox(height: 16),
              const Center(child: AppLogo(size: 72)),
              if (isGed) ...[
                Text(
                  AppConfig.gedAppName,
                  style: AppTypeScale.headline(context),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxl),
                Semantics(
                  header: true,
                  child: Text(
                    _isSignUp ? l10n.welcome : l10n.welcomeBack,
                    style: AppTypeScale.pageTitle(context),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _isSignUp ? l10n.gedSignUpIntro : l10n.gedSignInIntro,
                  style: AppTypeScale.body(
                    context,
                    color: AppColors.of(context).textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ] else ...[
                const SizedBox(height: 16),
                Text(
                  l10n.appName,
                  style: AppTypeScale.pageTitle(context),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 24),
              if (!AppConfig.hasSupabase) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.of(context).surfaceLow,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(
                      color: AppColors.of(
                        context,
                      ).streakOrange.withValues(alpha: 0.4),
                      width: 0.8,
                    ),
                  ),
                  child: Text(
                    l10n.supabaseNotConfigured,
                    style: AppTypeScale.caption1(
                      context,
                      color: AppColors.of(context).streakOrange,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 16),
              ],
              IosGroupedSection(
                children: [
                  CupertinoTextField(
                    controller: _emailController,
                    onChanged: (_) {
                      if (_pendingEmail != null) {
                        setState(() => _pendingEmail = null);
                        ref.read(authControllerProvider.notifier).clearFeedback();
                      }
                    },
                    placeholder: l10n.emailLabel,
                    placeholderStyle: AppTypeScale.callout(
                      context,
                      color: AppColors.of(context).textMuted,
                    ),
                    style: AppTypeScale.callout(
                      context,
                      color: AppColors.of(context).textPrimary,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: const BoxDecoration(color: Colors.transparent),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.email],
                    autocorrect: false,
                  ),
                  CupertinoTextField(
                    controller: _passwordController,
                    placeholder: l10n.passwordLabel,
                    placeholderStyle: AppTypeScale.callout(
                      context,
                      color: AppColors.of(context).textMuted,
                    ),
                    style: AppTypeScale.callout(
                      context,
                      color: AppColors.of(context).textPrimary,
                    ),
                    padding: const EdgeInsets.fromLTRB(16, 14, 4, 14),
                    decoration: const BoxDecoration(color: Colors.transparent),
                    obscureText: !_passwordVisible,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    autofillHints: [
                      _isSignUp
                          ? AutofillHints.newPassword
                          : AutofillHints.password,
                    ],
                    suffix: Semantics(
                      label: _passwordVisible
                          ? l10n.hidePasswordLabel
                          : l10n.showPasswordLabel,
                      button: true,
                      child: SizedBox(
                        width: 44,
                        height: 44,
                        child: CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => setState(
                            () => _passwordVisible = !_passwordVisible,
                          ),
                          child: Icon(
                            _passwordVisible
                                ? CupertinoIcons.eye_slash
                                : CupertinoIcons.eye,
                            size: 20,
                            color: AppColors.of(context).textMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (message != null) ...[
                const SizedBox(height: 12),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    message,
                    style: AppTypeScale.footnote(
                      context,
                      color: informational
                          ? AppColors.of(context).textSecondary
                          : AppColors.of(context).error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              if (_pendingEmail case final String email)
                TextButton(
                  onPressed: auth.isSubmitting
                      ? null
                      : () => ref
                            .read(authControllerProvider.notifier)
                            .resendConfirmation(email),
                  child: Text(l10n.resendConfirmation, textAlign: TextAlign.center),
                ),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: auth.isSubmitting || !AppConfig.hasSupabase
                    ? null
                    : _submit,
                child: Text(
                  _isSignUp ? l10n.signUp : l10n.signIn,
                  textAlign: TextAlign.center,
                ),
              ),
              if (!_isSignUp && AppConfig.hasSupabase && !kIsWeb)
                TextButton(
                  onPressed: auth.isSubmitting ? null : _recoverPassword,
                  child: Text(l10n.forgotPassword, textAlign: TextAlign.center),
                ),
              if (!isGed) ...[
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: auth.isSubmitting || !AppConfig.hasSupabase
                      ? null
                      : () => ref
                            .read(authControllerProvider.notifier)
                            .signInWithGoogle(),
                  child: Text(l10n.continueWithGoogle),
                ),
              ],
              const SizedBox(height: 6),
              TextButton(
                onPressed: auth.isSubmitting
                    ? null
                    : () => _setMode(!_isSignUp),
                child: Text(
                  _isSignUp ? l10n.switchToSignIn : l10n.switchToSignUp,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
