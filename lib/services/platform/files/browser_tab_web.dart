import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

/// Opens the bytes from [build] as [mimeType] in a new tab, e.g. a PDF in
/// the browser's own viewer.
///
/// The tab opens before [build] runs: a browser lets a page open a tab only
/// right after a tap, and building can take longer than that. Should the
/// browser block the tab anyway, the bytes open in a second try once ready.
Future<void> openInNewTab(
  Future<Uint8List> Function() build, {
  required String mimeType,
}) async {
  final tab = web.window.open('', '_blank');
  final Uint8List bytes;
  try {
    bytes = await build();
  } on Object {
    tab?.close();
    rethrow;
  }
  final blob = web.Blob(
    [bytes.toJS].toJS,
    web.BlobPropertyBag(type: mimeType),
  );
  final url = web.URL.createObjectURL(blob);
  if (tab == null) {
    web.window.open(url, '_blank');
  } else {
    tab.location.href = url;
  }
}
