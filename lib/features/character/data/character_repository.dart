import '../domain/character_model.dart';
import '../domain/i_character_repository.dart';
import '../domain/load_failure.dart';
import 'network_character_source.dart';
import 'mappers/character_mapper.dart';

class CharacterRepository implements ICharacterRepository {
  CharacterRepository(this.source);
  final NetworkCharacterSource source;

  @override
  Future<List<CharacterModel>> getCharacters({
    String query = '',
    int page = 1,
  }) async {
    final records = await source.page(query, page);
    return records.map((dto) => dto.toModel()).toList();
  }

  @override
  Future<CharacterModel?> getCharacterById(int id) async {
    try {
      return (await source.detail(id)).toModel();
    } on LoadFailure catch (e) {
      if (e == LoadFailure.missing) return null;
      rethrow;
    }
  }
}
