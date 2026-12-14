import 'package:birdbreeder/mapper/local/local_species_mapper.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:birdbreeder/shared/repositories/local_resource_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_sync_server.dart';

/// Pins what local writes hand to the sync: only the fields they change, so
/// two devices editing different fields of one record both keep their edit
/// (B-16), and nothing at all while the device does not sync.
void main() {
  late local_db.AppDatabase db;
  late SyncTracker tracker;
  late SyncEngine engine;
  late List<SyncChange> tracked;

  LocalResourceRepository<Species, local_db.SpeciesTableData> species() =>
      LocalResourceRepository(
        database: db,
        tableName: 'species',
        loggingService: LoggingService(),
        fromJson: local_db.SpeciesTableData.fromJson,
        toJson: (d) => d.toJson(),
        fromDto: (dto) => LocalSpeciesMapper()
            .convert<local_db.SpeciesTableData, Species>(dto),
        toDto: (m) =>
            LocalSpeciesMapper().convert<Species, local_db.SpeciesTableData>(m),
        boolColumns: {'endangered', 'reportable'},
        tracker: tracker,
      );

  setUp(() async {
    db = local_db.AppDatabase.forTesting(NativeDatabase.memory());
    tracker = SyncTracker(db);
    tracked = [];
    engine = SyncEngine(
      db: db,
      transport: FakeSyncServer(),
      workspaceId: 'w1',
      deviceId: 'a',
      onTrack: tracked.add,
    );
    await engine.open();
  });
  tearDown(() async {
    await tracker.dispose();
    await db.close();
  });

  test('writes stay local while no engine is set', () async {
    await species().create(Species.create(name: 'Kanarie'));

    expect(tracked, isEmpty);
    expect(await engine.pending(), 0);
  });

  test('a new record is tracked with all its fields', () async {
    tracker.engine = engine;
    final created = (await species().create(Species.create(name: 'Kanarie')))
        .asValue!
        .value;

    expect(tracked.single.table, 'species');
    expect(tracked.single.id, created.id);
    expect(tracked.single.fields, containsPair('name', 'Kanarie'));
    expect(tracked.single.fields.keys, contains('created'));
    expect(await engine.pending(), 1);
  });

  test('an edit tracks only the fields it changed', () async {
    tracker.engine = engine;
    final created = (await species().create(Species.create(name: 'Kanarie')))
        .asValue!
        .value;
    tracked.clear();

    await species().update(created.id, created.copyWith(name: 'Kanarienvogel'));

    expect(tracked.single.fields.keys, unorderedEquals(['name', 'updated']));
    expect(tracked.single.fields['name'], 'Kanarienvogel');
  });

  test('deleting tracks the trash mark', () async {
    tracker.engine = engine;
    final created = (await species().create(Species.create(name: 'Kanarie')))
        .asValue!
        .value;
    tracked.clear();

    await species().delete(created.id);

    expect(tracked.single.fields.keys, unorderedEquals(['deleted', 'updated']));
  });

  test('every recorded write announces itself', () async {
    tracker.engine = engine;
    final changes = <void>[];
    final subscription = tracker.changes.listen(changes.add);

    await species().create(Species.create(name: 'Kanarie'));
    await pumpEventQueue();

    expect(changes, hasLength(1));
    await subscription.cancel();
  });

  test('trash and restore track the whole cascade', () async {
    await db.customStatement(
      "INSERT INTO birds (id, ringnumber) VALUES ('b1', 'DE-1')",
    );
    await db.customStatement(
      "INSERT INTO bird_images (id, bird, hash) VALUES ('i1', 'b1', 'h1')",
    );
    final trash = TrashService(db, tracker: tracker);
    tracker.engine = engine;

    await trash.trash(TrashKind.bird, 'b1');
    expect(
      {for (final c in tracked) '${c.table}/${c.id}'},
      {'birds/b1', 'bird_images/i1'},
    );
    expect(tracked.first.fields.keys, unorderedEquals(['deleted', 'updated']));

    tracked.clear();
    await trash.restore(TrashKind.bird, 'b1');
    expect(
      {for (final c in tracked) '${c.table}/${c.id}'},
      {'birds/b1', 'bird_images/i1'},
    );
    expect(tracked.first.fields['deleted'], isNull);
  });

  test('changedFields lists only differing columns', () {
    expect(changedFields({'a': 1, 'b': 2}, {'a': 1, 'b': 3}), {'b': 3});
    expect(changedFields(null, {'a': 1}), {'a': 1});
  });
}
