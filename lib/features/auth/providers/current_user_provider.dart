import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/usecases/get_current_user_usecase.dart';
import '../model/user_model.dart';

part 'current_user_provider.g.dart';

/// Provider that fetches and caches the current authenticated user
/// Auto-disposes when no longer needed
/// Cached until logout (when provider is invalidated)
@riverpod
class CurrentUser extends _$CurrentUser {
  @override
  Future<UserModel> build() async {
    // Fetch current user from API
    final useCase = ref.watch(getCurrentUserUseCaseProvider);
    final result = await useCase();

    return result.fold(
      (error) => throw error,
      (user) => user,
    );
  }

  /// Refresh the current user data
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final useCase = ref.read(getCurrentUserUseCaseProvider);
      final result = await useCase();
      return result.fold(
        (error) => throw error,
        (user) => user,
      );
    });
  }
}
