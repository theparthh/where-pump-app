/// Base exception for all API errors.
sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// No internet / connection timed out.
final class NetworkException extends AppException {
  const NetworkException([String message = 'No internet connection or request timed out.'])
      : super(message);
}

/// HTTP 400 – server rejected the request (validation errors etc.).
final class ValidationException extends AppException {
  const ValidationException(String message) : super(message);
}

/// HTTP 401 – token missing or expired.
final class UnauthorizedException extends AppException {
  const UnauthorizedException([String message = 'Unauthorized. Please log in again.'])
      : super(message);
}

/// HTTP 403 – authenticated but not allowed.
final class ForbiddenException extends AppException {
  const ForbiddenException([String message = 'You do not have permission to perform this action.'])
      : super(message);
}

/// HTTP 404 – resource not found.
final class NotFoundException extends AppException {
  const NotFoundException([String message = 'The requested resource was not found.'])
      : super(message);
}

/// HTTP 500 – internal server error.
final class ServerException extends AppException {
  const ServerException([String message = 'An unexpected server error occurred.'])
      : super(message);
}

/// Any other unhandled error.
final class UnknownException extends AppException {
  const UnknownException([String message = 'An unknown error occurred.'])
      : super(message);
}
