import 'dart:io';

import 'package:archive/archive.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/database/app_database.dart'
    show AppDatabase;
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:drift/drift.dart' show Variable;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlite3/sqlite3.dart';

import '../fixtures/test_repositories.dart';

/// Backups written by the real code of earlier releases (B-19a).
///
/// `tool/legacy_backups/README.md` says how they were made. A user who
/// updates from such a release, or restores such a backup into this one,
/// must find every record again.
const Map<String, ({String file, int schema})> _backups = {
  'v1.13': (file: 'test/fixtures/backups/v1_13.bbb.zip', schema: 5),
  'v1.18': (file: 'test/fixtures/backups/v1_18.bbb.zip', schema: 8),
};

/// Tables that the app reads, with their row count in the backup.
const _tables = [
  'contacts',
  'species',
  'bird_colors',
  'cages',
  'finance_categories',
  'birds',
  'breeding_pairs',
  'broods',
  'eggs',
  'finances',
  'bird_images',
];

class _Documents extends PathProviderPlatform with MockPlatformInterfaceMixin {
  _Documents(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root;

  @override
  Future<String?> getTemporaryPath() async => root;
}

/// Row counts of the database inside [backup], read before any migration.
Map<String, int> _rowCounts(File backup, Directory work) {
  final archive = ZipDecoder().decodeBytes(backup.readAsBytesSync());
  final file = File('${work.path}/original.sqlite')
    ..writeAsBytesSync(
      archive.findFile('db/birdbreeder.sqlite')!.content as List<int>,
    );
  final database = sqlite3.open(file.path);
  try {
    final names = database
        .select("SELECT name FROM sqlite_master WHERE type = 'table'")
        .map((row) => row['name'] as String)
        .toSet();
    return {
      for (final table in [..._tables, 'health_records'])
        if (names.contains(table))
          table: database.select('SELECT COUNT(*) AS n FROM $table').first['n']
              as int,
      'user_version':
          database.select('PRAGMA user_version').first['user_version'] as int,
    };
  } finally {
    database.dispose();
  }
}

void main() {
  late Directory documents;

  setUp(() async {
    documents = await Directory.systemTemp.createTemp('legacy_backup');
    PathProviderPlatform.instance = _Documents(documents.path);
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() => documents.delete(recursive: true));

  for (final MapEntry(key: release, value: backup) in _backups.entries) {
    test('a backup from $release restores with every record', () async {
      final file = File(backup.file);
      final original = _rowCounts(file, documents);
      expect(original['user_version'], backup.schema);
      expect(original['birds'], greaterThan(0));

      await BackupService.validateBackup(file);
      await BackupService.overwriteDatabase(file);

      final database = AppDatabase.forTesting(
        NativeDatabase(File('${documents.path}/birdbreeder.sqlite')),
      );
      addTearDown(database.close);
      final resources = await TestRepositories(database).load();

      final loaded = {
        'contacts': resources.contacts.length,
        'species': resources.species.length,
        'bird_colors': resources.colors.length,
        'cages': resources.cages.length,
        'finance_categories': resources.financesCategories.length,
        'birds': resources.birds.length,
        'breeding_pairs': resources.breedingPairs.length,
        'broods': resources.broods.length,
        'eggs': resources.eggs.length,
        'finances': resources.finances.length,
        'bird_images': resources.birdImages.length,
        'health_records': resources.healthRecords.length,
      };
      for (final table in [..._tables, 'health_records']) {
        expect(loaded[table], original[table] ?? 0, reason: table);
      }

      final schema =
          await database.customSelect('PRAGMA user_version').getSingle();
      expect(schema.read<int>('user_version'), AppDatabase.latestSchemaVersion);

      final workspaces =
          await database.customSelect('SELECT id FROM workspaces').get();
      expect(workspaces, hasLength(1));
      final workspace = workspaces.single.read<String>('id');
      for (final table in _tables) {
        final misfiled = await database.customSelect(
          'SELECT COUNT(*) AS n FROM $table WHERE workspace_id IS NOT ? '
          'OR created IS NULL OR updated IS NULL OR deleted IS NOT NULL',
          variables: [Variable<String>(workspace)],
        ).getSingle();
        expect(misfiled.read<int>('n'), 0, reason: table);
      }

      expect(resources.contacts.appUser, isNotNull);
      expect(resources.birds.where((b) => b.isExternal), isEmpty);
      expect(
        resources.birds.where((b) => b.created == null || b.updated == null),
        isEmpty,
      );
      for (final image in resources.birdImages) {
        expect(await ImageStore.exists(image.hash), isTrue, reason: image.id);
      }
    });
  }

  test('the v1.13 records keep their values', () async {
    final file = File(_backups['v1.13']!.file);
    await BackupService.overwriteDatabase(file);
    final database = AppDatabase.forTesting(
      NativeDatabase(File('${documents.path}/birdbreeder.sqlite')),
    );
    addTearDown(database.close);
    final resources = await TestRepositories(database).load();
    Bird bird(String id) => resources.birds.firstWhere((b) => b.id == id);

    final young = bird('young');
    expect(young.ringNumber, 'DE-V113-young');
    expect(young.fatherId, 'father');
    expect(young.motherId, 'mother');
    expect(young.saleStatus, SaleStatus.sold);
    expect(young.finalPrice, 45);
    expect(young.soldToId, 'buyer');
    expect(young.hatchedAt, DateTime(2024, 4, 2));
    expect(bird('dead').diedAt, DateTime(2025, 3));
    expect(resources.contacts.appUser?.number, 'DE-V113');
    expect(resources.eggs.single.birdId, 'young');
    expect(resources.finances.single.amount, 45);
    expect(resources.birdImages.single.birdId, 'young');
  });
}
