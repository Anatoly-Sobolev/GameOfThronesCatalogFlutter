import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class CachedNotice extends StatelessWidget {
  const CachedNotice({super.key});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(10),
    color: Theme.of(context).colorScheme.secondaryContainer,
    child: Text(
      AppLocalizations.of(context)!.cachedData,
      textAlign: TextAlign.center,
    ),
  );
}
