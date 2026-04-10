import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/app_exception.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';
import '../models/register_request_model.dart';

part 'auth_remote_datasource.g.dart';

@riverpod
AuthRemoteDataSource authRemoteDataSource(AuthRemoteDataSourceRef ref) {
  return AuthRemoteDataSource(ref.watch(dioClientProvider));
}

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._client);

  final DioClient _client;

  /// POST /api/auth/register
  /// Returns [AuthResponseModel] on 201, throws [AppException] on error.
  Future<AuthResponseModel> register(RegisterRequestModel request) async {
    try {
      final response = await _client.post<Map<String, dynamic>>(
        ApiConstants.register,
        data: request.toJson(),
        // No auth header needed for registration.
        options: Options(headers: {'Authorization': null}),
      );
      final data = (response.data?['data'] as Map<String, dynamic>?) ?? {};
      return AuthResponseModel.fromJson(data);
    } on DioException catch (e) {
      // ErrorInterceptor already converted this; unwrap the AppException.
      throw (e.error is AppException)
          ? e.error as AppException
          : UnknownException(e.message ?? 'Unknown error');
    }
  }
}
