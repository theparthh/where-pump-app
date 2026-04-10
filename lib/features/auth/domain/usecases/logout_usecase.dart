import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../core/constants/pref_keys.dart';
import '../../../../core/constants/secure_storage_keys.dart';
import '../../../../core/providers/token_provider.dart';
import '../../../../core/services/storage_service.dart';

/// Use case for logging out the user
/// Clears all authentication data and invalidates Riverpod caches
class LogoutUseCase {
  LogoutUseCase(this._storage, this._ref);

  final FlutterSecureStorage _storage;
  final Ref _ref;

  /// Executes the logout process
  /// 1. Deletes token from secure storage
  /// 2. Clears all user data from SharedPreferences
  /// 3. Invalidates all Riverpod provider caches
  Future<void> call() async {
    // Delete token from secure storage immediately (security requirement)
    await _storage.delete(key: SecureStorageKeys.authToken);

    // Clear all user data from SharedPreferences
    await StorageService.remove(PrefKeys.authToken);
    await StorageService.remove(PrefKeys.userId);
    await StorageService.remove(PrefKeys.userName);
    await StorageService.remove(PrefKeys.userEmail);
    await StorageService.remove(PrefKeys.userPhone);
    await StorageService.setBool(PrefKeys.isLogin, false);

    // Invalidate all Riverpod provider caches
    _ref.invalidate(tokenProvider);
    _ref.invalidate(isLoggedInProvider);
    // Note: currentUserProvider will be invalidated when needed by the caller
  }
}

/// Provider for LogoutUseCase
final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return LogoutUseCase(storage, ref);
});
