import '../../../../../core/base/base_repository.dart';
import '../../domain/repositories/authentication_repository.dart';
import '../models/request/login_request.dart';
import '../models/response/user.dart';

class AuthenticationRepositoryImpl extends BaseRepository
    implements AuthenticationRepository {
  AuthenticationRepositoryImpl({super.apiClient});

  @override
  Future<User> loginWithCredentials({
    required LoginRequest loginRequest,
  }) {
    return safeApiCall(() => apiClient.login(loginRequest));
  }

  @override
  Future<User> userDetails({
    required String id,
  }) {
    return safeApiCall(() => apiClient.userDetails(id));
  }
}
