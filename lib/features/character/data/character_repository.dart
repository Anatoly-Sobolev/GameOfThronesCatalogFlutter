import '../domain/character_model.dart';
import '../domain/i_character_repository.dart';
import '../domain/load_failure.dart';
import '../domain/local_storage_failure.dart';
import 'local_character_source.dart';
import 'mappers/character_mapper.dart';
import 'network_character_source.dart';

class CharacterRepository implements ICharacterRepository {
  CharacterRepository(this.source, this.local);
  final NetworkCharacterSource source;
  final ILocalCharacterSource local;

  @override
  Future<CatalogData<List<CharacterModel>>> getCharacters({
    String query = '',
    int page = 1,
  }) async {
    final name = query.trim();
    Future<List<CharacterModel>> fetch() async {
      final rows = await source.page(name, page);
      return rows.map((dto) => dto.toModel()).toList();
    }

    // Cache the unfiltered catalog. Search results go directly through the network.
    if (name.isNotEmpty) return CatalogData(await fetch());
    return _load(
      fetch,
      () => local.readPage(page),
      (items) => local.savePage(page, items),
    );
  }

  @override
  Future<CatalogData<CharacterModel?>> getCharacterById(int id) async {
    try {
      return await _load(
        () async => (await source.detail(id)).toModel(),
        () => local.readDetail(id),
        local.saveDetail,
      );
    } on LoadFailure catch (failure) {
      if (failure == LoadFailure.missing) return const CatalogData(null);
      rethrow;
    }
  }

  Future<CatalogData<T>> _load<T extends Object>(
    Future<T> Function() network,
    Future<T?> Function() cached,
    Future<void> Function(T) save,
  ) async {
    try {
      final value = await network();
      try {
        await save(value);
      } on LocalStorageFailure {
        // A full or disabled store must still allow the live catalogue to open.
      }
      return CatalogData(value);
    } on LoadFailure catch (failure) {
      if (failure != LoadFailure.offline && failure != LoadFailure.timeout) {
        rethrow;
      }
      final T? value;
      try {
        value = await cached();
      } on LocalStorageFailure {
        throw failure;
      }
      if (value == null) rethrow;
      return CatalogData(value, fromCache: true);
    }
  }
}
