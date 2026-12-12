import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class CachedNotice extends StatelessWidget {
  const CachedNotice({this.onRefresh, super.key});

  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10,
        vertical: onRefresh == null ? 10 : 2,
      ),
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: Row(
        children: [
          Expanded(
            child: Text(strings.cachedData, textAlign: TextAlign.center),
          ),
          if (onRefresh != null)
            TextButton.icon(
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh),
              label: Text(strings.refresh),
            ),
        ],
      ),
    );
  }
}
