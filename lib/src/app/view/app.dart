import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../main.dart';
import '../../shared/repositories/session_repository.dart';
import '../../shared/repositories/user_repository.dart';
import '../../core/services/api_client.dart';
import '../app.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final UserRepository _userRepository;
  late final SessionRepository _sessionRepository;

  @override
  void initState() {
    super.initState();
    _sessionRepository = SessionRepository();
    _userRepository = UserRepository(sessionRepository: _sessionRepository);
    _userRepository.userUpdate.listen((event) {
      if (_userRepository.currentUser != null) {}
    });
    // Set api token expiration handler
    APIClientX.tokenExpiredHandler = () {
      _userRepository.logOut();
    };

    //Register Singleton classes
    _setupDependencyInjection();
  }

  @override
  void dispose() {
    _userRepository.dispose();
    super.dispose();
  }

  void _setupDependencyInjection() {
    getIt.registerSingleton<APIClient>(APIClientX.instance());
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: _sessionRepository),
        RepositoryProvider.value(value: _userRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AppBloc>(
            create: (_) => AppBloc(userRepository: _userRepository),
          ),
        ],
        child: const AppView(),
      ),
    );
  }
}
