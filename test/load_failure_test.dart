import 'package:flutter_test/flutter_test.dart';
import 'package:game_of_thrones_catalog/features/character/domain/character_model.dart';
import 'package:game_of_thrones_catalog/features/character/domain/i_character_repository.dart';
import 'package:game_of_thrones_catalog/features/character/domain/load_failure.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/list/character_list_cubit.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/list/character_list_state.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/detail/character_detail_cubit.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/detail/character_detail_state.dart';

class FailingRepository implements ICharacterRepository {
  Object? failure;
  @override
  Future<List<CharacterModel>> getCharacters({
    String query = '',
    int page = 1,
  }) async {
    if (failure != null) throw failure!;
    return [];
  }

  @override
  Future<CharacterModel?> getCharacterById(int id) async {
    if (failure != null) throw failure!;
    return null;
  }
}

void main() {
  test('list and detail retain each expected failure and can retry', () async {
    final repository = FailingRepository();
    final list = CharacterListCubit(repository);
    final detail = CharacterDetailCubit(repository);
    addTearDown(list.close);
    addTearDown(detail.close);
    for (final failure in LoadFailure.values) {
      repository.failure = failure;
      await list.load();
      await detail.load(583);
      expect((list.state as CharacterListError).failure, failure);
      expect((detail.state as CharacterDetailError).failure, failure);
    }
    repository.failure = null;
    await list.load();
    await detail.load(583);
    expect(list.state, isA<CharacterListNotFound>());
    expect(detail.state, isA<CharacterDetailNotFound>());
  });

  test('programming errors propagate from both cubits', () async {
    final repository = FailingRepository()
      ..failure = StateError('invalid state');
    final list = CharacterListCubit(repository);
    final detail = CharacterDetailCubit(repository);
    addTearDown(list.close);
    addTearDown(detail.close);
    await expectLater(list.load(), throwsStateError);
    await expectLater(detail.load(583), throwsStateError);
  });
}
