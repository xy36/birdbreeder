import 'dart:io';

import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/database/app_database.dart'
    show AppDatabase;
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fixtures/test_repositories.dart';

class _Documents extends PathProviderPlatform with MockPlatformInterfaceMixin {
  _Documents(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root;

  @override
  Future<String?> getTemporaryPath() async => root;
}

/// A backup of this version comes back as it was written (package 2.3):
/// the same Bestand, the live records and what lies in the trash.
void main() {
  late Directory documents;

  setUp(() async {
    documents = await Directory.systemTemp.createTemp('current_backup');
    PathProviderPlatform.instance = _Documents(documents.path);
    SharedPreferences.setMockInitialValues({});
    s1.registerSingleton(LoggingService());
  });

  tearDown(() async {
    await s1.reset();
    await documents.delete(recursive: true);
  });

  AppDatabase open() => AppDatabase.forTesting(
        NativeDatabase(File('${documents.path}/birdbreeder.sqlite')),
      );

  Future<Bird> addBird(TestRepositories repositories, String ring) async =>
      (await repositories.birds
              .create(Bird.create().copyWith(ringNumber: ring)))
          .asValue!
          .value;

  test('a backup of this version restores its Bestand and its trash', () async {
    var database = open();
    final repositories = TestRepositories(database);
    final kept = await addBird(repositories, 'DE-1');
    final trashed = await addBird(repositories, 'DE-2');
    await TrashService(database).trash(TrashKind.bird, trashed.id);
    final workspace = await WorkspaceService(database).id();
    await database.close();

    final backup = await BackupService.createExportBundle();
    final manifest = await BackupService.readManifest(backup);
    expect(manifest?.format, BackupService.currentFormatVersion);
    expect(manifest?.schemaVersion, AppDatabase.latestSchemaVersion);

    database = open();
    await database.customStatement('DELETE FROM birds');
    await database.close();

    await BackupService.validateBackup(backup);
    await BackupService.overwriteDatabase(backup);

    database = open();
    addTearDown(database.close);
    expect(await WorkspaceService(database).id(), workspace);
    final live = await TestRepositories(database).load();
    expect(live.birds.map((b) => b.id), [kept.id]);
    final entries = await TrashService(database).watch().first;
    expect(entries.map((e) => (e.kind, e.id)), [(TrashKind.bird, trashed.id)]);
  });
}
