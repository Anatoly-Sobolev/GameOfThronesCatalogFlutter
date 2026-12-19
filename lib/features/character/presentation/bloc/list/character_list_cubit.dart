import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/character_model.dart';
import '../../../domain/i_character_repository.dart';
import '../../../domain/load_failure.dart';
import 'character_list_state.dart';

class CharacterListCubit extends Cubit<CharacterListState> {
  CharacterListCubit(this._repository) : super(const CharacterListLoading());
  final ICharacterRepository _repository;
  Timer? _timer;
  int _generation = 0;
  int _page = 1;
  bool _busy = false;

  Future<void> load() => _fetch(state.query, _generation, []);

  void _resetPagination() {
    _timer?.cancel();
    // A response from a previous search or refresh must not replace the new list.
    _generation++;
    _busy = false;
    _page = 1;
  }

  Future<void> refresh() {
    _resetPagination();
    return load();
  }

  void search(String query) {
    _resetPagination();
    emit(CharacterListLoading(query: query));
    _timer = Timer(const Duration(milliseconds: 400), load);
  }

  Future<void> more() async {
    final current = state;
    if (current is CharacterListLoaded && current.more) {
      await _fetch(current.query, _generation, current.characters);
    }
  }

  Future<void> _fetch(
    String query,
    int generation,
    List<CharacterModel> previous,
  ) async {
    if (_busy) return;
    _busy = true;
    if (previous.isEmpty) emit(CharacterListLoading(query: query));
    try {
      final page = await _repository.getCharacters(query: query, page: _page);
      if (isClosed || generation != _generation) return;
      _page++;
      final fromCache =
          page.fromCache || (previous.isNotEmpty && state.fromCache);
      final combined = [...previous, ...page.value];
      emit(
        combined.isEmpty
            ? CharacterListNotFound(query: query, fromCache: fromCache)
            : CharacterListLoaded(
                combined,
                query: query,
                // Keep this in sync with the page size requested by CharacterApi.
                more: page.value.length == 20,
                fromCache: fromCache,
              ),
      );
    } on LoadFailure catch (failure) {
      if (isClosed || generation != _generation) return;
      emit(
        previous.isEmpty
            ? CharacterListError(query: query, failure: failure)
            : CharacterListLoaded(
                previous,
                query: query,
                failure: failure,
                fromCache: state.fromCache,
              ),
      );
    } finally {
      if (generation == _generation) _busy = false;
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
