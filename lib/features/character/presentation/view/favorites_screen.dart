import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/platform/export_result.dart';
import '../../../../common/widgets/app_scaffold.dart';
import '../../../../l10n/app_localizations.dart';
import '../bloc/favorites/favorites_cubit.dart';
import 'widgets/character_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final cubit = context.watch<FavoritesCubit>();
    return AppScaffold(
      title: strings.favorites,
      showBackButton: true,
      actions: [
        IconButton(
          tooltip: strings.exportFavorites,
          icon: const Icon(Icons.file_download_outlined),
          onPressed: cubit.state is FavoritesReady
              ? () async {
                  final result = await cubit.export();
                  if (!context.mounted) return;
                  final message = switch (result) {
                    FileSaved(:final path) => strings.exportSaved(path),
                    FileDownloaded() => strings.exportDownloaded,
                    ExportUnavailable() => strings.exportUnavailable,
                    ExportFailed() => strings.exportFailed,
                  };
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(message)));
                }
              : null,
        ),
      ],
      body: switch (cubit.state) {
        FavoritesLoading() => const Center(child: CircularProgressIndicator()),
        FavoritesError() => Center(
          child: TextButton(
            onPressed: cubit.load,
            child: Text(strings.retryFavorites),
          ),
        ),
        FavoritesReady(:final items) =>
          items.isEmpty
              ? Center(child: Text(strings.noFavorites))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (_, i) => CharacterCard(character: items[i]),
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                ),
      },
    );
  }
}
