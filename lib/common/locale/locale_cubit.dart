import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../settings/settings_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(super.initialState, this._settings);
  final SettingsStorage? _settings;

  Future<void> toggle() async {
    final locale = Locale(state.languageCode == 'ru' ? 'en' : 'ru');
    emit(locale);
    await _settings?.saveLocale(locale);
  }
}
