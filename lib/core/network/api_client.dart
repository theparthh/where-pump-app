import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../constants/secure_storage_keys.dart';
import 'app_exception.dart';

/// Lightweight HTTP client used by the repository layer.
/// Token is read from [FlutterSecureStorage] so it stays in sync with
/// [AuthInterceptor] used by [DioClient].
class ApiClient {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static Future<Map<String, String>> _headers({bool auth = true}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (auth) {
      final token = await _storage.read(key: SecureStorageKeys.authToken);
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }

  static Uri _uri(String path, [Map<String, dynamic>? query]) {
    final base = Uri.parse(ApiConstants.baseUrl);
    final q = query?.map((k, v) => MapEntry(k, v.toString()));
    return Uri(
      scheme: base.scheme,
      host: base.host,
      port: base.port,
      path: '/${path.replaceAll(RegExp(r'^/'), '')}',
      queryParameters: (q?.isNotEmpty ?? false) ? q : null,
    );
  }

  static Either<AppException, Map<String, dynamic>> _parse(http.Response res) {
    try {
      print('📡 Response status: ${res.statusCode}');
      print('📡 Response body: ${res.body}');
      
      final body = jsonDecode(res.body);
      if (res.statusCode >= 200 && res.statusCode < 300) {
        return Right(body as Map<String, dynamic>);
      }
      final msg = body is Map
          ? (body['message']?.toString() ?? 'Request failed')
          : 'Request failed';
      print('❌ Error message from server: $msg');
      return Left(_statusToException(res.statusCode, msg));
    } catch (e) {
      print('❌ Parse error: $e');
      return Left(const UnknownException('Invalid response format'));
    }
  }

  static AppException _statusToException(int status, String msg) {
    switch (status) {
      case 400:
        return ValidationException(msg);
      case 401:
        return const UnauthorizedException();
      case 403:
        return const ForbiddenException();
      case 404:
        return NotFoundException(msg);
      case 500:
        return ServerException(msg);
      default:
        return UnknownException(msg);
    }
  }

  static Future<Either<AppException, Map<String, dynamic>>> get(
    String path, {
    Map<String, dynamic>? query,
  }) async {
    try {
      final res = await http.get(_uri(path, query), headers: await _headers());
      return _parse(res);
    } catch (e) {
      return Left(NetworkException('Network error: $e'));
    }
  }

  static Future<Either<AppException, Map<String, dynamic>>> post(
    String path,
    Map<String, dynamic> body, {
    bool auth = true,
  }) async {
    try {
      final res = await http.post(
        _uri(path),
        headers: await _headers(auth: auth),
        body: jsonEncode(body),
      );
      return _parse(res);
    } catch (e) {
      return Left(NetworkException('Network error: $e'));
    }
  }

  static Future<Either<AppException, Map<String, dynamic>>> put(
    String path,
    Map<String, dynamic> body,
  ) async {
    try {
      final res = await http.put(
        _uri(path),
        headers: await _headers(),
        body: jsonEncode(body),
      );
      return _parse(res);
    } catch (e) {
      return Left(NetworkException('Network error: $e'));
    }
  }

  static Future<Either<AppException, Map<String, dynamic>>> patch(
    String path,
  ) async {
    try {
      final res = await http.patch(_uri(path), headers: await _headers());
      return _parse(res);
    } catch (e) {
      return Left(NetworkException('Network error: $e'));
    }
  }
}
