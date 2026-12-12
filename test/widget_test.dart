import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:game_of_thrones_catalog/app.dart';
import 'package:game_of_thrones_catalog/common/navigation/app_router.dart';
import 'package:game_of_thrones_catalog/features/character/domain/character_model.dart';
import 'package:game_of_thrones_catalog/features/character/domain/load_failure.dart';
import 'package:game_of_thrones_catalog/features/character/domain/i_character_repository.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/detail/character_detail_cubit.dart';
import 'package:game_of_thrones_catalog/features/character/presentation/bloc/detail/character_detail_state.dart';

class FixtureRepository implements ICharacterRepository {
  const FixtureRepository();
  static final entries =
      [
            'Jon Snow',
            'Daenerys Targaryen',
            'Arya Stark',
            'Eddard Stark',
            'Sansa Stark',
          ]
          .asMap()
          .entries
          .map(
            (entry) => CharacterModel(
              id: entry.key + 1,
              name: entry.value,
              gender: 'Male',
              culture: '',
              born: '',
              titles: [],
              aliases: [],
              playedBy: [],
              fatherId: entry.key == 4 ? 4 : null,
            ),
          )
          .toList();
  @override
  Future<CatalogData<List<CharacterModel>>> getCharacters({
    String query = '',
    int page = 1,
  }) async {
    if (page != 1) return const CatalogData([]);
    final name = query.trim().toLowerCase();
    if (name.isEmpty) return CatalogData(entries);
    return CatalogData(
      entries.where((item) => item.name.toLowerCase() == name).toList(),
    );
  }

  @override
  Future<CatalogData<CharacterModel?>> getCharacterById(int id) async =>
      CatalogData(entries.where((item) => item.id == id).firstOrNull);
}

class UnavailableFatherRepository extends FixtureRepository {
  const UnavailableFatherRepository();
  @override
  Future<CatalogData<CharacterModel?>> getCharacterById(int id) async {
    if (id == 4) throw LoadFailure.offline;
    return super.getCharacterById(id);
  }
}

void main() {
  test('keeps the character when the father request fails', () async {
    final cubit = CharacterDetailCubit(const UnavailableFatherRepository());
    addTearDown(cubit.close);
    await cubit.load(5);
    final state = cubit.state as CharacterDetailLoaded;
    expect(state.character.name, 'Sansa Stark');
    expect(state.father, isNull);
  });

  testWidgets('shows and filters characters', (tester) async {
    await tester.pumpWidget(
      const GameOfThronesApp(
        repository: FixtureRepository(),
        initialLocale: Locale('ru'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Jon Snow'), findsOneWidget);
    expect(find.text('Daenerys Targaryen'), findsOneWidget);
    expect(find.text('Мужской'), findsWidgets);
    expect(find.text('Male'), findsNothing);

    await tester.enterText(find.byType(TextField), 'Arya');
    await tester.pump(const Duration(milliseconds: 401));
    await tester.pumpAndSettle();

    expect(find.text('Ничего не найдено'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Arya Stark');
    await tester.pump(const Duration(milliseconds: 401));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(Card, 'Arya Stark'), findsOneWidget);
    expect(find.text('Jon Snow'), findsNothing);
  });

  testWidgets('updates localized titles after locale change', (tester) async {
    await tester.pumpWidget(
      const GameOfThronesApp(
        repository: FixtureRepository(),
        initialLocale: Locale('ru'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Персонажи Игры престолов'), findsOneWidget);

    await tester.tap(find.text('RU'));
    await tester.pumpAndSettle();

    expect(find.text('Game of Thrones characters'), findsOneWidget);
    expect(find.text('Male'), findsWidgets);
  });

  testWidgets('shows not found screen for invalid character id', (
    tester,
  ) async {
    appRouter.go('/characters/abc');
    addTearDown(() => appRouter.go('/'));

    await tester.pumpWidget(
      const GameOfThronesApp(
        repository: FixtureRepository(),
        initialLocale: Locale('ru'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Персонаж не найден'), findsWidgets);
  });

  test('loads a real father relation from the model', () async {
    final cubit = CharacterDetailCubit(const FixtureRepository());
    await cubit.load(5);
    final state = cubit.state as CharacterDetailLoaded;

    expect(state.character.name, 'Sansa Stark');
    expect(state.father?.name, 'Eddard Stark');

    await cubit.close();
  });
}
