import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../core/services/api_error.dart';
import '../../../login/domain/repositories/authentication_repository.dart';
import '../../../login/data/repositories/authentication_repository_impl.dart';
import '../../../../../shared/repositories/session_repository.dart';
import '../../../../../shared/repositories/user_repository.dart';
import 'package:formz/formz.dart';

part 'splash_state.dart';
part 'splash_cubit.freezed.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit({
    required UserRepository userRepository,
    required SessionRepository sessionRepository,
    AuthenticationRepository? authenticationRepository,
  })  : _userRepository = userRepository,
        _sessionRepository = sessionRepository,
        _authenticationRepository =
            authenticationRepository ?? AuthenticationRepositoryImpl(),
        super(const SplashState()) {
    loadData();
  }

  final SessionRepository _sessionRepository;
  final UserRepository _userRepository;
  final AuthenticationRepository _authenticationRepository;

  Future<void> loadData() async {
    final userId = await _sessionRepository.getUserId();
    if (userId == null) return;
    emit(state.copyWith(status: FormzSubmissionStatus.inProgress));
    try {
      final user = await _authenticationRepository.userDetails(id: userId);

      _userRepository.login(user: user);
      emit(state.copyWith(
        status: FormzSubmissionStatus.success,
        errorMessage: null,
      ));
    } catch (e) {
      final error = APIError.fromException(e);
      if (error.type.isUnauthorized || error.type.isResourceNotFound) {
        _userRepository.logOut();
      }
      emit(state.copyWith(
        status: FormzSubmissionStatus.failure,
        errorMessage: error.displayMessage,
      ));
    }
  }
}
