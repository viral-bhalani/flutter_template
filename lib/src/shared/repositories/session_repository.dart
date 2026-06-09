import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SessionRepository {
  static final SessionRepository _singleton = SessionRepository._internal();
  factory SessionRepository() => _singleton;
  SessionRepository._internal();

  AndroidOptions _getAndroidOptions() => AndroidOptions(
        encryptedSharedPreferences: true,
      );

  Future<String?> getUserId() async {
    return FlutterSecureStorage(aOptions: _getAndroidOptions())
        .read(key: SessionKeys.currentUserId);
  }

  Future<void> setUserId(String userId) async {
    await FlutterSecureStorage(aOptions: _getAndroidOptions())
        .write(key: SessionKeys.currentUserId, value: userId);
  }

  Future<String?> getAuthToken() async {
    return FlutterSecureStorage(aOptions: _getAndroidOptions())
        .read(key: SessionKeys.currentUserToken);
  }

  Future<void> setAuthToken(String token) async {
    await FlutterSecureStorage(aOptions: _getAndroidOptions())
        .write(key: SessionKeys.currentUserToken, value: token);
  }

  Future<void> clear() async {
    await FlutterSecureStorage(aOptions: _getAndroidOptions())
        .delete(key: SessionKeys.currentUserId);
    await FlutterSecureStorage(aOptions: _getAndroidOptions())
        .delete(key: SessionKeys.currentUserToken);
  }
}

class SessionKeys {
  static const String currentUserId = "current_user_id";
  static const String currentUserToken = "current_user_token";
}

extension SharedPreferencesManager on FlutterSecureStorage {
  static AndroidOptions _getAndroidOptions() => AndroidOptions(
        encryptedSharedPreferences: true,
      );
  static Future<void> remove(String key) async {
    final prefs = FlutterSecureStorage(aOptions: _getAndroidOptions());
    return prefs.delete(key: key);
  }

  static Future<void> setPreference(String key, String value) async {
    final prefs = FlutterSecureStorage(aOptions: _getAndroidOptions());
    return prefs.write(key: key, value: value);
  }

  static Future<String?> getPreference(String key) async {
    final prefs = FlutterSecureStorage(aOptions: _getAndroidOptions());
    return prefs.read(key: key);
  }
}
