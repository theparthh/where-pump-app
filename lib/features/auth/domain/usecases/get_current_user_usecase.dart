import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/app_exception.dart';
import '../../controller/auth_controller.dart';
import '../../model/user_model.dart';
import '../../repository/auth_repository.dart';

/// Use case for fetching the current authenticated user
/// Calls GET /api/auth/me with Bearer token
class GetCurrentUserUseCase {
  GetCurrentUserUseCase(this._repository);

  final IAuthAPIRepo _repository;

  /// Fetches the current user from the API
  /// Returns Either AppException, UserModel
  Future<Either<AppException, UserModel>> call() async {
    return _repository.getMe();
  }
}

/// Provider for GetCurrentUserUseCase
final getCurrentUserUseCaseProvider = Provider<GetCurrentUserUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return GetCurrentUserUseCase(repository);
});
