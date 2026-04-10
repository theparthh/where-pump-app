import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/secure_storage_keys.dart';

/// Provider for FlutterSecureStorage instance
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
});

/// Provider that reads the JWT token from secure storage
/// Returns null if no token exists
final tokenProvider = FutureProvider<String?>((ref) async {
  final storage = ref.watch(secureStorageProvider);
  return storage.read(key: SecureStorageKeys.authToken);
});

/// Provider that checks if user is logged in based on token existence
final isLoggedInProvider = FutureProvider<bool>((ref) async {
  final token = await ref.watch(tokenProvider.future);
  return token != null && token.isNotEmpty;
});
