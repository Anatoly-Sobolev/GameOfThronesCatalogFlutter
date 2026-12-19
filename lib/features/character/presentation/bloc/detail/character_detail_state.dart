import '../../../domain/load_failure.dart';

import '../../../domain/character_model.dart';

sealed class CharacterDetailState {
  const CharacterDetailState();
}

final class CharacterDetailLoading extends CharacterDetailState {
  const CharacterDetailLoading();
}

final class CharacterDetailLoaded extends CharacterDetailState {
  const CharacterDetailLoaded(
    this.character, {
    this.father,
    this.fromCache = false,
  });

  final CharacterModel character;
  final bool fromCache;
  final CharacterModel? father;
}

final class CharacterDetailNotFound extends CharacterDetailState {
  const CharacterDetailNotFound(this.id);

  final int id;
}

final class CharacterDetailError extends CharacterDetailState {
  const CharacterDetailError(this.id, this.failure);
  final LoadFailure failure;
  final int id;
}
