import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_cleanup.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:drift/drift.dart' show Variable, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_sync_server.dart';
import 'sync_device.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late SyncCleanup cleanup;
  final now = DateTime.utc(2026, 12, 14, 12);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    cleanup = SyncCleanup(db, clock: () => now);
  });
  tearDown(() => db.close());

  Future<void> sql(String statement) => db.customStatement(statement);

  /// Inserts a row with every required column filled.
  Future<void> insert(String table, Map<String, Object?> values) async {
    final info = db.allTables.firstWhere((t) => t.actualTableName == table);
    final row = {...requiredDefaults(info), ...values};
    final columns = row.keys.toList();
    await db.customInsert(
      'INSERT INTO $table (${columns.join(', ')}) '
      'VALUES (${List.filled(columns.length, '?').join(', ')})',
      variables: [for (final c in columns) Variable(row[c])],
    );
  }

  Future<String?> value(String table, String id, String column) async =>
      (await db
              .customSelect("SELECT $column FROM $table WHERE id = '$id'")
              .getSingle())
          .data[column]
          ?.toString();

  group('orphans (B-16a)', () {
    test('entries of a trashed bird follow it with its mark', () async {
      await sql('INSERT INTO birds (id, deleted) VALUES '
          "('b1', '2026-12-10T08:00:00.000Z')");
      await insert('health_records', {'id': 'h1', 'bird': 'b1'});
      await insert(
        'bird_images',
        {'id': 'i1', 'bird': 'b1', 'hash': 'x', 'position': 0},
      );

      expect(await cleanup.cleanOrphans(), 2);
      expect(
        await value('health_records', 'h1', 'deleted'),
        '2026-12-10T08:00:00.000Z',
      );
      expect(
        await value('bird_images', 'i1', 'deleted'),
        '2026-12-10T08:00:00.000Z',
      );

      await TrashService(db).restore(TrashKind.bird, 'b1');
      expect(
        await value('health_records', 'h1', 'deleted'),
        isNull,
        reason: 'restoring the bird brings the late entry back too',
      );
    });

    test('broods and eggs of a trashed pair follow it', () async {
      await insert(
        'breeding_pairs',
        {'id': 'p1', 'deleted': '2026-12-10T08:00:00.000Z'},
      );
      await insert('broods', {'id': 'r1', 'breeding_pair': 'p1'});
      await insert('eggs', {'id': 'e1', 'brood': 'r1'});

      await cleanup.cleanOrphans();
      expect(await value('broods', 'r1', 'deleted'), isNotNull);
      expect(await value('eggs', 'e1', 'deleted'), isNotNull);
      expect(await cleanup.cleanOrphans(), 0, reason: 'nothing left to do');
    });
  });

  test('only the most recently changed own contact keeps the mark (B-27)',
      () async {
    await sql('INSERT INTO contacts (id, is_app_user, updated) VALUES '
        "('old', 1, '2026-12-01T00:00:00.000Z'), "
        "('new', 1, '2026-12-02T00:00:00.000Z'), "
        "('other', 0, NULL)");

    expect(await cleanup.keepOneOwnContact(), 1);
    expect(await value('contacts', 'new', 'is_app_user'), '1');
    expect(await value('contacts', 'old', 'is_app_user'), '0');
    expect(await cleanup.keepOneOwnContact(), 0);
  });

  group('duplicates (B-16c)', () {
    test('finds birds, contacts, species and colours twice', () async {
      await sql('INSERT INTO birds (id, ringnumber, species, created) VALUES '
          "('a', 'DE-1', 's1', '2026-01-01'), ('b', ' de-1 ', 's1', '2026-02-01'), "
          "('c', 'DE-1', 's2', '2026-01-01'), ('d', 'DE-2', 's1', NULL)");
      await sql('INSERT INTO birds (id, ringnumber, species, is_external) '
          "VALUES ('x', 'DE-2', 's1', 1)");
      await sql('INSERT INTO contacts (id, first_name, last_name, number) '
          "VALUES ('k1', 'Anna', 'Muster', NULL), "
          "('k2', 'anna', 'muster ', NULL), "
          "('k3', 'Ben', 'A', 'Z-9'), ('k4', 'Benjamin', 'A', 'z-9')");
      await sql('INSERT INTO species (id, name) VALUES '
          "('s1', 'Wellensittich'), ('s2', 'wellensittich')");
      await sql('INSERT INTO bird_colors (id, name) VALUES '
          "('f1', 'Grün'), ('f2', 'Blau')");

      final groups = await cleanup.duplicates();
      String ids(DuplicateKind kind) => groups
          .where((g) => g.kind == kind)
          .map((g) => g.entries.map((e) => e.id).join(','))
          .join(' ');

      expect(
        ids(DuplicateKind.bird),
        'a,b',
        reason: 'other species and external ancestors do not count',
      );
      expect(ids(DuplicateKind.contact), contains('k1,k2'));
      expect(ids(DuplicateKind.contact), contains('k3,k4'));
      expect(ids(DuplicateKind.species), 's1,s2');
      expect(ids(DuplicateKind.color), isEmpty);
    });

    test('merging a bird points every reference at the kept one', () async {
      await sql('INSERT INTO birds (id, ringnumber) VALUES '
          "('keep', 'DE-1'), ('dup', 'DE-1')");
      await sql('INSERT INTO birds (id, father, mother) VALUES '
          "('child', 'dup', 'other')");
      await insert('breeding_pairs', {'id': 'p', 'father': 'dup'});
      await insert('eggs', {'id': 'e', 'bird_id': 'dup'});
      await insert(
        'bird_images',
        {'id': 'i', 'bird': 'dup', 'hash': 'x', 'position': 0},
      );
      await insert('health_records', {'id': 'h', 'bird': 'dup'});
      await insert('finances', {'id': 'f', 'bird': 'dup'});

      await cleanup.merge(DuplicateKind.bird, keep: 'keep', others: ['dup']);

      expect(await value('birds', 'child', 'father'), 'keep');
      expect(await value('birds', 'child', 'mother'), 'other');
      expect(await value('breeding_pairs', 'p', 'father'), 'keep');
      expect(await value('eggs', 'e', 'bird_id'), 'keep');
      expect(await value('bird_images', 'i', 'bird'), 'keep');
      expect(await value('health_records', 'h', 'bird'), 'keep');
      expect(await value('finances', 'f', 'bird'), 'keep');
      expect(await value('birds', 'dup', 'deleted'), isNotNull);
      expect(await value('birds', 'keep', 'deleted'), isNull);
      expect(await cleanup.duplicates(), isEmpty);
    });

    test('merging away the own contact passes the mark on', () async {
      await sql('INSERT INTO contacts (id, first_name, is_app_user) VALUES '
          "('keep', 'Anna', 0), ('dup', 'Anna', 1)");
      await sql('INSERT INTO birds (id, owner, breeder, bought_from, sold_to) '
          "VALUES ('b', 'dup', 'dup', 'dup', 'dup')");

      await cleanup.merge(DuplicateKind.contact, keep: 'keep', others: ['dup']);

      for (final column in ['owner', 'breeder', 'bought_from', 'sold_to']) {
        expect(await value('birds', 'b', column), 'keep', reason: column);
      }
      expect(await value('contacts', 'keep', 'is_app_user'), '1');
    });

    test('merging species and colours moves birds and eggs', () async {
      await sql('INSERT INTO birds (id, species, color) VALUES '
          "('b', 's2', 'f2')");
      await insert('eggs', {'id': 'e', 'species': 's2', 'color': 'f2'});

      await cleanup.merge(DuplicateKind.species, keep: 's1', others: ['s2']);
      await cleanup.merge(DuplicateKind.color, keep: 'f1', others: ['f2']);

      expect(await value('birds', 'b', 'species'), 's1');
      expect(await value('eggs', 'e', 'species'), 's1');
      expect(await value('birds', 'b', 'color'), 'f1');
      expect(await value('eggs', 'e', 'color'), 'f1');
    });
  });

  group('two devices', () {
    late FakeSyncServer server;
    late List<AppDatabase> open;

    setUp(() {
      server = FakeSyncServer();
      open = [];
    });
    tearDown(() async {
      for (final database in open) {
        await database.close();
      }
    });

    Future<(SyncDevice, SyncCleanup)> device(String name) async {
      final d = await SyncDevice.open(
        name: name,
        workspaceId: 'w',
        transport: server,
      );
      open.add(d.db);
      final tracker = SyncTracker(d.db)..engine = d.engine;
      return (d, SyncCleanup(d.db, tracker: tracker, clock: () => now));
    }

    Future<void> round(SyncDevice d, SyncCleanup c) async {
      await d.engine.push();
      await d.engine.pull();
      await c.run();
      await d.engine.push();
    }

    test('a late entry of a bird deleted elsewhere ends up deleted on both',
        () async {
      final (phone, phoneCleanup) = await device('phone');
      final (tablet, tabletCleanup) = await device('tablet');
      await phone.writeBird('b1', {'ringnumber': 'DE-1'});
      await round(phone, phoneCleanup);
      await round(tablet, tabletCleanup);

      // Offline: the phone trashes the bird, the tablet weighs it.
      phone.tick();
      await phone.writeBird('b1', {'deleted': '2026-12-10T08:00:00.000Z'});
      tablet.tick();
      await tablet.write('health_records', 'h1', {
        'bird': 'b1',
        'kind': 'weight',
        'date': DateTime.utc(2026, 12, 11, 8).millisecondsSinceEpoch,
      });

      await round(phone, phoneCleanup);
      await round(tablet, tabletCleanup);
      await round(phone, phoneCleanup);

      for (final d in [phone, tablet]) {
        expect(
          (await d.rows('health_records'))['h1']?['deleted'],
          '2026-12-10T08:00:00.000Z',
        );
      }
      expect(
        await phone.rows('health_records'),
        await tablet.rows('health_records'),
      );
    });

    test('a merge on one device reaches the other', () async {
      final (phone, phoneCleanup) = await device('phone');
      final (tablet, tabletCleanup) = await device('tablet');
      // Offline, both devices create the same bird; the tablet links a child.
      await phone.writeBird('p', {'ringnumber': 'DE-1'});
      await tablet.writeBird('t', {'ringnumber': 'DE-1'});
      await tablet.writeBird('child', {'father': 't'});
      await round(phone, phoneCleanup);
      await round(tablet, tabletCleanup);
      await round(phone, phoneCleanup);

      final groups = await phoneCleanup.duplicates();
      expect(
        groups.single.entries.map((e) => e.id),
        unorderedEquals(['p', 't']),
      );
      await phoneCleanup.merge(DuplicateKind.bird, keep: 'p', others: ['t']);
      await round(phone, phoneCleanup);
      await round(tablet, tabletCleanup);

      expect((await tablet.bird('child'))?['father'], 'p');
      expect((await tablet.bird('t'))?['deleted'], isNotNull);
      expect(await tabletCleanup.duplicates(), isEmpty);
      expect(await phone.rows('birds'), await tablet.rows('birds'));
    });
  });
}
