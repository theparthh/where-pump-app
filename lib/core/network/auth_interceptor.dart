import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/pref_keys.dart';
import '../constants/secure_storage_keys.dart';
import '../services/storage_service.dart';

/// Attaches the stored JWT as `Authorization: Bearer <token>` on every
/// outgoing request.
///
/// On a 401 response it triggers a global logout flow by clearing all auth data.
/// If token is null, skips attaching header (user is on public routes).
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage, {this.onUnauthorized});

  final FlutterSecureStorage _storage;
  final VoidCallback? onUnauthorized;

  // ── outgoing request ──────────────────────────────────────────────────────

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Read token from secure storage
    final token = await _storage.read(key: SecureStorageKeys.authToken);
    
    // If token is null, skip attaching header (user is on public routes)
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    
    handler.next(options);
  }

  // ── error (4xx / 5xx) ─────────────────────────────────────────────────────

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      // Security: On any 401 from any API call, trigger global logout flow
      await _performGlobalLogout();
      
      // Notify listeners (e.g., to navigate to login screen)
      onUnauthorized?.call();
    }
    handler.next(err);
  }

  /// Performs global logout by clearing all authentication data
  Future<void> _performGlobalLogout() async {
    // Delete token from secure storage immediately
    await _storage.delete(key: SecureStorageKeys.authToken);

    // Clear all user data from SharedPreferences
    await StorageService.remove(PrefKeys.authToken);
    await StorageService.remove(PrefKeys.userId);
    await StorageService.remove(PrefKeys.userName);
    await StorageService.remove(PrefKeys.userEmail);
    await StorageService.remove(PrefKeys.userPhone);
    await StorageService.setBool(PrefKeys.isLogin, false);
  }
}
