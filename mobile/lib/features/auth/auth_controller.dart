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
          state = AuthState.authenticated(
            userId: session.user.id,
            email: session.user.email,
            isAdmin: session.user.appMetadata['role'] == 'admin',
          );
        } else if (state.status == AuthStatus.authenticated) {
          // Signed out / session revoked / expired: drop back to
          // unauthenticated instead of staying authenticated forever.
          state = const AuthState.unauthenticated();
        }
      });

      final currentSession = client.auth.currentSession;
      if (currentSession != null) {
        return AuthState.authenticated(
          userId: currentSession.user.id,
          email: currentSession.user.email,
          isAdmin: currentSession.user.appMetadata['role'] == 'admin',
        );
      }
    }

    return const AuthState.unauthenticated();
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
        state = AuthState.authenticated(
          userId: user.id,
          email: user.email,
          isAdmin: user.appMetadata['role'] == 'admin',
        );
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
      state = AuthState.authenticated(
        userId: user.id,
        email: user.email ?? email.trim(),
        isAdmin: user.appMetadata['role'] == 'admin',
      );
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
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

final currentAccountIdProvider = Provider<String?>(
  (ref) => ref.watch(authControllerProvider.select((auth) => auth.userId)),
);

String accountPreferenceKey(String key, String? accountId) =>
    accountId == null ? key : '$key.$accountId';
