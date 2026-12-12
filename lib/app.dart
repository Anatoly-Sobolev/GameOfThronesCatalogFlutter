import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:dio/dio.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'features/character/data/favorites_repository.dart';
import 'features/character/presentation/bloc/favorites/favorites_cubit.dart';
import 'features/character/data/local_character_source.dart';
import 'common/network/dio_client.dart';
import 'features/character/data/character_api.dart';
import 'features/character/data/network_character_source.dart';
import 'common/locale/locale_cubit.dart';
import 'common/navigation/app_router.dart';
import 'common/settings/settings_storage.dart';
import 'common/theme/app_theme.dart';
import 'common/theme/theme_cubit.dart';
import 'features/character/data/character_repository.dart';
import 'features/character/domain/i_character_repository.dart';
import 'features/character/domain/i_favorites_repository.dart';
import 'features/character/presentation/bloc/list/character_list_cubit.dart';
import 'l10n/app_localizations.dart';

class GameOfThronesApp extends StatelessWidget {
  const GameOfThronesApp({
    required this.initialLocale,
    this.repository,
    this.settings,
    super.key,
  });

  final Locale initialLocale;
  final SettingsStorage? settings;
  final ICharacterRepository? repository;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<Dio>(
          create: (_) => createDioClient(),
          dispose: (client) => client.close(force: true),
        ),
        RepositoryProvider<ILocalCharacterSource>(
          create: (_) => LocalCharacterSource(SharedPreferencesAsync()),
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (context) =>
              FavoritesRepository(context.read<ILocalCharacterSource>()),
        ),
        RepositoryProvider<ICharacterRepository>(
          create: (context) =>
              repository ??
              CharacterRepository(
                NetworkCharacterSource(CharacterApi(context.read<Dio>())),
                context.read<ILocalCharacterSource>(),
              ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                FavoritesCubit(context.read<IFavoritesRepository>()),
          ),
          BlocProvider(create: (context) => ThemeCubit(settings)),
          BlocProvider(
            create: (context) => LocaleCubit(initialLocale, settings),
          ),
          BlocProvider(
            create: (context) =>
                CharacterListCubit(context.read<ICharacterRepository>())
                  ..load(),
          ),
        ],
        child: const _AppView(),
      ),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final locale = context.watch<LocaleCubit>().state;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: appRouter,
    );
  }
}
