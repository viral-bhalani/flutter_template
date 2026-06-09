part of 'theme_manager.dart';

/// Simple Flutter app theme with `ChangeNotifier` and `ThemeExtension`.
/// With support for changing between light/dark mode.
///
/// You can also register it in `get_it` or any other package you use.
class AppTheme with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  static var _appColors = AppColorsExtension(
    //Light Theme Colors
    primary: ColorManager.primaryLight,
    onPrimary: ColorManager.onPrimaryLight,
    secondary: ColorManager.secondaryLight,
    onSecondary: ColorManager.onSecondaryLight,
    error: ColorManager.errorLight,
    onError: ColorManager.onErrorLight,
    surface: ColorManager.surfaceLight,
    onSurface: ColorManager.onSurfaceLight,
  );

  set themeMode(ThemeMode themeMode) {
    _themeMode = themeMode;
    _appColors =
        (_themeMode == ThemeMode.light
            ? AppColorsExtension(
              //Light Theme Colors
              primary: ColorManager.primaryLight,
              onPrimary: ColorManager.onPrimaryLight,
              secondary: ColorManager.secondaryLight,
              onSecondary: ColorManager.onSecondaryLight,
              error: ColorManager.errorLight,
              onError: ColorManager.onErrorLight,
              surface: ColorManager.surfaceLight,
              onSurface: ColorManager.onSurfaceLight,
            )
            : AppColorsExtension(
              //Dark Theme Colors
              primary: ColorManager.primaryDark,
              onPrimary: ColorManager.onPrimaryDark,
              secondary: ColorManager.secondaryDark,
              onSecondary: ColorManager.onSecondaryDark,
              error: ColorManager.errorDark,
              onError: ColorManager.onErrorDark,
              surface: ColorManager.surfaceDark,
              onSurface: ColorManager.onSurfaceDark,
            ));
    notifyListeners();
  }

  ThemeData get currentTheme =>
      _themeMode == ThemeMode.dark ? AppTheme.dark : AppTheme.light;

  // Light theme
  static final light = () {
    final defaultTheme = ThemeData.light(useMaterial3: true);

    return defaultTheme.copyWith(
      colorScheme: defaultTheme.colorScheme.copyWith(
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: defaultTheme.colorScheme.surface,
      canvasColor: defaultTheme.colorScheme.surface,
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: defaultTheme.colorScheme.primary,
      ),
    );
  }();

  // Dark theme
  static final dark = () {
    final defaultTheme = ThemeData.dark(useMaterial3: true);

    return defaultTheme.copyWith(
      colorScheme: defaultTheme.colorScheme.copyWith(
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: defaultTheme.colorScheme.surface,
      canvasColor: defaultTheme.colorScheme.surface,
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: defaultTheme.colorScheme.primary,
      ),
    );
  }();
}

/// Here you should define getters for your `ThemeExtension`s.
///
/// Never use `Theme.of(context).extension<MyColors>()!`
/// how they do it in the [official documentation](https://api.flutter.dev/flutter/material/ThemeExtension-class.html),
/// because it's not safe. Always create a getter for your `ThemeExtension` and use it instead.
///
/// Usage example: `Theme.of(context).appColors`.
extension AppThemeExtension on ThemeData {
  AppColorsExtension get appColors =>
      extension<AppColorsExtension>() ?? AppTheme._appColors;
}

/// A more convenient way to get `ThemeData` from the `BuildContext`.
///
/// Usage example: `context.theme`.
extension ThemeGetter on BuildContext {
  ThemeData get theme => Theme.of(this);
}
