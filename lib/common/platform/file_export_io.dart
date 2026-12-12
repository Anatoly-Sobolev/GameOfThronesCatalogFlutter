import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import 'export_result.dart';

Future<ExportResult> exportJson(String filename, String contents) async {
  try {
    final directory =
        await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
    await directory.create(recursive: true);
    final file = File.fromUri(directory.uri.resolve(filename));
    await file.writeAsString(contents, flush: true);
    return FileSaved(file.path);
  } on MissingPluginException {
    return const ExportUnavailable();
  } on UnsupportedError {
    return const ExportUnavailable();
  } on FileSystemException {
    return const ExportFailed();
  } on PlatformException {
    return const ExportFailed();
  } on MissingPlatformDirectoryException {
    return const ExportFailed();
  }
}
