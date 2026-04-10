import 'package:dio/dio.dart';
import 'app_exception.dart';

/// Converts every [DioException] into a typed [AppException] and re-throws it
/// so callers never have to deal with raw Dio errors.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final appException = _map(err);
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: appException,
        type: err.type,
        response: err.response,
        message: appException.message,
      ),
    );
  }

  AppException _map(DioException err) {
    // ── connection-level errors ──────────────────────────────────────────────
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkException();
      default:
        break;
    }

    // ── HTTP status errors ───────────────────────────────────────────────────
    final status = err.response?.statusCode;
    if (status == null) return const UnknownException();

    switch (status) {
      case 400:
        final msg = _extractMessage(err.response) ?? 'Bad request.';
        return ValidationException(msg);
      case 401:
        return const UnauthorizedException();
      case 403:
        return const ForbiddenException();
      case 404:
        return const NotFoundException();
      case 500:
        return const ServerException();
      default:
        final msg = _extractMessage(err.response) ?? 'Unexpected error ($status).';
        return UnknownException(msg);
    }
  }

  /// Tries to pull `message` out of a JSON response body.
  String? _extractMessage(Response? response) {
    try {
      final data = response?.data;
      if (data is Map<String, dynamic>) {
        return data['message']?.toString();
      }
    } catch (_) {}
    return null;
  }
}
