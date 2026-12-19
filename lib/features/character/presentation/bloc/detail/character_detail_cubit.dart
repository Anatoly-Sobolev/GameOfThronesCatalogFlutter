import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/load_failure.dart';

import '../../../domain/i_character_repository.dart';
import '../../../domain/character_model.dart';
import 'character_detail_state.dart';

class CharacterDetailCubit extends Cubit<CharacterDetailState> {
  CharacterDetailCubit(this._repository)
    : super(const CharacterDetailLoading());

  final ICharacterRepository _repository;

  Future<void> load(int id) async {
    emit(const CharacterDetailLoading());
    try {
      final result = await _repository.getCharacterById(id);
      final character = result.value;
      if (character == null) {
        if (isClosed) {
          return;
        }
        emit(CharacterDetailNotFound(id));
        return;
      }

      if (isClosed) return;
      CharacterModel? father;
      final fatherId = character.fatherId;
      if (fatherId != null) {
        try {
          father = (await _repository.getCharacterById(fatherId)).value;
        } on LoadFailure {
          father = null;
        }
      }

      if (isClosed) {
        return;
      }

      emit(
        CharacterDetailLoaded(
          character,
          father: father,
          fromCache: result.fromCache,
        ),
      );
    } on LoadFailure catch (failure) {
      if (!isClosed) emit(CharacterDetailError(id, failure));
    }
  }
}
