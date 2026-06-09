part of 'app_bloc.dart';

sealed class AppEvent {
  const AppEvent();
}

final class _AuthenticationStatusChanged extends AppEvent {
  const _AuthenticationStatusChanged(this.status);

  final AuthenticationStatus status;
}

final class AuthenticationLogoutRequested extends AppEvent {}
