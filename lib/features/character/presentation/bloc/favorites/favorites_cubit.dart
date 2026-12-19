import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/platform/export_result.dart';

import '../../../domain/i_favorites_repository.dart';
import '../../../domain/local_storage_failure.dart';
import '../../../domain/character_model.dart';

sealed class FavoritesState {
  const FavoritesState();
}

final class FavoritesLoading extends FavoritesState {
  const FavoritesLoading();
}

final class FavoritesReady extends FavoritesState {
  const FavoritesReady(this.items);
  final List<CharacterModel> items;
}

final class FavoritesError extends FavoritesState {
  const FavoritesError();
}

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository) : super(const FavoritesLoading()) {
    load();
  }
  final IFavoritesRepository _repository;
  Future<void> _pending = Future.value();

  Future<ExportResult> export() async {
    await _pending;
    final current = state;
    // Export the same items that the ready state exposes to the screen.
    if (current is FavoritesReady) return _repository.export(current.items);
    return const ExportFailed();
  }

  Future<void> load() => _pending = _pending.then((_) async {
    try {
      final items = await _repository.load();
      if (!isClosed) emit(FavoritesReady(items));
    } on LocalStorageFailure {
      if (!isClosed) emit(const FavoritesError());
    }
  });

  Future<void> toggle(CharacterModel character) =>
      _pending = _pending.then((_) async {
        final current = state;
        if (current is! FavoritesReady || isClosed) return;
        final items = [...current.items];
        if (items.any((item) => item.id == character.id)) {
          items.removeWhere((item) => item.id == character.id);
        } else {
          items.add(character);
        }
        try {
          await _repository.save(items);
          if (!isClosed) emit(FavoritesReady(items));
        } on LocalStorageFailure {
          if (!isClosed) emit(const FavoritesError());
        }
      });
}
