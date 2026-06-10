import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  Environment._();

  /// Loads the appropriate `.env` file based on build mode.
  /// Uses `.env.production` in release mode and `.env` in debug mode.
  static Future<void> initialize() async {
    final fileName = kReleaseMode ? '.env.production' : '.env';
    await dotenv.load(fileName: fileName);
  }

  static String get baseUrl => dotenv.env['BASE_URL'] ?? '';
}
