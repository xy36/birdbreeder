import 'dart:typed_data';

/// Native apps have no browser tab to open.
Future<void> openInNewTab(
  Future<Uint8List> Function() build, {
  required String mimeType,
}) =>
    throw UnsupportedError('Tabs exist only in the browser.');
