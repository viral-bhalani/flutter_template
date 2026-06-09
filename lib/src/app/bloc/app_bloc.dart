import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../features/authentication/login/data/models/response/user.dart';
import '../../shared/repositories/user_repository.dart';

part 'app_bloc.freezed.dart';
part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc({
    required UserRepository userRepository,
  })  : _userRepository = userRepository,
        super(const AppState()) {
    on<_AuthenticationStatusChanged>(_onAuthenticationStatusChanged);
    on<AuthenticationLogoutRequested>(_onAuthenticationLogoutRequested);
    _authenticationStatusSubscription = _userRepository.status.listen(
      (status) => add(_AuthenticationStatusChanged(status)),
    );
  }

  final UserRepository _userRepository;

  late StreamSubscription<AuthenticationStatus>
      _authenticationStatusSubscription;

  @override
  Future<void> close() {
    _authenticationStatusSubscription.cancel();
    return super.close();
  }

  Future<void> _onAuthenticationStatusChanged(
    _AuthenticationStatusChanged event,
    Emitter<AppState> emit,
  ) async {
    if (event.status.isAuthenticated) {
      final user = _userRepository.currentUser;
      return emit(state.copyWith(status: event.status, user: user));
    } else {
      return emit(state.copyWith(status: event.status, user: null));
    }
  }

  void _onAuthenticationLogoutRequested(
    AuthenticationLogoutRequested event,
    Emitter<AppState> emit,
  ) {
    _userRepository.logOut();
  }
}
