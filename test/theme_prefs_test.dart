import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:style_ts/theme_prefs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('ThemePrefs loads default theme mode as dark', () async {
    final mode = await ThemePrefs.loadThemeMode();
    expect(mode, 'dark');
  });

  test('ThemePrefs saves and loads theme mode correctly', () async {
    await ThemePrefs.saveThemeMode(false); // light
    final mode = await ThemePrefs.loadThemeMode();
    expect(mode, 'light');

    await ThemePrefs.saveThemeMode(true); // dark
    final dark = await ThemePrefs.loadThemeMode();
    expect(dark, 'dark');
  });
}
