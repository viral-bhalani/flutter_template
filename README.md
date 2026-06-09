# flutter_template

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

```shell
    chmod +x scripts/generateLocalization.sh 
    chmod +x scripts/buildRunnerWatch.sh
```

## Easy Localization command

```shell
    ./scripts/generateLocalization.sh
```

Or

```shell
  dart run easy_localization:generate -f keys -o locale_keys.g.dart --source-dir assets/translations
  dart run easy_localization:generate --source-dir assets/translations/
```

## Build Runner command

```shell
  ./scripts/buildRunnerWatch.sh
```
``
```shell
  dart run build_runner build --delete-conflicting-outputs
  dart run build_runner watch
```

## Build Release APK
flutter build apk --release --dart-define-from-file=.env/dev.json