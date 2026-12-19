import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'Персонажи Игры престолов'**
  String get appTitle;

  /// No description provided for @cachedData.
  ///
  /// In ru, this message translates to:
  /// **'Показаны сохранённые данные'**
  String get cachedData;

  /// No description provided for @refresh.
  ///
  /// In ru, this message translates to:
  /// **'Обновить'**
  String get refresh;

  /// No description provided for @favorites.
  ///
  /// In ru, this message translates to:
  /// **'Избранное'**
  String get favorites;

  /// No description provided for @noFavorites.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет избранных персонажей'**
  String get noFavorites;

  /// No description provided for @addFavorite.
  ///
  /// In ru, this message translates to:
  /// **'В избранное'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In ru, this message translates to:
  /// **'Убрать из избранного'**
  String get removeFavorite;

  /// No description provided for @retryFavorites.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось прочитать или сохранить избранное. Повторить'**
  String get retryFavorites;

  /// No description provided for @selectCharacter.
  ///
  /// In ru, this message translates to:
  /// **'Выберите персонажа из списка'**
  String get selectCharacter;

  /// No description provided for @exportFavorites.
  ///
  /// In ru, this message translates to:
  /// **'Экспортировать избранное'**
  String get exportFavorites;

  /// No description provided for @exportSaved.
  ///
  /// In ru, this message translates to:
  /// **'Файл сохранён в {path}'**
  String exportSaved(String path);

  /// No description provided for @exportDownloaded.
  ///
  /// In ru, this message translates to:
  /// **'Файл передан в загрузки браузера'**
  String get exportDownloaded;

  /// No description provided for @exportUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт на этой платформе недоступен'**
  String get exportUnavailable;

  /// No description provided for @exportFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить файл'**
  String get exportFailed;

  /// No description provided for @searchHint.
  ///
  /// In ru, this message translates to:
  /// **'Введите полное имя'**
  String get searchHint;

  /// No description provided for @nothingFound.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get nothingFound;

  /// No description provided for @tryAnotherQuery.
  ///
  /// In ru, this message translates to:
  /// **'Попробуйте изменить запрос'**
  String get tryAnotherQuery;

  /// No description provided for @characterNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Персонаж не найден'**
  String get characterNotFound;

  /// No description provided for @aliases.
  ///
  /// In ru, this message translates to:
  /// **'Прозвища'**
  String get aliases;

  /// No description provided for @titles.
  ///
  /// In ru, this message translates to:
  /// **'Титулы'**
  String get titles;

  /// No description provided for @culture.
  ///
  /// In ru, this message translates to:
  /// **'Культура'**
  String get culture;

  /// No description provided for @gender.
  ///
  /// In ru, this message translates to:
  /// **'Пол'**
  String get gender;

  /// No description provided for @born.
  ///
  /// In ru, this message translates to:
  /// **'Родился'**
  String get born;

  /// No description provided for @playedBy.
  ///
  /// In ru, this message translates to:
  /// **'Актёр'**
  String get playedBy;

  /// No description provided for @father.
  ///
  /// In ru, this message translates to:
  /// **'Отец'**
  String get father;

  /// No description provided for @unknown.
  ///
  /// In ru, this message translates to:
  /// **'Неизвестно'**
  String get unknown;

  /// No description provided for @male.
  ///
  /// In ru, this message translates to:
  /// **'Мужской'**
  String get male;

  /// No description provided for @female.
  ///
  /// In ru, this message translates to:
  /// **'Женский'**
  String get female;

  /// No description provided for @changeTheme.
  ///
  /// In ru, this message translates to:
  /// **'Сменить тему'**
  String get changeTheme;

  /// No description provided for @changeLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Сменить язык'**
  String get changeLanguage;

  /// No description provided for @errorOffline.
  ///
  /// In ru, this message translates to:
  /// **'Нет подключения к интернету'**
  String get errorOffline;

  /// No description provided for @errorTimeout.
  ///
  /// In ru, this message translates to:
  /// **'Сервер не ответил вовремя'**
  String get errorTimeout;

  /// No description provided for @errorServer.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка сервера'**
  String get errorServer;

  /// No description provided for @errorInvalidResponse.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось прочитать ответ сервера'**
  String get errorInvalidResponse;

  /// No description provided for @retry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get retry;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
