part of 'login_cubit.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default(false) bool validationStatus,
    @Default(FormzSubmissionStatus.initial) FormzSubmissionStatus status,
    @Default(RegexInput.pure(regex: RegularExpressions.email)) RegexInput email,
    @Default(NonEmptyInput.pure()) NonEmptyInput password,
    @Default(false) bool passwordVisible,
    @Default(null) String? errorMessage,
  }) = _LoginState;
}
