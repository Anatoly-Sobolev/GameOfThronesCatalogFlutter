import 'package:json_annotation/json_annotation.dart';

part 'stored_character_dto.g.dart';

@JsonSerializable(checked: true)
class StoredCharacterDto {
  const StoredCharacterDto({
    required this.id,
    required this.name,
    required this.gender,
    required this.culture,
    required this.born,
    required this.titles,
    required this.aliases,
    required this.playedBy,
    this.fatherId,
  });

  final int id;
  final String name;
  final String gender;
  final String culture;
  final String born;
  final List<String> titles;
  final List<String> aliases;
  final List<String> playedBy;
  final int? fatherId;

  factory StoredCharacterDto.fromJson(Map<String, dynamic> json) =>
      _$StoredCharacterDtoFromJson(json);
  Map<String, dynamic> toJson() => _$StoredCharacterDtoToJson(this);
}
