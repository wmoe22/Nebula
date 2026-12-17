import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';

enum _RecoveryStep { email, code, password }

class PasswordRecoveryScreen extends StatefulWidget {
  const PasswordRecoveryScreen({super.key, required this.initialEmail});

  final String initialEmail;

  @override
  State<PasswordRecoveryScreen> createState() => _PasswordRecoveryScreenState();
}

class _PasswordRecoveryScreenState extends State<PasswordRecoveryScreen> {
  final _form = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.initialEmail);
  final _code = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();

  // Keep recovery credentials in memory and separate from the learner session.
  late final _recovery = GoTrueClient(
    url: '${AppConfig.effectiveSupabaseUrl}/auth/v1',
    headers: {
      'apikey': AppConfig.supabasePublishableKey,
      'Authorization': 'Bearer ${AppConfig.supabasePublishableKey}',
    },
    autoRefreshToken: false,
    flowType: AuthFlowType.implicit,
  );

  _RecoveryStep _step = _RecoveryStep.email;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    _password.dispose();
    _confirmation.dispose();
    _recovery.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on AuthException catch (error) {
      if (mounted) setState(() => _error = error.code ?? 'unavailable');
    } catch (_) {
      if (mounted) setState(() => _error = 'unavailable');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendCode() async {
    try {
      await _recovery.resetPasswordForEmail(_email.text.trim());
    } on AuthException catch (error) {
      if (error.code != 'user_not_found') rethrow;
    }
    if (!mounted) return;
    _code.clear();
    setState(() => _step = _RecoveryStep.code);
  }

  Future<void> _verifyCode() async {
    final response = await _recovery.verifyOTP(
      email: _email.text.trim(),
      token: _code.text.trim(),
      type: OtpType.recovery,
    );
    if (!mounted) return;
    setState(() {
      if (response.session == null) {
        _error = 'otp_expired';
      } else {
        _code.clear();
        _step = _RecoveryStep.password;
      }
    });
  }

  Future<void> _savePassword() async {
    await _recovery.updateUser(UserAttributes(password: _password.text));
    try {
      await _recovery.signOut();
    } on AuthException {
      // The password was saved. Disposing this client discards its session.
    }
    if (mounted) Navigator.of(context).pop(_email.text.trim());
  }

  Future<void> _submit() async {
    if (_busy || !(_form.currentState?.validate() ?? false)) return;
    await _run(switch (_step) {
      _RecoveryStep.email => _sendCode,
      _RecoveryStep.code => _verifyCode,
      _RecoveryStep.password => _savePassword,
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final submitLabel = switch (_step) {
      _RecoveryStep.email => l10n.sendResetCode,
      _RecoveryStep.code => l10n.verifyResetCode,
      _RecoveryStep.password => l10n.saveNewPassword,
    };
    final message = switch (_error) {
      null => null,
      'weak_password' => l10n.authFeedback('weak_password'),
      'otp_expired' || 'invalid_otp' => l10n.invalidResetCode,
      'over_email_send_rate_limit' ||
      'over_request_rate_limit' => l10n.resetRateLimited,
      _ => l10n.passwordResetFailed,
    };
    String? requiredValue(String? value) =>
        value == null || value.trim().isEmpty ? l10n.fieldRequired : null;

    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.resetPassword)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _form,
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    if (_step == _RecoveryStep.email)
                      TextFormField(
                        controller: _email,
                        decoration: InputDecoration(labelText: l10n.emailLabel),
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        enabled: !_busy,
                        validator: requiredValue,
                        onFieldSubmitted: (_) => _submit(),
                      ),
                    if (_step == _RecoveryStep.code) ...[
                      Semantics(
                        liveRegion: true,
                        child: Text(l10n.resetCodeSent),
                      ),
                      const SizedBox(height: 8),
                      Text(_email.text.trim()),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _code,
                        decoration: InputDecoration(
                          labelText: l10n.resetCodeLabel,
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        autofillHints: const [AutofillHints.oneTimeCode],
                        enabled: !_busy,
                        validator: requiredValue,
                        onFieldSubmitted: (_) => _submit(),
                      ),
                    ],
                    if (_step == _RecoveryStep.password) ...[
                      TextFormField(
                        controller: _password,
                        decoration: InputDecoration(
                          labelText: l10n.newPasswordLabel,
                        ),
                        obscureText: true,
                        textInputAction: TextInputAction.next,
                        enabled: !_busy,
                        validator: requiredValue,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _confirmation,
                        decoration: InputDecoration(
                          labelText: l10n.confirmPasswordLabel,
                        ),
                        obscureText: true,
                        enabled: !_busy,
                        validator: (value) => value == _password.text
                            ? null
                            : l10n.passwordsDoNotMatch,
                        onFieldSubmitted: (_) => _submit(),
                      ),
                    ],
                    if (message != null) ...[
                      const SizedBox(height: 16),
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          message,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    if (_busy) const LinearProgressIndicator(),
                    ElevatedButton(
                      onPressed: _busy ? null : _submit,
                      child: Text(submitLabel),
                    ),
                    if (_step == _RecoveryStep.code)
                      TextButton(
                        onPressed: _busy ? null : () => _run(_sendCode),
                        child: Text(l10n.resendResetCode),
                      ),
                    if (_step == _RecoveryStep.code)
                      TextButton(
                        onPressed: _busy
                            ? null
                            : () => setState(() {
                                _code.clear();
                                _error = null;
                                _step = _RecoveryStep.email;
                              }),
                        child: Text(l10n.changeResetEmail),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
