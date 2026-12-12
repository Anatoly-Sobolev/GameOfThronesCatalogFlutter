import 'package:flutter/material.dart';

import '../../../../../common/layout/adaptive_catalog.dart';

import '../../../domain/character_model.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../utils/character_format.dart';
import 'character_avatar.dart';

class CharacterCard extends StatelessWidget {
  const CharacterCard({required this.character, super.key});

  final CharacterModel character;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => openCatalogRoute(context, '/characters/${character.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CharacterAvatar(character: character),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      character.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      character.culture.isEmpty
                          ? character.gender.genderLabel(
                              AppLocalizations.of(context)!,
                            )
                          : character.culture,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
