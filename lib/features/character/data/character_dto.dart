import 'package:json_annotation/json_annotation.dart';

part 'character_dto.g.dart';

@JsonSerializable(checked: true, createToJson: false)
class CharacterDto {
  const CharacterDto({
    required this.url,
    required this.name,
    required this.gender,
    required this.culture,
    required this.born,
    required this.father,
    required this.aliases,
    required this.titles,
    required this.playedBy,
  });
  final String url, name, gender, culture, born, father;
  final List<String> aliases, titles, playedBy;
  factory CharacterDto.fromJson(Map<String, dynamic> json) =>
      _$CharacterDtoFromJson(json);
}
