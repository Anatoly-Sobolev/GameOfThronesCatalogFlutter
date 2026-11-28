import '../../domain/character_model.dart';
import '../character_dto.dart';

extension CharacterDtoMapper on CharacterDto {
  CharacterModel toModel() {
    final id = int.parse(url.split('/').last);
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
