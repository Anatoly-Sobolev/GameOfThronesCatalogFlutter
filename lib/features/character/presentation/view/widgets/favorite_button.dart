import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../domain/character_model.dart';
import '../../bloc/favorites/favorites_cubit.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({required this.character, super.key});
  final CharacterModel character;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final cubit = context.watch<FavoritesCubit>();
    return switch (cubit.state) {
      FavoritesLoading() => const SizedBox(height: 48),
      FavoritesError() => TextButton(
        onPressed: cubit.load,
        child: Text(strings.retryFavorites),
      ),
      FavoritesReady(:final items) => Builder(
        builder: (context) {
          final saved = items.any((item) => item.id == character.id);
          return TextButton.icon(
            onPressed: () => cubit.toggle(character),
            icon: Icon(saved ? Icons.star : Icons.star_border),
            label: Text(saved ? strings.removeFavorite : strings.addFavorite),
          );
        },
      ),
    };
  }
}
