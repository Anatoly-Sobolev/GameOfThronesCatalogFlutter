// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Персонажи Игры престолов';

  @override
  String get cachedData => 'Показаны сохранённые данные';

  @override
  String get refresh => 'Обновить';

  @override
  String get favorites => 'Избранное';

  @override
  String get noFavorites => 'Пока нет избранных персонажей';

  @override
  String get addFavorite => 'В избранное';

  @override
  String get removeFavorite => 'Убрать из избранного';

  @override
  String get retryFavorites =>
      'Не удалось прочитать или сохранить избранное. Повторить';

  @override
  String get selectCharacter => 'Выберите персонажа из списка';

  @override
  String get exportFavorites => 'Экспортировать избранное';

  @override
  String exportSaved(String path) {
    return 'Файл сохранён в $path';
  }

  @override
  String get exportDownloaded => 'Файл передан в загрузки браузера';

  @override
  String get exportUnavailable => 'Экспорт на этой платформе недоступен';

  @override
  String get exportFailed => 'Не удалось сохранить файл';

  @override
  String get searchHint => 'Введите полное имя';

  @override
  String get nothingFound => 'Ничего не найдено';

  @override
  String get tryAnotherQuery => 'Попробуйте изменить запрос';

  @override
  String get characterNotFound => 'Персонаж не найден';

  @override
  String get aliases => 'Прозвища';

  @override
  String get titles => 'Титулы';

  @override
  String get culture => 'Культура';

  @override
  String get gender => 'Пол';

  @override
  String get born => 'Родился';

  @override
  String get playedBy => 'Актёр';

  @override
  String get father => 'Отец';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get male => 'Мужской';

  @override
  String get female => 'Женский';

  @override
  String get changeTheme => 'Сменить тему';

  @override
  String get changeLanguage => 'Сменить язык';

  @override
  String get errorOffline => 'Нет подключения к интернету';

  @override
  String get errorTimeout => 'Сервер не ответил вовремя';

  @override
  String get errorServer => 'Ошибка сервера';

  @override
  String get errorInvalidResponse => 'Не удалось прочитать ответ сервера';

  @override
  String get retry => 'Повторить';
}
