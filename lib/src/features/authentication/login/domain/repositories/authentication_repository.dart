import '../../../../../../main.dart';
import '../../../../../../src/core/services/response/server_response.dart';
import '../../../../../core/services/api_error.dart';
import '../../../../../core/services/api_client.dart';
import '../../login.dart';

class AuthenticationRepository {
  Future<User> loginWithCredentials({
    required LoginRequest loginRequest,
  }) async {
    try {
      final response = await getIt<APIClient>().login(loginRequest);
      final (user, error) = response.getResult();
      if (user != null) {
        return user;
      } else {
        throw error ?? APIError.unknown();
      }
    } catch (e) {
      throw APIError.fromException(e);
    }
  }

  Future<User> userDetails({
    required String id,
  }) async {
    try {
      final response = await getIt<APIClient>().userDetails(id);
      final (user, error) = response.getResult();
      if (user != null) {
        return user;
      } else {
        throw error ?? APIError.unknown();
      }
    } catch (e) {
      throw APIError.fromException(e);
    }
  }
}
