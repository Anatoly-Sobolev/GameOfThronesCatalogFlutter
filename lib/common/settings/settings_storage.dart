import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  SettingsStorage._(this._preferences);
  final SharedPreferencesWithCache _preferences;
  static const _language = 'language';
  static const _theme = 'theme';

  static Future<SettingsStorage> open() async => SettingsStorage._(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_language, _theme},
      ),
    ),
  );

  Locale get locale {
    const initial = String.fromEnvironment('LOCALE', defaultValue: 'ru');
    final saved = _preferences.get(_language);
    return Locale(switch (saved) {
      'ru' => 'ru',
      'en' => 'en',
      _ => initial == 'en' ? 'en' : 'ru',
    });
  }

  ThemeMode get theme =>
      _preferences.get(_theme) == 'dark' ? ThemeMode.dark : ThemeMode.light;
  Future<void> saveLocale(Locale locale) =>
      _preferences.setString(_language, locale.languageCode);
  Future<void> saveTheme(ThemeMode mode) =>
      _preferences.setString(_theme, mode.name);
}
