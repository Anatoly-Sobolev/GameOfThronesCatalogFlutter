import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:game_of_thrones_catalog/features/character/data/favorites_repository.dart';
import 'package:game_of_thrones_catalog/features/character/data/local_character_source.dart';
import 'package:game_of_thrones_catalog/features/character/domain/character_model.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/favorites/favorites_cubit.dart';

class TestStore {
  String? saved;
  bool available = true;
}

class TestPreferences extends Fake implements SharedPreferencesAsync {
  final store = TestStore();

  @override
  Future<String?> getString(String key) async {
    if (!store.available) throw PlatformException(code: 'unavailable');
    return store.saved;
  }

  @override
  Future<void> setString(String key, String value) async {
    if (!store.available) throw PlatformException(code: 'unavailable');
    store.saved = value;
  }
}

const character = CharacterModel(
  id: 2,
  name: 'Walder',
  gender: 'Male',
  culture: '',
  born: '',
  titles: [],
  aliases: ['Hodor'],
  playedBy: [],
);

void main() {
  test(
    'a failed favorites read can be retried without losing saved items',
    () async {
      final prefs = TestPreferences();
      final repository = FavoritesRepository(LocalCharacterSource(prefs));
      await repository.save([character]);
      prefs.store.available = false;
      final cubit = FavoritesCubit(repository);
      addTearDown(cubit.close);
      await cubit.stream.firstWhere((state) => state is FavoritesError);
      final previous = prefs.store.saved;
      await cubit.toggle(character);
      expect(prefs.store.saved, previous);
      prefs.store.available = true;
      await cubit.load();
      expect((cubit.state as FavoritesReady).items.single.id, character.id);
    },
  );

  test('a failed write keeps the previous favorites on disk', () async {
    final prefs = TestPreferences();
    final cubit = FavoritesCubit(
      FavoritesRepository(LocalCharacterSource(prefs)),
    );
    addTearDown(cubit.close);
    await cubit.toggle(character);
    final previous = prefs.store.saved;
    prefs.store.available = false;
    await cubit.toggle(character);
    expect(cubit.state, isA<FavoritesError>());
    expect(prefs.store.saved, previous);
    prefs.store.available = true;
    await cubit.load();
    expect((cubit.state as FavoritesReady).items.single.name, 'Walder');
  });
}
