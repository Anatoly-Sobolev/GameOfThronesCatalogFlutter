sealed class ExportResult {
  const ExportResult();
}

final class FileSaved extends ExportResult {
  const FileSaved(this.path);
  final String path;
}

final class FileDownloaded extends ExportResult {
  const FileDownloaded();
}

final class ExportUnavailable extends ExportResult {
  const ExportUnavailable();
}

final class ExportFailed extends ExportResult {
  const ExportFailed();
}
