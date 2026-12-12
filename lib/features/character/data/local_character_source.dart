import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/character_model.dart';
import '../domain/local_storage_failure.dart';
import 'mappers/stored_character_mapper.dart';
import 'stored_character_dto.dart';

abstract interface class ILocalCharacterSource {
  Future<List<CharacterModel>?> readPage(String query, int page);
  Future<void> savePage(String query, int page, List<CharacterModel> items);
  Future<CharacterModel?> readDetail(int id);
  Future<void> saveDetail(CharacterModel item);
  Future<List<CharacterModel>> readFavorites();
  Future<void> saveFavorites(List<CharacterModel> items);
}

class LocalCharacterSource implements ILocalCharacterSource {
  LocalCharacterSource(this._preferences);
  final SharedPreferencesAsync _preferences;

  static const _favorites = 'favorites';

  @override
  Future<List<CharacterModel>> readFavorites() async =>
      await _read(_favorites) ?? [];
  @override
  Future<void> saveFavorites(List<CharacterModel> items) =>
      _write(_favorites, items);

  String _pageKey(String query, int page) =>
      'page.$page.${query.trim().toLowerCase()}';
  String _detailKey(int id) => 'character.$id';

  @override
  Future<List<CharacterModel>?> readPage(String query, int page) =>
      _read(_pageKey(query, page));

  @override
  Future<void> savePage(String query, int page, List<CharacterModel> items) =>
      _write(_pageKey(query, page), items);

  @override
  Future<CharacterModel?> readDetail(int id) async {
    final items = await _read(_detailKey(id));
    return items?.where((item) => item.id == id).firstOrNull;
  }

  @override
  Future<void> saveDetail(CharacterModel item) =>
      _write(_detailKey(item.id), [item]);

  Future<List<CharacterModel>?> _read(String key) async {
    try {
      final raw = await _accessPreferences(() => _preferences.getString(key));
      if (raw == null) return null;
      final rows = jsonDecode(raw) as List;
      return rows
          .map(
            (row) =>
                StoredCharacterDto.fromJson(row as Map<String, dynamic>)
                    .toModel(),
          )
          .toList();
    } on FormatException {
      return null;
    } on CheckedFromJsonException {
      return null;
    } on TypeError {
      return null;
    }
  }

  Future<void> _write(String key, List<CharacterModel> items) {
    final value = jsonEncode(
      items.map((item) => item.toStored().toJson()).toList(),
    );
    return _accessPreferences(() => _preferences.setString(key, value));
  }

  Future<T> _accessPreferences<T>(Future<T> Function() access) async {
    try {
      return await access();
    } on Exception catch (cause) {
      throw LocalStorageFailure(cause);
    }
  }
}
