import 'dart:convert';

import '../../../common/platform/file_export.dart';
import 'mappers/stored_character_mapper.dart';
import '../domain/character_model.dart';
import '../domain/i_favorites_repository.dart';
import 'local_character_source.dart';

class FavoritesRepository implements IFavoritesRepository {
  FavoritesRepository(this.local);
  final ILocalCharacterSource local;
  @override
  Future<List<CharacterModel>> load() => local.readFavorites();
  @override
  Future<ExportResult> export(List<CharacterModel> items) {
    final contents = const JsonEncoder.withIndent('  ')
        .convert(items.map((item) => item.toStored().toJson()).toList());
    return exportJson(
      'got-favorites-${DateTime.now().millisecondsSinceEpoch}.json',
      contents,
    );
  }

  @override
  Future<void> save(List<CharacterModel> items) => local.saveFavorites(items);
}
