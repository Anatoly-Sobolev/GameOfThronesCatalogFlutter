// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Game of Thrones characters';

  @override
  String get cachedData => 'Showing saved data';

  @override
  String get refresh => 'Refresh';

  @override
  String get favorites => 'Favorites';

  @override
  String get noFavorites => 'No favorite characters yet';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get retryFavorites => 'Could not read or save favorites. Retry';

  @override
  String get selectCharacter => 'Select a character from the list';

  @override
  String get exportFavorites => 'Export favorites';

  @override
  String exportSaved(String path) {
    return 'File saved to $path';
  }

  @override
  String get exportDownloaded => 'File sent to browser downloads';

  @override
  String get exportUnavailable => 'Export is unavailable on this platform';

  @override
  String get exportFailed => 'Could not save the file';

  @override
  String get searchHint => 'Enter the full name';

  @override
  String get nothingFound => 'Nothing found';

  @override
  String get tryAnotherQuery => 'Try another query';

  @override
  String get characterNotFound => 'Character not found';

  @override
  String get aliases => 'Aliases';

  @override
  String get titles => 'Titles';

  @override
  String get culture => 'Culture';

  @override
  String get gender => 'Gender';

  @override
  String get born => 'Born';

  @override
  String get playedBy => 'Played by';

  @override
  String get father => 'Father';

  @override
  String get unknown => 'Unknown';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get changeTheme => 'Change theme';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get errorOffline => 'No internet connection';

  @override
  String get errorTimeout => 'The server took too long to respond';

  @override
  String get errorServer => 'Server error';

  @override
  String get errorInvalidResponse => 'Unable to read the server response';

  @override
  String get retry => 'Retry';
}
