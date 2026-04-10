import '../network/app_exception.dart';

/// Domain-layer failure — decouples use-cases from Dio/HTTP details.
sealed class Failure {
  const Failure(this.message);
  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'No internet connection.']) : super(message);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message);
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([String message = 'Unauthorized.']) : super(message);
}

final class ServerFailure extends Failure {
  const ServerFailure([String message = 'Server error.']) : super(message);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([String message = 'Unknown error.']) : super(message);
}

/// Converts an [AppException] (data layer) into a [Failure] (domain layer).
Failure failureFromException(AppException e) => switch (e) {
      NetworkException() => NetworkFailure(e.message),
      ValidationException() => ValidationFailure(e.message),
      UnauthorizedException() => UnauthorizedFailure(e.message),
      ForbiddenException() => UnauthorizedFailure(e.message),
      NotFoundException() => UnknownFailure(e.message),
      ServerException() => ServerFailure(e.message),
      UnknownException() => UnknownFailure(e.message),
    };
