import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

import '../api_error.dart';

part 'server_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ServerResponse<T> {
  const ServerResponse({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
    required this.totalResults,
    required this.currentResults,
    required this.totalPages,
    required this.currentPage,
  });

  factory ServerResponse.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$ServerResponseFromJson(json, fromJsonT);

  @JsonKey(name: "statusCode")
  final int status;

  @JsonKey(name: "success")
  final bool success;

  @JsonKey(name: "message")
  final String message;

  @JsonKey(name: "data")
  final T? data;

  @JsonKey(name: "totalResults")
  final int? totalResults;

  @JsonKey(name: "currentResults")
  final int? currentResults;

  @JsonKey(name: "totalPages")
  final int? totalPages;

  @JsonKey(name: "currentPage")
  final int? currentPage;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      _$ServerResponseToJson(this, toJsonT);

  @override
  String toString() =>
      'Server Response { status: $status message: $message data: $data}';
}

extension ServerResponseError<T> on ServerResponse<T> {
  (T?, APIError?) getResult() {
    APIErrorType? errorType;

    switch (status) {
      case >= 200 && < 300:
        errorType = null;
      case 400:
        errorType = APIErrorType.badRequest;
      case 401:
        errorType = APIErrorType.unauthorized;
      case 404:
        errorType = APIErrorType.resourceNotFound;
      default:
        errorType = APIErrorType.unknown;
    }

    final error = errorType != null
        ? APIError.fromType(errorType, message: message)
        : null;

    return (data, error);
  }
}

@JsonSerializable()
class ServerResponseEmpty {
  factory ServerResponseEmpty.fromJson(Map<String, dynamic> json) =>
      _$ServerResponseEmptyFromJson(json);

  Map<String, dynamic> toJson(Object? Function() toJsonT) =>
      _$ServerResponseEmptyToJson(this);

  ServerResponseEmpty();
}
