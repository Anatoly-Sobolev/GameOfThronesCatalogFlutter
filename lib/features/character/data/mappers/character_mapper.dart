import '../../domain/character_model.dart';
import '../../domain/load_failure.dart';
import '../character_dto.dart';

extension CharacterDtoMapper on CharacterDto {
  CharacterModel toModel() {
    final id = int.tryParse(url.split('/').last, radix: 10);
    if (id == null || id <= 0) {
      throw LoadFailure.invalidResponse;
    }
    final names = aliases.where((alias) => alias.isNotEmpty).toList();
    return CharacterModel(
      id: id,
      name: name.isNotEmpty ? name : names.firstOrNull ?? '#$id',
      gender: gender,
      culture: culture,
      born: born,
      fatherId: int.tryParse(father.split('/').last),
      aliases: names,
      titles: titles.where((s) => s.isNotEmpty).toList(),
      playedBy: playedBy.where((s) => s.isNotEmpty).toList(),
    );
  }
}
