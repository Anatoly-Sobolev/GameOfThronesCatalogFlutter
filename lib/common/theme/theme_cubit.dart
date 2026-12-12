import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../settings/settings_storage.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._settings) : super(_settings?.theme ?? ThemeMode.light);
  final SettingsStorage? _settings;

  Future<void> toggle() async {
    final mode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    emit(mode);
    await _settings?.saveTheme(mode);
  }
}
