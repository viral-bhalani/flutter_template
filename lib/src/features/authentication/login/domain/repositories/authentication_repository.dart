import '../../data/models/request/login_request.dart';
import '../../data/models/response/user.dart';

abstract class AuthenticationRepository {
  Future<User> loginWithCredentials({
    required LoginRequest loginRequest,
  });

  Future<User> userDetails({
    required String id,
  });
}
