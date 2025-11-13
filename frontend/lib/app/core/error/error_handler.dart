import 'package:dio/dio.dart';
import 'app_exceptions.dart';

class ErrorHandler {
  static AppException handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException('Connection timeout. Please check your internet.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = error.response?.data['error'] ?? 'An error occurred';
        if (statusCode == 401) {
          return AuthException(message);
        } else if (statusCode == 404) {
          return NotFoundException(message);
        } else if (statusCode == 400) {
          return ValidationException(message);
        } else if (statusCode != null && statusCode >= 500) {
          return ServerException(message);
        }
        return AppException(message, statusCode);
      case DioExceptionType.cancel:
        return NetworkException('Request cancelled');
      default:
        return NetworkException('Network error. Please try again.');
    }
  }
}

