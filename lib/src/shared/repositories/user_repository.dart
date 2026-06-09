import 'dart:async';

import '../../../src/shared/repositories/session_repository.dart';
import '../../features/authentication/login/data/models/response/user.dart';

enum AuthenticationStatus {
  unknown,
  authenticated,
  unauthenticated,
}

extension AuthenticationStatusX on AuthenticationStatus {
  bool get isAuthenticated => this == AuthenticationStatus.authenticated;
}

class UserRepository {
  late SessionRepository _sessionRepository;

  UserRepository({
    required SessionRepository sessionRepository,
  }) {
    _sessionRepository = sessionRepository;
  }

  final _controller = StreamController<AuthenticationStatus>.broadcast();
  final _userUpdateController = StreamController<User>.broadcast();

  User? _user;

  User? get currentUser => _user;

  Stream<User> get userUpdate => _userUpdateController.stream;

  Stream<AuthenticationStatus> get status async* {
    final currentUserID = await _sessionRepository.getUserId();
    yield currentUserID != null
        ? AuthenticationStatus.authenticated
        : AuthenticationStatus.unauthenticated;
    yield* _controller.stream;
  }

  void dispose() {
    _controller.close();
  }

  void login({required User user, bool isSaveUser = true}) {
    _sessionRepository.setUserId(user.id);
    if (user.token != null) _sessionRepository.setAuthToken(user.token!);
    if (isSaveUser) {
      updateUser(user);
    }
    _controller.add(AuthenticationStatus.authenticated);
  }

  void logOut() {
    _user = null;
    _sessionRepository.clear();
    _controller.add(AuthenticationStatus.unauthenticated);
  }

  void updateUser(User user) {
    _user = user;
    _userUpdateController.add(user);
  }
}
