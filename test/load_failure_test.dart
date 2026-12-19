import 'dart:async';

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
  Future<CatalogData<List<CharacterModel>>> getCharacters({
    String query = '',
    int page = 1,
  }) async {
    if (failure != null) throw failure!;
    return const CatalogData([]);
  }

  @override
  Future<CatalogData<CharacterModel?>> getCharacterById(int id) async {
    if (failure != null) throw failure!;
    return const CatalogData(null);
  }
}

class PageRetryRepository implements ICharacterRepository {
  final pages = <int>[];
  bool failPage = true;
  bool fromCache = false;
  Future<void>? pending;
  @override
  Future<CatalogData<List<CharacterModel>>> getCharacters({
    String query = '',
    int page = 1,
  }) async {
    pages.add(page);
    if (page == 2 && failPage) throw LoadFailure.timeout;
    if (pending != null) await pending;
    return CatalogData(
      List.generate(
        20,
        (index) => CharacterModel(
          id: (page - 1) * 20 + index + 1,
          name: 'Character $index',
          gender: '',
          culture: '',
          born: '',
          titles: [],
          aliases: [],
          playedBy: [],
        ),
      ),
      fromCache: fromCache,
    );
  }

  @override
  Future<CatalogData<CharacterModel?>> getCharacterById(int id) async =>
      const CatalogData(null);
}

void main() {
  test('page retry retains loaded data and requests the failed page', () async {
    final repository = PageRetryRepository();
    final cubit = CharacterListCubit(repository);
    addTearDown(cubit.close);
    await cubit.load();
    await cubit.more();
    final failed = cubit.state as CharacterListLoaded;
    expect(failed.characters.length, 20);
    expect(failed.failure, LoadFailure.timeout);
    repository.failPage = false;
    await cubit.more();
    final loaded = cubit.state as CharacterListLoaded;
    expect(loaded.characters.map((item) => item.id).toSet().length, 40);
    expect(loaded.failure, isNull);
    expect(repository.pages, [1, 2, 2]);
  });

  test(
    'refresh restarts pagination and ignores an older pending page',
    () async {
      final repository = PageRetryRepository()
        ..failPage = false
        ..fromCache = true;
      final cubit = CharacterListCubit(repository);
      addTearDown(cubit.close);
      await cubit.load();
      await cubit.more();
      expect((cubit.state as CharacterListLoaded).characters, hasLength(40));

      final blocker = Completer<void>();
      repository.pending = blocker.future;
      final olderPage = cubit.more();
      repository
        ..pending = null
        ..fromCache = false;
      await cubit.refresh();
      final refreshed = cubit.state as CharacterListLoaded;
      expect(refreshed.fromCache, isFalse);
      expect(refreshed.characters, hasLength(20));
      expect(refreshed.characters.first.id, 1);

      blocker.complete();
      await olderPage;
      expect(cubit.state, same(refreshed));
      await cubit.more();
      expect(repository.pages, [1, 2, 3, 1, 2]);
      expect((cubit.state as CharacterListLoaded).characters.last.id, 40);
    },
  );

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
