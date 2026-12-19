import '../../../common/platform/export_result.dart';
import 'character_model.dart';

abstract interface class IFavoritesRepository {
  Future<List<CharacterModel>> load();
  Future<void> save(List<CharacterModel> items);
  Future<ExportResult> export(List<CharacterModel> items);
}
