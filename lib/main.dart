import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../src/app/view/app.dart';
import 'package:get_it/get_it.dart';
import 'src/core/helper/bloc_observer.dart';
import 'src/core/helper/localization_helper.dart';
import 'src/core/utils/environment.dart';

GetIt getIt = GetIt.instance;
Future<void> main() async {
  // Widget binding
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables from .env file
  await Environment.initialize();

  // Localization sdk setup
  await EasyLocalization.ensureInitialized();

  // Bloc setup
  Bloc.observer = const AppBlocObserver();
  runApp(const App());
}
