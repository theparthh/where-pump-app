import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/constants/pref_keys.dart';
import '../../../core/constants/secure_storage_keys.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/providers/token_provider.dart';
import '../../../core/services/storage_service.dart';
import '../model/login_request_model.dart';
import '../model/register_request_model.dart';
import '../repository/auth_repository.dart';
import '../state/login_state.dart';
import '../state/profile_state.dart';
import '../state/register_state.dart';

final authRepositoryProvider = Provider<IAuthAPIRepo>((_) => AuthRepository());

// ─── Register ────────────────────────────────────────────────────────────────

final registerControllerProvider =
    StateNotifierProvider.autoDispose<RegisterController, RegisterState>(
  (ref) => RegisterController(ref.read(authRepositoryProvider), ref),
);

class RegisterController extends StateNotifier<RegisterState> {
  final IAuthAPIRepo _repo;
  final Ref _ref;
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  RegisterController(this._repo, this._ref) : super(const RegisterState());

  Future<void> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    state = state.copyWith(status: RegisterStatus.loading);

    final result = await _repo.register(RegisterRequestModel(
      name: fullName,
      email: email,
      phone: phone,
      password: password,
    ));

    await result.fold(
      (e) async => state = state.copyWith(
        status: RegisterStatus.failure,
        errorMessage: e.message.isNotEmpty ? e.message : 'Registration failed',
      ),
      (data) async {
        try {
          final token = data['token']?.toString() ?? '';
          if (token.isNotEmpty) {
            // Store in both secure storage (for DioClient) and shared prefs (for legacy).
            await _storage.write(key: SecureStorageKeys.authToken, value: token);
            await StorageService.setString(PrefKeys.authToken, token);
          }
          await StorageService.setString(PrefKeys.userId, data['id']?.toString() ?? '');
          await StorageService.setString(PrefKeys.userName, data['name']?.toString() ?? '');
          await StorageService.setString(PrefKeys.userEmail, data['email']?.toString() ?? '');
          await StorageService.setBool(PrefKeys.isLogin, true);
          
          // Invalidate token and user providers to refresh state
          _ref.invalidate(tokenProvider);
          _ref.invalidate(isLoggedInProvider);
        } catch (_) {}
        state = state.copyWith(status: RegisterStatus.success);
      },
    );
  }

  void reset() => state = const RegisterState();
}

// ─── Login ───────────────────────────────────────────────────────────────────

final loginControllerProvider =
    StateNotifierProvider.autoDispose<LoginController, LoginState>(
  (ref) => LoginController(ref.read(authRepositoryProvider), ref),
);

class LoginController extends StateNotifier<LoginState> {
  final IAuthAPIRepo _repo;
  final Ref _ref;
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  LoginController(this._repo, this._ref) : super(const LoginState());

  Future<void> login({required String email, required String password}) async {
    state = state.copyWith(status: LoginStatus.loading);

    final result = await _repo.login(LoginRequestModel(email: email, password: password));

    await result.fold(
      (e) async {
        // Clear any stale token on failed login attempt
        await _clearAuthData();
        
        // Security: On 401, show generic message (never distinguish between invalid email/password)
        final errorMessage = e is UnauthorizedException
            ? 'Invalid email or password'
            : (e.message.isNotEmpty ? e.message : 'Login failed');
        
        state = state.copyWith(
          status: LoginStatus.failure,
          errorMessage: errorMessage,
        );
      },
      (data) async {
        try {
          final token = data['token']?.toString() ?? '';
          if (token.isNotEmpty) {
            await _storage.write(key: SecureStorageKeys.authToken, value: token);
            await StorageService.setString(PrefKeys.authToken, token);
          }
          await StorageService.setString(PrefKeys.userId, data['id']?.toString() ?? '');
          await StorageService.setString(PrefKeys.userName, data['name']?.toString() ?? '');
          await StorageService.setString(PrefKeys.userEmail, data['email']?.toString() ?? '');
          await StorageService.setBool(PrefKeys.isLogin, true);
          
          // Invalidate token and user providers to refresh state
          _ref.invalidate(tokenProvider);
          _ref.invalidate(isLoggedInProvider);
        } catch (_) {}
        state = state.copyWith(status: LoginStatus.success);
      },
    );
  }

  Future<void> _clearAuthData() async {
    await _storage.delete(key: SecureStorageKeys.authToken);
    await StorageService.setBool(PrefKeys.isLogin, false);
    await StorageService.remove(PrefKeys.authToken);
  }

  void reset() => state = const LoginState();
}

// ─── Profile ─────────────────────────────────────────────────────────────────

final profileControllerProvider =
    StateNotifierProvider.autoDispose<ProfileController, ProfileState>(
  (ref) => ProfileController(ref.read(authRepositoryProvider)),
);

class ProfileController extends StateNotifier<ProfileState> {
  final IAuthAPIRepo _repo;
  ProfileController(this._repo) : super(const ProfileState());

  Future<void> loadProfile() async {
    state = state.copyWith(status: ProfileStatus.loading);
    final result = await _repo.getProfile();
    result.fold(
      (e) => state = state.copyWith(
        status: ProfileStatus.failure,
        errorMessage: e.message.isNotEmpty ? e.message : 'Failed to load profile',
      ),
      (user) => state = state.copyWith(status: ProfileStatus.success, user: user),
    );
  }

  Future<void> updateProfile({String? name, String? phone}) async {
    state = state.copyWith(status: ProfileStatus.updating);
    final data = <String, dynamic>{};
    if (name != null && name.isNotEmpty) data['name'] = name;
    if (phone != null && phone.isNotEmpty) data['phone'] = phone;

    final result = await _repo.updateProfile(data);
    result.fold(
      (e) => state = state.copyWith(
        status: ProfileStatus.failure,
        errorMessage: e.message.isNotEmpty ? e.message : 'Failed to update profile',
      ),
      (user) => state = state.copyWith(status: ProfileStatus.success, user: user),
    );
  }
}
