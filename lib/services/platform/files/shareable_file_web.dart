import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

/// Keeps [bytes] in memory under [name]; the browser has no temporary folder.
Future<XFile> createShareableFile(
  Uint8List bytes, {
  required String name,
  String? mimeType,
}) async =>
    XFile.fromData(bytes, name: name, mimeType: mimeType);
