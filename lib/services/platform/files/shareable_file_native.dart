import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Writes [bytes] as [name] to the temporary folder.
Future<XFile> createShareableFile(
  Uint8List bytes, {
  required String name,
  String? mimeType,
}) async {
  final directory = await getTemporaryDirectory();
  final file = File(p.join(directory.path, name));
  await file.writeAsBytes(bytes, flush: true);
  return XFile(file.path, name: name, mimeType: mimeType);
}
