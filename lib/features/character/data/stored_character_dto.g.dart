// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_character_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredCharacterDto _$StoredCharacterDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredCharacterDto', json, ($checkedConvert) {
      final val = StoredCharacterDto(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        name: $checkedConvert('name', (v) => v as String),
        gender: $checkedConvert('gender', (v) => v as String),
        culture: $checkedConvert('culture', (v) => v as String),
        born: $checkedConvert('born', (v) => v as String),
        titles: $checkedConvert(
          'titles',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        aliases: $checkedConvert(
          'aliases',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        playedBy: $checkedConvert(
          'playedBy',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        fatherId: $checkedConvert('fatherId', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$StoredCharacterDtoToJson(StoredCharacterDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'gender': instance.gender,
      'culture': instance.culture,
      'born': instance.born,
      'titles': instance.titles,
      'aliases': instance.aliases,
      'playedBy': instance.playedBy,
      'fatherId': instance.fatherId,
    };
