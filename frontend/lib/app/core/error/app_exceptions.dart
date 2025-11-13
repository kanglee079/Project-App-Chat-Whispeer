class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException(String message) : super(message);
}

class AuthException extends AppException {
  AuthException(String message) : super(message, 401);
}

class ValidationException extends AppException {
  ValidationException(String message) : super(message, 400);
}

class NotFoundException extends AppException {
  NotFoundException(String message) : super(message, 404);
}

class ServerException extends AppException {
  ServerException(String message) : super(message, 500);
}

