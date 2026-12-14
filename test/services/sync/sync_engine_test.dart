import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_sync_server.dart';
import 'sync_device.dart';

const _ws = '0190a000-0000-7000-8000-000000000001';

void main() {
  late FakeSyncServer server;
  late SyncDevice a;
  late SyncDevice b;

  setUp(() async {
    server = FakeSyncServer();
    a = await SyncDevice.open(name: 'a', workspaceId: _ws, transport: server);
    b = await SyncDevice.open(name: 'b', workspaceId: _ws, transport: server);
  });

  tearDown(() async {
    await a.db.close();
    await b.db.close();
  });

  test('a bird created on one device arrives on the other', () async {
    await a.writeBird('bird-1', {
      'ringnumber': 'DE 1',
      'hatched_at': DateTime.utc(2025, 5, 6).millisecondsSinceEpoch,
      'is_external': 0,
    });
    await a.engine.sync();
    expect(await a.engine.pending(), 0);
    expect(await b.engine.sync(), 1);

    final bird = await b.bird('bird-1');
    expect(bird?['ringnumber'], 'DE 1');
    expect(
      bird?['hatched_at'],
      DateTime.utc(2025, 5, 6).millisecondsSinceEpoch,
    );
    expect(bird?['workspace_id'], _ws);
  });

  test('offline edits of different fields both survive', () async {
    await a.writeBird('bird-1', {'ringnumber': 'DE 1', 'cage': 'c1'});
    await a.engine.sync();
    await b.engine.sync();

    a.tick();
    await a.writeBird('bird-1', {'ringnumber': 'DE 2'});
    b.tick();
    await b.writeBird('bird-1', {'cage': 'c2'});
    await a.engine.sync();
    await b.engine.sync();
    await a.engine.sync();

    for (final device in [a, b]) {
      final bird = await device.bird('bird-1');
      expect(bird?['ringnumber'], 'DE 2');
      expect(bird?['cage'], 'c2');
    }
  });

  test('the later edit of the same field wins on every device', () async {
    await a.writeBird('bird-1', {'notes': 'first'});
    await a.engine.sync();
    await b.engine.sync();

    b.tick(const Duration(seconds: 5));
    await b.writeBird('bird-1', {'notes': 'later'});
    a.tick();
    await a.writeBird('bird-1', {'notes': 'earlier'});
    await b.engine.sync();
    await a.engine.sync();
    await b.engine.sync();

    expect((await a.bird('bird-1'))?['notes'], 'later');
    expect((await b.bird('bird-1'))?['notes'], 'later');
  });

  test('a pull keeps a newer local edit that is still waiting', () async {
    await a.writeBird('bird-1', {'notes': 'first'});
    await a.engine.sync();
    await b.engine.sync();

    b.tick();
    await b.writeBird('bird-1', {'notes': 'older'});
    await b.engine.push();
    a.tick(const Duration(seconds: 5));
    await a.writeBird('bird-1', {'notes': 'newer, not sent'});
    await a.engine.pull();

    expect((await a.bird('bird-1'))?['notes'], 'newer, not sent');
    expect(await a.engine.pending(), 1);
  });

  test('moving to the trash and restoring reach the other device', () async {
    await a.writeBird('bird-1', {'ringnumber': 'DE 1'});
    await a.engine.sync();
    await b.engine.sync();

    a.tick();
    await a.writeBird('bird-1', {'deleted': '2026-01-01T00:00:00.001Z'});
    await a.engine.sync();
    await b.engine.sync();
    expect((await b.bird('bird-1'))?['deleted'], '2026-01-01T00:00:00.001Z');

    a.tick();
    await a.writeBird('bird-1', {'deleted': null});
    await a.engine.sync();
    await b.engine.sync();
    expect((await b.bird('bird-1'))?['deleted'], isNull);
  });

  test('a pull wakes the watchers of the table (K3)', () async {
    final seen = <int>[];
    final subscription =
        b.db.select(b.db.birds).watch().listen((rows) => seen.add(rows.length));
    await pumpEventQueue();

    await a.writeBird('bird-1', {'ringnumber': 'DE 1'});
    await a.engine.sync();
    await b.engine.sync();
    await pumpEventQueue();

    expect(seen.last, 1);
    await subscription.cancel();
  });

  test('a device skips its own changes when they come back', () async {
    await a.writeBird('bird-1', {'ringnumber': 'DE 1'});
    expect(await a.engine.sync(), 0);
  });

  test('pull pages through many rows', () async {
    for (var i = 0; i < 5; i++) {
      await a.writeBird('bird-$i', {'ringnumber': 'DE $i'});
    }
    await a.engine.push();
    expect(await b.engine.pull(pageSize: 2), 5);
    expect(await b.rows('birds'), hasLength(5));
  });

  test('the outbox goes out in batches', () async {
    for (var i = 0; i < SyncEngine.pushBatch + 3; i++) {
      await a.writeBird('bird-$i', {'ringnumber': 'DE $i'});
    }
    await a.engine.push();
    expect(await a.engine.pending(), 0);
    expect(server.rows(_ws, 'birds'), hasLength(SyncEngine.pushBatch + 3));
  });

  test('the clock resumes after a restart', () async {
    a.tick(const Duration(days: 1));
    await a.writeBird('bird-1', {'notes': 'tomorrow'});
    await a.engine.sync();

    final reopened = SyncEngine(
      db: a.db,
      transport: server,
      workspaceId: _ws,
      deviceId: 'a',
      clock: () => DateTime.utc(2026),
    );
    await reopened.open();
    await reopened.track('birds', 'bird-1', {'notes': 'after restart'});
    await reopened.push();
    await b.engine.sync();

    expect((await b.bird('bird-1'))?['notes'], 'after restart');
  });

  test('a row of any synced table may arrive before its required fields',
      () async {
    // Another device pushed only the notes so far (B-15b).
    await server.push(_ws, [
      for (final table in syncTables)
        (
          table: table,
          id: '$table-1',
          fields: {'updated': '2026-12-14T10:00:00.000Z'},
          stamps: {'updated': '001765706400000:00000:z'},
        ),
    ]);

    expect(await b.engine.sync(), syncTables.length);
    for (final table in syncTables) {
      expect(await b.rows(table), contains('$table-1'), reason: table);
    }
    final bird = (await b.rows('birds'))['birds-1']!;
    expect(bird['sex'], 'unknown');
    expect(bird['sale_status'], 'notForSale');
    expect(
      (await b.rows('health_records'))['health_records-1']!['kind'],
      'care',
    );
  });
}
