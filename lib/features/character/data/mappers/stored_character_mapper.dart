import '../../domain/character_model.dart';
import '../stored_character_dto.dart';

extension StoreCharacter on CharacterModel {
  StoredCharacterDto toStored() => StoredCharacterDto(
    id: id,
    name: name,
    gender: gender,
    culture: culture,
    born: born,
    titles: titles,
    aliases: aliases,
    playedBy: playedBy,
    fatherId: fatherId,
  );
}

extension RestoreCharacter on StoredCharacterDto {
  CharacterModel toModel() => CharacterModel(
    id: id,
    name: name,
    gender: gender,
    culture: culture,
    born: born,
    titles: titles,
    aliases: aliases,
    playedBy: playedBy,
    fatherId: fatherId,
  );
}
