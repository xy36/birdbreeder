import 'dart:io';

import 'package:path/path.dart' as p;

extension FileExtensions on File {
  /// The backup's file name as shown in lists, see [backupDisplayName].
  String get displayName => backupDisplayName(p.basename(path));

  String get sizeString {
    final bytes = lengthSync();
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}

/// A backup file name without the app prefix and extension, so a local and a
/// cloud copy of the same snapshot read alike: `2026-11-30_14-06`.
String backupDisplayName(String fileName) {
  final name = fileName.replaceFirst('birdbreeder-', '');
  for (final ext in const ['.bbb.zip', '.sqlite', '.db', '.zip']) {
    if (name.toLowerCase().endsWith(ext)) {
      return name.substring(0, name.length - ext.length);
    }
  }
  return name;
}
