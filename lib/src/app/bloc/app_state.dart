part of 'app_bloc.dart';

@freezed
abstract class AppState with _$AppState {
  const factory AppState({
    @Default(AuthenticationStatus.unknown) AuthenticationStatus status,
    User? user,
  }) = _AppState;
}
