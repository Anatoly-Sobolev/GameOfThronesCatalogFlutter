import '../../../../l10n/app_localizations.dart';
import '../../domain/load_failure.dart';

extension LoadFailureFormat on LoadFailure {
  String message(AppLocalizations strings) => switch (this) {
    LoadFailure.offline => strings.errorOffline,
    LoadFailure.timeout => strings.errorTimeout,
    LoadFailure.missing => strings.characterNotFound,
    LoadFailure.server => strings.errorServer,
    LoadFailure.invalidResponse => strings.errorInvalidResponse,
  };
}
