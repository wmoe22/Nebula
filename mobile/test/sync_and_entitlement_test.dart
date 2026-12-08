import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jlpt_n5_mobile/core/db/app_database.dart';
import 'package:jlpt_n5_mobile/features/auth/auth_state.dart';
import 'package:jlpt_n5_mobile/features/entitlements/entitlement_repository.dart';
import 'package:jlpt_n5_mobile/features/sync/sync_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Records requests and replies with a canned status/body (or throws).
class RecordingClient extends MockClient {
  RecordingClient(this.statusCode, {this.throwOnSend = false})
    : super((request) async {
        if (throwOnSend) throw Exception('network down');
        lastBody = request.body;
        lastHeaders = request.headers;
        return http.Response('{}', statusCode, headers: {
          'content-type': 'application/json',
        });
      });

  final int statusCode;
  final bool throwOnSend;
  static String? lastBody;
  static Map<String, String>? lastHeaders;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SyncService', () {
    late AppDatabase db;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      db = AppDatabase(NativeDatabase.memory());
      await db.recordQuestionAttempt(
        attemptId: 'a1',
        questionId: 'q1',
        skill: 'vocab',
        correct: true,
      );
    });

    tearDown(() async => db.close());

    SyncService service(http.Client client, {String? token = 'tok-1'}) {
      return SyncService(
        db: db,
        httpClient: client,
        enabledOverride: true,
        tokenProvider: () async => token,
      );
    }

    test('no token -> false, no request, attempts stay unsynced', () async {
      RecordingClient.lastBody = null;
      final ok = await service(
        RecordingClient(200),
        token: null,
      ).syncIfAuthenticated();
      expect(ok, isFalse);
      expect(RecordingClient.lastBody, isNull);
      expect(await db.getUnsyncedQuestionAttempts(), hasLength(1));
    });

    test('200 -> true, payload contains attempt, attempts marked synced', () async {
      final ok = await service(RecordingClient(200)).syncIfAuthenticated();
      expect(ok, isTrue);

      final body = jsonDecode(RecordingClient.lastBody!) as Map<String, dynamic>;
      final attempts = body['question_attempts'] as List;
      expect(attempts, hasLength(1));
      expect(attempts.single['id'], 'a1');
      expect(attempts.single['question_id'], 'q1');
      expect(attempts.single['correct'], isTrue);
      expect(
        RecordingClient.lastHeaders?['Authorization'],
        'Bearer tok-1',
      );

      expect(await db.getUnsyncedQuestionAttempts(), isEmpty);
    });

    test('500 -> false, attempts remain unsynced for retry', () async {
      final ok = await service(RecordingClient(500)).syncIfAuthenticated();
      expect(ok, isFalse);
      expect(await db.getUnsyncedQuestionAttempts(), hasLength(1));
    });

    test('network throw -> false, attempts remain unsynced', () async {
      final ok = await service(
        RecordingClient(200, throwOnSend: true),
      ).syncIfAuthenticated();
      expect(ok, isFalse);
      expect(await db.getUnsyncedQuestionAttempts(), hasLength(1));
    });

    test('disabled service -> false without token lookup', () async {
      var tokenLookups = 0;
      final svc = SyncService(
        db: db,
        httpClient: RecordingClient(200),
        enabledOverride: false,
        tokenProvider: () async {
          tokenLookups++;
          return 'tok';
        },
      );
      expect(await svc.syncIfAuthenticated(), isFalse);
      expect(tokenLookups, 0);
    });
  });

  group('EntitlementState', () {
    test('copyWith clearError actually clears the error', () {
      const state = EntitlementState(errorMessage: 'boom');
      expect(state.copyWith(isPro: true).errorMessage, 'boom');
      expect(state.copyWith(clearError: true).errorMessage, isNull);
      expect(state.copyWith(isPro: true).isPro, isTrue);
    });
  });

  group('EntitlementController restore (no server session)', () {
    testWidgets('restores cached Pro + diagnostic flags from prefs', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({
        'entitlement_pro_v1': true,
        'entitlement_diag_completed_v1': true,
      });
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(entitlementProvider);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      final state = container.read(entitlementProvider);
      expect(state.isLoading, isFalse);
      expect(state.isPro, isTrue);
      expect(state.diagnosticCompleted, isTrue);
    });

    testWidgets('defaults to free when prefs are empty', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(entitlementProvider);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      final state = container.read(entitlementProvider);
      expect(state.isLoading, isFalse);
      expect(state.isPro, isFalse);
      expect(state.diagnosticCompleted, isFalse);
    });
  });

  group('AuthState', () {
    test('copyWith clearError clears a previous error', () {
      const state = AuthState.unauthenticated(errorMessage: 'old error');
      // Regression: errorMessage: null used to be a no-op.
      expect(state.copyWith(isSubmitting: true).errorMessage, 'old error');
      expect(
        state.copyWith(isSubmitting: true, clearError: true).errorMessage,
        isNull,
      );
    });

    test('canAccessApp only when authenticated', () {
      expect(const AuthState.loading().canAccessApp, isFalse);
      expect(const AuthState.unauthenticated().canAccessApp, isFalse);
      expect(const AuthState.authenticated().canAccessApp, isTrue);
    });
  });
}
