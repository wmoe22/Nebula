import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../auth/auth_controller.dart';

const _kProKey = 'entitlement_pro_v1';
const _kDiagnosticKey = 'entitlement_diag_completed_v1';
const kProProductId = String.fromEnvironment(
  'PRO_PRODUCT_ID',
  defaultValue: 'jlpt_n5_pro_monthly',
);

class EntitlementState {
  const EntitlementState({
    this.isPro = false,
    this.subscriptionStatusKnown = true,
    this.diagnosticCompleted = false,
    this.isLoading = false,
    this.isPurchasing = false,
    this.storeAvailable = false,
    this.productPrice,
    this.errorMessage,
  });

  final bool isPro;
  final bool subscriptionStatusKnown;
  final bool diagnosticCompleted;
  final bool isLoading;
  final bool isPurchasing;
  final bool storeAvailable;
  final String? productPrice;
  final String? errorMessage;

  EntitlementState copyWith({
    bool? isPro,
    bool? subscriptionStatusKnown,
    bool? diagnosticCompleted,
    bool? isLoading,
    bool? isPurchasing,
    bool? storeAvailable,
    String? productPrice,
    String? errorMessage,
    bool clearError = false,
  }) {
    return EntitlementState(
      isPro: isPro ?? this.isPro,
      subscriptionStatusKnown:
          subscriptionStatusKnown ?? this.subscriptionStatusKnown,
      diagnosticCompleted: diagnosticCompleted ?? this.diagnosticCompleted,
      isLoading: isLoading ?? this.isLoading,
      isPurchasing: isPurchasing ?? this.isPurchasing,
      storeAvailable: storeAvailable ?? this.storeAvailable,
      productPrice: productPrice ?? this.productPrice,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class EntitlementController extends Notifier<EntitlementState> {
  StreamSubscription<List<PurchaseDetails>>? _purchaseSub;
  ProductDetails? _cachedProduct;

  @override
  EntitlementState build() {
    final accountId = ref.watch(currentAccountIdProvider);
    ref.onDispose(() {
      _purchaseSub?.cancel();
    });
    _init(ref, accountId);
    return const EntitlementState(isLoading: true);
  }

  Future<void> _init(Ref operationRef, String? accountId) async {
    _listenToPurchaseStream();
    await _restore(operationRef, accountId);
    if (operationRef.mounted) await loadStoreProduct();
  }

  void _listenToPurchaseStream() {
    if (kIsWeb) return;
    try {
      _purchaseSub = InAppPurchase.instance.purchaseStream.listen(
        _handlePurchaseUpdates,
        onError: (Object error) {
          state = state.copyWith(
            isPurchasing: false,
            errorMessage: 'Store purchase error: $error',
          );
        },
      );
    } catch (_) {
      // Store stream is unavailable in unsupported test or desktop environments.
    }
  }

  Future<void> _handlePurchaseUpdates(List<PurchaseDetails> purchases) async {
    final operationRef = ref;
    for (final purchase in purchases) {
      if (!operationRef.mounted) return;
      var canComplete = true;
      if (purchase.status == PurchaseStatus.pending) {
        state = state.copyWith(isPurchasing: true, clearError: true);
        continue;
      }
      if (purchase.status == PurchaseStatus.error) {
        state = state.copyWith(
          isPurchasing: false,
          errorMessage:
              purchase.error?.message ?? 'Purchase could not be completed.',
        );
      } else if (purchase.status == PurchaseStatus.canceled) {
        state = state.copyWith(isPurchasing: false, clearError: true);
      } else if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        final verified = await _verifyWithBackend(purchase, operationRef);
        if (!operationRef.mounted) return;
        canComplete = verified;
        if (!verified && state.errorMessage == null) {
          state = state.copyWith(
            errorMessage: 'Purchase could not be verified with the server.',
          );
        }
        state = state.copyWith(isPurchasing: false);
      }

      if (canComplete && purchase.pendingCompletePurchase) {
        try {
          await InAppPurchase.instance.completePurchase(purchase);
        } catch (_) {}
      }
    }
  }

  Future<void> loadStoreProduct() async {
    if (kIsWeb) {
      state = state.copyWith(storeAvailable: false);
      return;
    }
    try {
      final available = await InAppPurchase.instance.isAvailable();
      if (!available) {
        state = state.copyWith(storeAvailable: false);
        return;
      }
      final response = await InAppPurchase.instance.queryProductDetails({
        kProProductId,
      });
      final product = response.productDetails.isNotEmpty
          ? response.productDetails.first
          : null;
      _cachedProduct = product;
      state = state.copyWith(
        storeAvailable: true,
        productPrice: product?.price,
      );
    } catch (_) {
      state = state.copyWith(storeAvailable: false);
    }
  }

  String? _accessToken() {
    if (!AppConfig.hasSupabase) return null;
    try {
      return Supabase.instance.client.auth.currentSession?.accessToken;
    } catch (_) {
      return null;
    }
  }

  Future<void> _restore(Ref operationRef, String? accountId) async {
    var isPro = false;
    var statusKnown = !AppConfig.hasSupabase;
    var diagnosticCompleted = false;
    final token = _accessToken();
    if (token != null && accountId != null) {
      final server =
          await _fetchEntitlement(token) ?? await _readEntitlement(accountId);
      isPro = server?.isPro ?? false;
      statusKnown = server != null;
      diagnosticCompleted = server?.diagnosticCompleted ?? false;
    } else if (kDebugMode && !AppConfig.hasSupabase) {
      // Unconfigured development builds can display demo entitlements.
      final prefs = await SharedPreferences.getInstance();
      isPro = prefs.getBool(_kProKey) ?? false;
      diagnosticCompleted = prefs.getBool(_kDiagnosticKey) ?? false;
    }

    if (!operationRef.mounted) return;
    state = state.copyWith(
      isPro: isPro,
      subscriptionStatusKnown: statusKnown,
      diagnosticCompleted: diagnosticCompleted,
      isLoading: false,
    );
  }

  Future<({bool isPro, bool diagnosticCompleted})?> _fetchEntitlement(
    String token,
  ) async {
    try {
      final response = await http
          .get(
            Uri.parse('${AppConfig.apiBaseUrl}/study-hub/entitlement'),
            headers: {'Authorization': 'Bearer $token'},
          )
          .timeout(const Duration(seconds: 6));
      if (response.statusCode != 200) return null;
      return _parseEntitlement(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }

  Future<({bool isPro, bool diagnosticCompleted})?> _readEntitlement(
    String accountId,
  ) async {
    try {
      final row = await Supabase.instance.client
          .from('user_entitlements')
          .select('plan_tier,diagnostic_completed,expires_at')
          .eq('user_id', accountId)
          .maybeSingle()
          .timeout(const Duration(seconds: 6));
      return row == null
          ? (isPro: false, diagnosticCompleted: false)
          : _parseEntitlement(row);
    } catch (_) {
      return null;
    }
  }

  ({bool isPro, bool diagnosticCompleted}) _parseEntitlement(
    Map<String, dynamic> body,
  ) {
    final expires = DateTime.tryParse(body['expires_at']?.toString() ?? '');
    return (
      isPro:
          body['plan_tier'] == 'pro' &&
          expires != null &&
          expires.isAfter(DateTime.now()),
      diagnosticCompleted: body['diagnostic_completed'] == true,
    );
  }

  Future<bool> _verifyWithBackend(
    PurchaseDetails purchase,
    Ref operationRef,
  ) async {
    final token = _accessToken();
    if (token == null) {
      state = state.copyWith(
        errorMessage: 'Sign in required to verify your Pro subscription.',
      );
      return false;
    }

    final provider = !kIsWeb && Platform.isIOS ? 'apple' : 'google';
    try {
      final res = await http
          .post(
            Uri.parse('${AppConfig.apiBaseUrl}/study-hub/entitlement/verify'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'provider': provider,
              'product_id': purchase.productID,
              'transaction_id': purchase.purchaseID,
              'receipt_data': purchase.verificationData.serverVerificationData,
            }),
          )
          .timeout(const Duration(seconds: 12));

      if (res.statusCode == 200) {
        final body = jsonDecode(res.body) as Map<String, dynamic>;
        if (!operationRef.mounted) return false;
        final entitlement = _parseEntitlement(body);
        state = state.copyWith(
          isPro: entitlement.isPro,
          subscriptionStatusKnown: true,
          diagnosticCompleted: entitlement.diagnosticCompleted,
          clearError: true,
        );
        return entitlement.isPro;
      }

      if (!operationRef.mounted) return false;
      String detail = 'Server verification failed (${res.statusCode}).';
      try {
        final decoded = jsonDecode(res.body);
        if (decoded is Map<String, dynamic> && decoded['detail'] is String) {
          detail = decoded['detail'] as String;
        }
      } catch (_) {}
      state = state.copyWith(errorMessage: detail);
      return false;
    } catch (_) {
      if (!operationRef.mounted) return false;
      state = state.copyWith(
        errorMessage: 'Network error while verifying purchase.',
      );
      return false;
    }
  }

  void markDiagnosticCompleted() {
    state = state.copyWith(diagnosticCompleted: true);
  }

  Future<bool> purchasePro() async {
    if (state.isPro) return true;
    state = state.copyWith(isPurchasing: true, clearError: true);

    if (kIsWeb) {
      state = state.copyWith(
        isPurchasing: false,
        errorMessage:
            'In-app purchases are available on the iOS and Android apps.',
      );
      return false;
    }

    if (!state.storeAvailable || _cachedProduct == null) {
      await loadStoreProduct();
    }

    final product = _cachedProduct;
    if (!state.storeAvailable || product == null) {
      state = state.copyWith(
        isPurchasing: false,
        errorMessage:
            'Store subscription "$kProProductId" is not available yet.',
      );
      return false;
    }

    try {
      final param = PurchaseParam(productDetails: product);
      final started = await InAppPurchase.instance.buyNonConsumable(
        purchaseParam: param,
      );
      if (!started) {
        state = state.copyWith(
          isPurchasing: false,
          errorMessage: 'Unable to start store checkout.',
        );
        return false;
      }
      return state.isPro;
    } catch (e) {
      state = state.copyWith(
        isPurchasing: false,
        errorMessage: 'Checkout failed: $e',
      );
      return false;
    }
  }

  Future<bool> restorePurchases() async {
    final operationRef = ref;
    state = state.copyWith(isPurchasing: true, clearError: true);

    if (!kIsWeb && state.storeAvailable) {
      try {
        await InAppPurchase.instance.restorePurchases();
      } catch (_) {}
    }

    final token = _accessToken();
    if (token != null) {
      try {
        final res = await http
            .post(
              Uri.parse(
                '${AppConfig.apiBaseUrl}/study-hub/entitlement/restore',
              ),
              headers: {'Authorization': 'Bearer $token'},
            )
            .timeout(const Duration(seconds: 10));
        if (res.statusCode == 200) {
          final body = jsonDecode(res.body) as Map<String, dynamic>;
          if (!operationRef.mounted) return false;
          final entitlement = _parseEntitlement(body);
          final isPro = entitlement.isPro;
          state = state.copyWith(
            isPro: isPro,
            subscriptionStatusKnown: true,
            diagnosticCompleted: entitlement.diagnosticCompleted,
            isPurchasing: false,
            errorMessage: isPro
                ? null
                : 'No active Pro subscription was found.',
            clearError: isPro,
          );
          return isPro;
        }
      } catch (_) {}
    }

    if (!operationRef.mounted) return false;
    state = state.copyWith(
      isPurchasing: false,
      errorMessage: 'Unable to restore purchases right now.',
    );
    return false;
  }
}

final entitlementProvider =
    NotifierProvider<EntitlementController, EntitlementState>(
      EntitlementController.new,
    );
