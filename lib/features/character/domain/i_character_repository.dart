import 'character_model.dart';

class CatalogData<T> {
  const CatalogData(this.value, {this.fromCache = false});
  final T value;
  final bool fromCache;
}

abstract interface class ICharacterRepository {
  Future<CatalogData<List<CharacterModel>>> getCharacters({
    String query = '',
    int page = 1,
  });
  Future<CatalogData<CharacterModel?>> getCharacterById(int id);
}
