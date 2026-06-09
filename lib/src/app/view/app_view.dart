import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/generated/locale_keys.g.dart';
import 'package:provider/provider.dart';
import '../../../generated/codegen_loader.g.dart';
import '../../features/authentication/login/login.dart';
import '../../features/authentication/splash/splash.dart';
import '../../features/home/home.dart';
import '../../shared/repositories/user_repository.dart';
import '../../core/theme_manager/theme_manager.dart';
import '../bloc/app_bloc.dart';

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  NavigatorState get _navigator => _navigatorKey.currentState!;

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      supportedLocales: const [Locale('en', 'US')],
      path: 'assets/translations',
      assetLoader: const CodegenLoader(),
      fallbackLocale: const Locale('en', 'US'),
      child: ChangeNotifierProvider(
        create: (_) => AppTheme(),
        builder: (context, _) => AnnotatedRegion(
          value: SystemUiOverlayStyle(
            systemNavigationBarColor:
                context.watch<AppTheme>().currentTheme.scaffoldBackgroundColor,
          ),
          child: MaterialApp(
            title: LocaleKeys.appName.tr(),
            debugShowCheckedModeBanner: false,
            localizationsDelegates: [
              ...context.localizationDelegates,
            ],
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            navigatorKey: _navigatorKey,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: context.watch<AppTheme>().themeMode,
            builder: _getBuilder,
            onGenerateRoute: (_) => SplashPage.route(),
          ),
        ),
      ),
    );
  }

  Widget _getBuilder(BuildContext context, Widget? child) {
    return BlocListener<AppBloc, AppState>(
        listener: (context, state) {
          switch (state.status) {
            case AuthenticationStatus.authenticated:
              final user = state.user;
              if (user != null) {
                _openRoot(user: user);
              }
            case AuthenticationStatus.unauthenticated:
              _navigator.pushAndRemoveUntil<void>(
                  LoginPage.route(), (route) => false);
            case AuthenticationStatus.unknown:
              break;
          }
        },
        child: child);
  }

  Future<void> _openRoot({required User? user}) async {
    _navigator.pushAndRemoveUntil<void>(
      HomePage.route(),
      (route) => false,
    );
  }
}
