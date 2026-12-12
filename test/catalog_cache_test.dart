import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:game_of_thrones_catalog/features/character/data/character_dto.dart';
import 'package:game_of_thrones_catalog/features/character/data/character_repository.dart';
import 'package:game_of_thrones_catalog/features/character/data/local_character_source.dart';
import 'package:game_of_thrones_catalog/features/character/data/network_character_source.dart';
import 'package:game_of_thrones_catalog/features/character/domain/load_failure.dart';

class _Preferences extends Fake implements SharedPreferencesAsync {
  final values = <String, String>{};

  @override
  Future<void> setString(String key, String value) async {
    values[key] = value;
  }

  @override
  Future<String?> getString(String key) async => values[key];
}

class _Network extends Fake implements NetworkCharacterSource {
  bool offline = false;

  @override
  Future<List<CharacterDto>> page(String query, int page) async {
    if (offline) throw LoadFailure.offline;
    final name = query.trim();
    if (name.isNotEmpty && name != 'Jon Snow') return [];
    return [
      CharacterDto(
        url: 'https://example.test/characters/${name.isEmpty ? page : 583}',
        name: name.isEmpty ? 'Character $page' : name,
        gender: '',
        culture: '',
        born: '',
        father: '',
        aliases: [],
        titles: [],
        playedBy: [],
      ),
    ];
  }
}

void main() {
  late _Preferences preferences;
  late _Network network;
  late CharacterRepository repository;

  setUp(() {
    preferences = _Preferences();
    network = _Network();
    repository = CharacterRepository(
      network,
      LocalCharacterSource(preferences),
    );
  });

  test(
    'searches neither create keys nor replace saved catalog pages',
    () async {
      await repository.getCharacters();
      await repository.getCharacters(query: '   ', page: 2);
      final saved = Map.of(preferences.values);
      expect(saved.keys, unorderedEquals(['page.1.', 'page.2.']));

      for (final query in ['j', 'jo', 'jon s', 'Jon Snow']) {
        final result = await repository.getCharacters(query: query);
        expect(result.value.length, query == 'Jon Snow' ? 1 : 0);
      }
      expect(preferences.values, saved);

      network.offline = true;
      for (final page in [1, 2]) {
        final result = await repository.getCharacters(page: page);
        expect(result.fromCache, isTrue);
        expect(result.value.single.id, page);
      }
    },
  );

  test(
    'offline search cannot fall back to a saved list or old search',
    () async {
      await repository.getCharacters();
      preferences.values['page.1.jon snow'] = '[]';
      network.offline = true;

      for (final query in ['Jon Snow', 'Arya Stark']) {
        await expectLater(
          repository.getCharacters(query: query),
          throwsA(LoadFailure.offline),
        );
      }
    },
  );
}
