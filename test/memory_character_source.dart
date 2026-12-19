import 'package:game_of_thrones_catalog/features/character/data/local_character_source.dart';
import 'package:game_of_thrones_catalog/features/character/domain/character_model.dart';

class MemoryCharacterSource implements ILocalCharacterSource {
  final pages = <int, List<CharacterModel>>{};
  final details = <int, CharacterModel>{};
  List<CharacterModel> favorites = [];

  @override
  Future<List<CharacterModel>> readFavorites() async => favorites;

  @override
  Future<void> saveFavorites(List<CharacterModel> items) async {
    favorites = List.of(items);
  }

  @override
  Future<List<CharacterModel>?> readPage(int page) async => pages[page];

  @override
  Future<void> savePage(int page, List<CharacterModel> items) async {
    pages[page] = items;
  }

  @override
  Future<CharacterModel?> readDetail(int id) async => details[id];
  @override
  Future<void> saveDetail(CharacterModel item) async {
    details[item.id] = item;
  }
}
