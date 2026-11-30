import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/models/backup_manifest.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// Routes `getApplicationDocumentsDirectory` to a real temp dir for tests.
class _FakePathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  _FakePathProvider(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root;
}

void main() {
  late Directory tempDir;
  late Directory backups;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('snapshot_hashes_test');
    PathProviderPlatform.instance = _FakePathProvider(tempDir.path);
    backups = Directory(p.join(tempDir.path, 'backups'))..createSync();
  });

  tearDown(() async {
    if (tempDir.existsSync()) await tempDir.delete(recursive: true);
  });

  void writeSnapshot(String name, List<String> hashes) {
    final manifest = BackupManifest(
      format: BackupService.currentFormatVersion,
      createdAt: DateTime.utc(2026, 11, 30),
      hasImages: hashes.isNotEmpty,
      imageHashes: hashes,
      imageMode: hashes.isEmpty ? ImageMode.none : ImageMode.external,
    );
    final bytes = utf8.encode(jsonEncode(manifest.toJson()));
    final archive = Archive()
      ..addFile(ArchiveFile('manifest.json', bytes.length, bytes));
    File(p.join(backups.path, name))
        .writeAsBytesSync(ZipEncoder().encode(archive)!);
  }

  test('collects the image hashes of every kept snapshot', () async {
    writeSnapshot('birdbreeder-2026-11-29_10-00.bbb.zip', ['aaa', 'bbb']);
    writeSnapshot('birdbreeder-2026-11-30_10-00.bbb.zip', ['bbb', 'ccc']);

    expect(
      await BackupService.imageHashesInSnapshots(),
      {'aaa', 'bbb', 'ccc'},
    );
  });

  test('skips unreadable snapshots instead of failing', () async {
    writeSnapshot('birdbreeder-2026-11-30_10-00.bbb.zip', ['aaa']);
    File(p.join(backups.path, 'birdbreeder-2026-11-30_11-00.bbb.zip'))
        .writeAsStringSync('PK\u0003\u0004 not really a zip');

    expect(await BackupService.imageHashesInSnapshots(), {'aaa'});
  });
}
