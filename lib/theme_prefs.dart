import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Manages Light/Dark theme mode preference using Android Keystore
/// via FlutterSecureStorage.
class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _keyThemeMode = 'app_theme_mode';

  /// Loads the saved theme mode ('dark' or 'light'). Defaults to 'dark'.
  static Future<String> loadThemeMode() async {
    try {
      final value = await _storage.read(key: _keyThemeMode);
      return value ?? 'dark';
    } catch (_) {
      return 'dark';
    }
  }

  /// Saves the user's theme mode preference ('dark' or 'light').
  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(
        key: _keyThemeMode,
        value: isDarkMode ? 'dark' : 'light',
      );
    } catch (_) {}
  }
}
