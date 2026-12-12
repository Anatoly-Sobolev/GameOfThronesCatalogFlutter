import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'export_result.dart';

Future<ExportResult> exportJson(String filename, String contents) async {
  try {
    final blob = web.Blob(
      [contents.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
    );
    final url = web.URL.createObjectURL(blob);
    try {
      final anchor = web.HTMLAnchorElement()
        ..href = url
        ..download = filename;
      anchor.click();
    } finally {
      Timer(const Duration(seconds: 1), () => web.URL.revokeObjectURL(url));
    }
    return const FileDownloaded();
  } catch (_) {
    return const ExportFailed();
  }
}
