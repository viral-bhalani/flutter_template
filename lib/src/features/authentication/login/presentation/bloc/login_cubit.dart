import 'package:bloc/bloc.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../core/services/api_error.dart';
import '../../../../../shared/repositories/user_repository.dart';
import '../../login.dart';

part 'login_state.dart';
part 'login_cubit.freezed.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required UserRepository userRepository,
    AuthenticationRepository? repository,
  })  : _userRepository = userRepository,
        _authenticationRepository = repository ?? AuthenticationRepositoryImpl(),
        super(const LoginState());

  final UserRepository _userRepository;

  final AuthenticationRepository _authenticationRepository;

  void emailChanged(String value) {
    final email = state.email.copy(value: value);
    emit(state.copyWith(
      email: email,
      validationStatus: _getValidationStatus(email: email),
    ));
  }

  void passwordChanged(String value) {
    final password = state.password.copy(value: value);
    emit(state.copyWith(
      password: password,
      validationStatus: _getValidationStatus(password: password),
    ));
  }

  void passwordVisibilityChanged(bool value) {
    emit(state.copyWith(passwordVisible: value));
  }

  Future<void> loginWithCredentials() async {
    emit(state.copyWith(status: FormzSubmissionStatus.initial));
    _validate();
    if (!state.validationStatus) return;
    String? token = "123"; //PushNotificationService().fcmToken;

    var loginRequest = LoginRequest(
        email: state.email.value,
        password: state.password.value,
        fcmToken: token);

    try {
      final user = await _authenticationRepository.loginWithCredentials(
        loginRequest: loginRequest,
      );

      _userRepository.login(user: user);
      emit(state.copyWith(
        status: FormzSubmissionStatus.success,
        errorMessage: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: FormzSubmissionStatus.failure,
        errorMessage: APIError.fromException(e).displayMessage,
      ));
    }
  }

  bool _getValidationStatus({
    RegexInput? email,
    NonEmptyInput? password,
  }) {
    final validationStatus = Formz.validate([
      email ?? state.email,
      password ?? state.password,
    ]);

    return validationStatus;
  }

  void _validate() {
    final email = state.email.copy(value: state.email.value);
    final password = state.password.copy(value: state.password.value);

    final validationStatus = Formz.validate([email, password]);

    emit(
      state.copyWith(
        email: email,
        password: password,
        validationStatus: validationStatus,
        status: validationStatus
            ? FormzSubmissionStatus.inProgress
            : FormzSubmissionStatus.failure,
      ),
    );
  }
}
