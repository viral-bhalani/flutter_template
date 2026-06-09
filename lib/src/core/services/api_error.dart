import 'package:dio/dio.dart';
import '../../../src/core/helper/localization_helper.dart';

enum APIErrorType {
  unknown,
  connectionError,
  cancel,
  dataNotAvailable,
  badRequest, // HTTP 400 error
  resourceNotFound, // HTTP 404 error
  unauthorized, // HTTP 401 error
}

extension APIErrorTypeX on APIErrorType {
  bool get isUnauthorized => this == APIErrorType.unauthorized;
  bool get isResourceNotFound => this == APIErrorType.resourceNotFound;
  bool get isCancel => this == APIErrorType.cancel;
}

class APIError {
  final APIErrorType type;

  final String? message;

  String? get displayMessage => message ?? type.getErrorMessage();

  APIError.fromType(this.type, {this.message});

  APIError.unknown() : this.fromType(APIErrorType.unknown);

  static APIError fromException(Object exception, {String? message}) {
    if (exception is APIError) {
      return exception;
    } else if (exception is DioException) {
      return APIError.fromType(exception.type.toAPIErrorType);
    } else {
      return APIError.fromType(APIErrorType.unknown);
    }
  }

  @override
  String toString() => "type: $type --> $message";
}

extension on DioExceptionType {
  APIErrorType get toAPIErrorType {
    switch (this) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.badCertificate:
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        return APIErrorType.unknown;
      case DioExceptionType.cancel:
        return APIErrorType.cancel;
      case DioExceptionType.connectionError:
        return APIErrorType.connectionError;
    }
  }
}
