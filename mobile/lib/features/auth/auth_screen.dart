import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/ios_components.dart';
import 'auth_controller.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSignUp = false;
  bool _passwordVisible = false;
  bool _missingFields = false;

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
    setState(() => _missingFields = missingFields);
    if (missingFields) return;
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
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authControllerProvider);
    final message = _missingFields
        ? l10n.authFieldsRequired
        : auth.errorMessage == null
        ? null
        : l10n.authFeedback(auth.errorMessage);
    final pendingConfirmation = auth.errorMessage == 'check_email';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: CupertinoButton(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  onPressed: () => ref.read(localeProvider.notifier).toggle(),
                  child: Text(
                    l10n.toggleLanguageLabel,
                    style: TextStyle(
                      color: AppColors.of(context).primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Center(child: AppLogo(size: 56)),
              const SizedBox(height: 16),
              Text(
                l10n.appName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                  color: AppColors.of(context).textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              if (!AppConfig.hasSupabase) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.of(context).surfaceLow,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.of(
                        context,
                      ).streakOrange.withValues(alpha: 0.4),
                      width: 0.8,
                    ),
                  ),
                  child: Text(
                    l10n.supabaseNotConfigured,
                    style: TextStyle(
                      fontSize: 12,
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
                    placeholder: l10n.emailLabel,
                    placeholderStyle: TextStyle(
                      color: AppColors.of(context).textMuted,
                      fontSize: 16,
                    ),
                    style: TextStyle(
                      color: AppColors.of(context).textPrimary,
                      fontSize: 16,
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
                    placeholderStyle: TextStyle(
                      color: AppColors.of(context).textMuted,
                      fontSize: 16,
                    ),
                    style: TextStyle(
                      color: AppColors.of(context).textPrimary,
                      fontSize: 16,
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
                      color: pendingConfirmation
                          ? AppColors.of(context).textSecondary
                          : AppColors.of(context).error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: auth.isSubmitting || !AppConfig.hasSupabase
                    ? null
                    : _submit,
                child: Text(_isSignUp ? l10n.signUp : l10n.signIn),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: auth.isSubmitting || !AppConfig.hasSupabase
                    ? null
                    : () => ref
                          .read(authControllerProvider.notifier)
                          .signInWithGoogle(),
                child: Text(l10n.continueWithGoogle),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => setState(() => _isSignUp = !_isSignUp),
                child: Text(
                  _isSignUp ? l10n.switchToSignIn : l10n.switchToSignUp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
