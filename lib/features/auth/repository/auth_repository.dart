import 'package:dartz/dartz.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/constants/api_constants.dart';
import '../model/login_request_model.dart';
import '../model/register_request_model.dart';
import '../model/user_model.dart';

abstract class IAuthAPIRepo {
  Future<Either<AppException, Map<String, dynamic>>> register(RegisterRequestModel requestModel);
  Future<Either<AppException, Map<String, dynamic>>> login(LoginRequestModel requestModel);
  Future<Either<AppException, UserModel>> getMe();
  Future<Either<AppException, UserModel>> getProfile();
  Future<Either<AppException, UserModel>> updateProfile(Map<String, dynamic> data);
}

class AuthRepository implements IAuthAPIRepo {
  @override
  Future<Either<AppException, Map<String, dynamic>>> register(RegisterRequestModel requestModel) async {
    final result = await ApiClient.post(ApiConstants.register, requestModel.toJson(), auth: false);
    return result.fold(
      Left.new,
      (body) {
        final data = body['data'] as Map<String, dynamic>? ?? {};
        return Right(data);
      },
    );
  }

  @override
  Future<Either<AppException, Map<String, dynamic>>> login(LoginRequestModel requestModel) async {
    final result = await ApiClient.post(ApiConstants.login, requestModel.toJson(), auth: false);
    return result.fold(
      Left.new,
      (body) {
        final data = body['data'] as Map<String, dynamic>? ?? {};
        return Right(data);
      },
    );
  }

  @override
  Future<Either<AppException, UserModel>> getMe() async {
    final result = await ApiClient.get(ApiConstants.me);
    return result.fold(
      Left.new,
      (body) => Right(UserModel.fromJson(body['data'] as Map<String, dynamic>? ?? {})),
    );
  }

  @override
  Future<Either<AppException, UserModel>> getProfile() async {
    final result = await ApiClient.get(ApiConstants.profile);
    return result.fold(
      Left.new,
      (body) => Right(UserModel.fromJson(body['data'] as Map<String, dynamic>? ?? {})),
    );
  }

  @override
  Future<Either<AppException, UserModel>> updateProfile(Map<String, dynamic> data) async {
    final result = await ApiClient.put(ApiConstants.profile, data);
    return result.fold(
      Left.new,
      (body) => Right(UserModel.fromJson(body['data'] as Map<String, dynamic>? ?? {})),
    );
  }
}
