import 'memory_character_source.dart';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_of_thrones_catalog/features/character/data/character_api.dart';
import 'package:game_of_thrones_catalog/features/character/data/character_repository.dart';
import 'package:game_of_thrones_catalog/features/character/data/network_character_source.dart';
import 'package:game_of_thrones_catalog/features/character/domain/load_failure.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/list/character_list_cubit.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/list/character_list_state.dart';

void main() {
  test(
    'a malformed character ID shows a load error and allows retry',
    () async {
      final dio = Dio();
      addTearDown(() => dio.close(force: true));
      var characterUrl = 'https://example.test/characters/oops';
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.resolve(
              Response<List<dynamic>>(
                requestOptions: options,
                statusCode: 200,
                data: [
                  {
                    'url': characterUrl,
                    'name': 'Arya Stark',
                    'gender': 'Female',
                    'culture': '',
                    'born': '',
                    'father': '',
                    'aliases': <String>[],
                    'titles': <String>[],
                    'playedBy': <String>[],
                  },
                ],
              ),
            );
          },
        ),
      );
      final repository = CharacterRepository(
        NetworkCharacterSource(CharacterApi(dio)),
        MemoryCharacterSource(),
      );
      final cubit = CharacterListCubit(repository);
      addTearDown(cubit.close);

      await cubit.load();
      expect(
        (cubit.state as CharacterListError).failure,
        LoadFailure.invalidResponse,
      );

      characterUrl = 'https://example.test/characters/148';
      await cubit.load();
      expect((cubit.state as CharacterListLoaded).characters.single.id, 148);
    },
  );
}
