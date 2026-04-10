import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../constants/api_constants.dart';
import '../providers/token_provider.dart';
import 'auth_interceptor.dart';
import 'error_interceptor.dart';

part 'dio_client.g.dart';

// ─── FlutterSecureStorage provider ───────────────────────────────────────────

@Riverpod(keepAlive: true)
FlutterSecureStorage flutterSecureStorage(Ref ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
}

// ─── AuthInterceptor provider ─────────────────────────────────────────────────

@Riverpod(keepAlive: true)
AuthInterceptor authInterceptor(Ref ref) {
  final storage = ref.watch(flutterSecureStorageProvider);
  return AuthInterceptor(
    storage,
    onUnauthorized: () {
      // Invalidate token providers on 401 to trigger re-authentication
      ref.invalidate(tokenProvider);
      ref.invalidate(isLoggedInProvider);
    },
  );
}

// ─── ErrorInterceptor provider ────────────────────────────────────────────────

@Riverpod(keepAlive: true)
ErrorInterceptor errorInterceptor(Ref ref) => ErrorInterceptor();

// ─── Dio provider ─────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final auth = ref.watch(authInterceptorProvider);
  final error = ref.watch(errorInterceptorProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      responseType: ResponseType.json,
    ),
  );

  // Order matters: auth first (attaches token), then error (maps exceptions).
  dio.interceptors.addAll([
    auth,
    error,
    if (kDebugMode) _buildLogInterceptor(),
  ]);

  return dio;
}

// ─── DioClient provider ───────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
DioClient dioClient(Ref ref) {
  final dio = ref.watch(dioProvider);
  return DioClient(dio);
}

// ─── DioClient class ──────────────────────────────────────────────────────────

/// Thin wrapper around [Dio] that exposes typed HTTP methods.
/// All errors are already converted to [AppException] subtypes by
/// [ErrorInterceptor] before they reach the caller.
class DioClient {
  const DioClient(this._dio);

  final Dio _dio;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) =>
      _dio.get<T>(path, queryParameters: queryParameters, options: options);

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) =>
      _dio.post<T>(path, data: data, queryParameters: queryParameters, options: options);

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Options? options,
  }) =>
      _dio.put<T>(path, data: data, options: options);

  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Options? options,
  }) =>
      _dio.patch<T>(path, data: data, options: options);

  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Options? options,
  }) =>
      _dio.delete<T>(path, data: data, options: options);
}

// ─── helpers ──────────────────────────────────────────────────────────────────

LogInterceptor _buildLogInterceptor() => LogInterceptor(
      requestBody: true,
      responseBody: true,
      requestHeader: true,
      responseHeader: false,
      error: true,
      logPrint: (o) => debugPrint('[DIO] $o'),
    );
