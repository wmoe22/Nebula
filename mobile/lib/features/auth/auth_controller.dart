import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

import '../../core/config/app_config.dart';
import 'auth_state.dart';

class AuthController extends Notifier<AuthState> {
  StreamSubscription<dynamic>? _authSub;

  @override
  AuthState build() {
    ref.onDispose(() => _authSub?.cancel());
    return _restoreSession();
  }

  AuthState _restoreSession() {
    if (AppConfig.hasSupabase) {
      final client = Supabase.instance.client;
      _authSub?.cancel();
      _authSub = client.auth.onAuthStateChange.listen((data) {
        final session = data.session;
        if (session != null) {
          state = _authenticated(session.user);
        } else if (state.status == AuthStatus.authenticated) {
          // Signed out / session revoked / expired: drop back to
          // unauthenticated instead of staying authenticated forever.
          state = const AuthState.unauthenticated();
        }
      });

      final currentSession = client.auth.currentSession;
      if (currentSession != null) {
        return _authenticated(currentSession.user);
      }
    }

    return const AuthState.unauthenticated();
  }

  AuthState _authenticated(User user, {String? fallbackEmail}) {
    if (user.isAnonymous || user.id.trim().isEmpty) {
      return const AuthState.unauthenticated();
    }
    final metadata = user.userMetadata;
    final names = [
      metadata?['full_name'],
      metadata?['name'],
    ].whereType<String>().map((value) => value.trim());
    return AuthState.authenticated(
      userId: user.id,
      email: user.email ?? fallbackEmail,
      displayName: names.where((name) => name.isNotEmpty).firstOrNull,
      isAdmin: user.appMetadata['role'] == 'admin',
    );
  }

  Future<void> signInWithEmail(String email, String password) async {
    if (!AppConfig.hasSupabase) return;
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final res = await Supabase.instance.client.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
      final user = res.session?.user;
      if (user == null) {
        state = const AuthState.unauthenticated();
      } else {
        state = _authenticated(user);
      }
    } on AuthException catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: e.code ?? 'auth_unavailable',
      );
    } catch (_) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'auth_unavailable',
      );
    }
  }

  Future<void> signUpWithEmail(String email, String password) async {
    if (!AppConfig.hasSupabase) return;
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final res = await Supabase.instance.client.auth.signUp(
        email: email.trim(),
        password: password,
      );
      final user = res.session?.user;
      if (user == null) {
        // Email confirmation pending: no session yet, so the user is
        // NOT authenticated until they confirm via the email link.
        state = state.copyWith(
          isSubmitting: false,
          errorMessage: 'check_email',
        );
        return;
      }
      state = _authenticated(user, fallbackEmail: email.trim());
    } on AuthException catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: e.code ?? 'auth_unavailable',
      );
    } catch (_) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'auth_unavailable',
      );
    }
  }

  Future<void> resendConfirmation(String email) async {
    if (!AppConfig.hasSupabase || state.isSubmitting || email.trim().isEmpty) {
      return;
    }
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      await Supabase.instance.client.auth.resend(
        type: OtpType.signup,
        email: email.trim(),
      );
      state = state.copyWith(isSubmitting: false, errorMessage: 'check_email');
    } on AuthException catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: e.code ?? 'confirmation_failed',
      );
    } catch (_) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'confirmation_failed',
      );
    }
  }

  Future<void> signInWithGoogle() async {
    if (!AppConfig.hasSupabase) return;
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      await Supabase.instance.client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'com.jlptn5my.app://login-callback',
      );
      state = state.copyWith(isSubmitting: false);
    } on AuthException catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: e.code ?? 'auth_unavailable',
      );
    } catch (_) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'auth_unavailable',
      );
    }
  }

  Future<void> signOut() async {
    if (AppConfig.hasSupabase) {
      await Supabase.instance.client.auth.signOut();
    }
    state = const AuthState.unauthenticated();
  }

  void clearFeedback() => state = state.copyWith(clearError: true);
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

final currentAccountIdProvider = Provider<String?>(
  (ref) => ref.watch(authControllerProvider.select((auth) => auth.userId)),
);

String accountPreferenceKey(String key, String? accountId) =>
    accountId == null ? key : '$key.$accountId';
