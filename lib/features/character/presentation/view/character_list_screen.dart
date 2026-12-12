import 'package:flutter/material.dart';

import '../../../../common/layout/adaptive_catalog.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/app_scaffold.dart';
import '../../../../common/widgets/cached_notice.dart';
import '../../../../l10n/app_localizations.dart';
import '../utils/load_failure_format.dart';

import '../bloc/list/character_list_cubit.dart';

import '../bloc/list/character_list_state.dart';
import 'widgets/character_card.dart';

class CharacterListScreen extends StatefulWidget {
  const CharacterListScreen({super.key});

  @override
  State<CharacterListScreen> createState() => _CharacterListScreenState();
}

class _CharacterListScreenState extends State<CharacterListScreen> {
  late final TextEditingController _searchController;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: context.read<CharacterListCubit>().state.query,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _refresh() {
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
    context.read<CharacterListCubit>().refresh();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;

    return BlocBuilder<CharacterListCubit, CharacterListState>(
      builder: (context, state) => AppScaffold(
        title: strings.appTitle,
        actions: [
          IconButton(
            tooltip: strings.favorites,
            icon: const Icon(Icons.star_outline),
            onPressed: () => openCatalogRoute(context, '/favorites'),
          ),
        ],
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if (state.fromCache) ...[
                CachedNotice(onRefresh: _refresh),
                const SizedBox(height: 8),
              ],
              TextField(
                controller: _searchController,
                onChanged: context.read<CharacterListCubit>().search,
                decoration: InputDecoration(
                  hintText: strings.searchHint,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: state.query.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            _searchController.clear();
                            context.read<CharacterListCubit>().search('');
                          },
                          icon: const Icon(Icons.clear),
                        ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _CharacterListContent(
                  state: state,
                  controller: _scrollController,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CharacterListContent extends StatelessWidget {
  const _CharacterListContent({required this.state, required this.controller});

  final CharacterListState state;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;

    return switch (state) {
      CharacterListLoading() => const Center(
        child: CircularProgressIndicator(),
      ),
      CharacterListNotFound() => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 56),
            const SizedBox(height: 12),
            Text(
              strings.nothingFound,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(strings.tryAnotherQuery),
          ],
        ),
      ),
      CharacterListError(:final failure) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(failure.message(strings)),
            TextButton(
              onPressed: context.read<CharacterListCubit>().load,
              child: Text(strings.retry),
            ),
          ],
        ),
      ),
      CharacterListLoaded(:final characters, :final more, :final failure) =>
        ListView.separated(
          key: const PageStorageKey('character-list'),
          controller: controller,
          itemCount: characters.length + (more ? 1 : 0),
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index == characters.length) {
              final cubit = context.read<CharacterListCubit>();
              if (failure == null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!cubit.isClosed && identical(cubit.state, state)) {
                    cubit.more();
                  }
                });
              }
              return Center(
                child: failure != null
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(failure.message(strings)),
                          TextButton(
                            onPressed: cubit.more,
                            child: Text(strings.retry),
                          ),
                        ],
                      )
                    : const CircularProgressIndicator(),
              );
            }
            final character = characters[index];
            return CharacterCard(
              key: ValueKey(character.id),
              character: character,
            );
          },
        ),
    };
  }
}
