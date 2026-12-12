import '../domain/character_model.dart';
import 'local_character_source.dart';

class FavoritesRepository {
  FavoritesRepository(this.local);
  final LocalCharacterSource local;
  Future<List<CharacterModel>> load() => local.readFavorites();
  Future<void> save(List<CharacterModel> items) => local.saveFavorites(items);
}
