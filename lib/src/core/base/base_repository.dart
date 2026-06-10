import '../services/api_client.dart';
import '../services/api_error.dart';
import '../services/response/server_response.dart';

import '../../../main.dart';

/// Base repository that provides common API call handling.
///
/// Extend this in all feature repository implementations to get
/// access to [apiClient] and [safeApiCall] which eliminates
/// repetitive try-catch and response-parsing boilerplate.
abstract class BaseRepository {
  final APIClient apiClient;

  BaseRepository({APIClient? apiClient})
      : apiClient = apiClient ?? getIt<APIClient>();

  /// Wraps an API call with automatic response parsing and error handling.
  ///
  /// Usage:
  /// ```dart
  /// Future<User> login(LoginRequest req) {
  ///   return safeApiCall(() => apiClient.login(req));
  /// }
  /// ```
  Future<T> safeApiCall<T>(
    Future<ServerResponse<T>> Function() apiCall,
  ) async {
    try {
      final response = await apiCall();
      final (data, error) = response.getResult();
      if (data != null) {
        return data;
      } else {
        throw error ?? APIError.unknown();
      }
    } catch (e) {
      throw APIError.fromException(e);
    }
  }
}

