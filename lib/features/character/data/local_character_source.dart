import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/character_model.dart';
import 'mappers/stored_character_mapper.dart';
import 'stored_character_dto.dart';

abstract interface class ILocalCharacterSource {
  Future<List<CharacterModel>?> readPage(String query, int page);
  Future<void> savePage(String query, int page, List<CharacterModel> items);
  Future<CharacterModel?> readDetail(int id);
  Future<void> saveDetail(CharacterModel item);
}

class LocalCharacterSource implements ILocalCharacterSource {
  LocalCharacterSource(this._preferences);
  final SharedPreferencesAsync _preferences;

  static const _favorites = 'favorites';

  Future<List<CharacterModel>> readFavorites() async =>
      await _read(_favorites) ?? [];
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
      final raw = await _preferences.getString(key);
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
    } on PlatformException {
      return null;
    }
  }

  Future<void> _write(String key, List<CharacterModel> items) =>
      _preferences.setString(
        key,
        jsonEncode(items.map((item) => item.toStored().toJson()).toList()),
      );
}
