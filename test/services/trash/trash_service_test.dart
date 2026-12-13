import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins the trash (B-16b): what goes in together comes back together, and
/// nothing stays longer than 30 days.
void main() {
  late AppDatabase db;
  late DateTime now;
  late TrashService trash;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    now = DateTime.utc(2026, 12, 13, 10);
    trash = TrashService(db, clock: () => now);
    await db.customStatement(
      "INSERT INTO birds (id, ringnumber) VALUES ('b1', 'DE-1'), "
      "('b2', 'DE-2'), ('b3', 'DE-3')",
    );
    await db.customStatement(
      "INSERT INTO bird_images (id, bird, hash) VALUES ('i1', 'b1', 'h1'), "
      "('i2', 'b1', 'h2'), ('i3', 'b2', 'h3')",
    );
    await db.customStatement(
      'INSERT INTO health_records (id, bird, kind, date) '
      "VALUES ('h1', 'b1', 'checkup', 0)",
    );
    await db.customStatement(
      'INSERT INTO breeding_pairs (id, father, mother, status) '
      "VALUES ('p1', 'b2', 'b3', 'active')",
    );
    await db.customStatement(
      "INSERT INTO broods (id, breeding_pair) VALUES ('r1', 'p1')",
    );
    await db.customStatement(
      'INSERT INTO eggs (id, brood, number, laid_at, bird_id) '
      "VALUES ('e1', 'r1', 1, 0, 'b1'), ('e2', 'r1', 2, 0, NULL)",
    );
    await db.customStatement(
      'INSERT INTO contacts (id, first_name, last_name) '
      "VALUES ('c1', 'Erika', 'Muster')",
    );
  });
  tearDown(() => db.close());

  Future<Set<String>> live(String table) async => {
        for (final row in await db
            .customSelect('SELECT id FROM $table WHERE deleted IS NULL')
            .get())
          row.read<String>('id'),
      };

  Future<Set<String>> all(String table) async => {
        for (final row in await db.customSelect('SELECT id FROM $table').get())
          row.read<String>('id'),
      };

  test('a deleted bird comes back with its photos and health records',
      () async {
    await trash.trash(TrashKind.bird, 'b1');

    expect(await live('birds'), {'b2', 'b3'});
    expect(await live('bird_images'), {'i3'});
    expect(await live('health_records'), isEmpty);

    now = now.add(const Duration(minutes: 5));
    await trash.restore(TrashKind.bird, 'b1');

    expect(await live('birds'), {'b1', 'b2', 'b3'});
    expect(await live('bird_images'), {'i1', 'i2', 'i3'});
    expect(await live('health_records'), {'h1'});
  });

  test('a photo deleted on its own earlier stays deleted', () async {
    await db.customStatement(
      "UPDATE bird_images SET deleted = '2026-12-01T00:00:00.000Z' "
      "WHERE id = 'i2'",
    );

    await trash.trash(TrashKind.bird, 'b1');
    await trash.restore(TrashKind.bird, 'b1');

    expect(await live('bird_images'), {'i1', 'i3'});
  });

  test('a deleted pair takes its broods and their eggs along', () async {
    await trash.trash(TrashKind.breedingPair, 'p1');

    expect(await live('breeding_pairs'), isEmpty);
    expect(await live('broods'), isEmpty);
    expect(await live('eggs'), isEmpty);

    await trash.restore(TrashKind.breedingPair, 'p1');

    expect(await live('broods'), {'r1'});
    expect(await live('eggs'), {'e1', 'e2'});
  });

  test('purging removes the record and what went with it for good', () async {
    await trash.trash(TrashKind.bird, 'b1');

    await trash.purge(TrashKind.bird, 'b1');

    expect(await all('birds'), {'b2', 'b3'});
    expect(await all('bird_images'), {'i3'});
    expect(await all('health_records'), isEmpty);
    final egg = await db
        .customSelect("SELECT bird_id FROM eggs WHERE id = 'e1'")
        .getSingle();
    expect(egg.read<String?>('bird_id'), isNull);
  });

  test('a record that is not in the trash is not purged', () async {
    await trash.purge(TrashKind.bird, 'b1');

    expect(await all('birds'), {'b1', 'b2', 'b3'});
  });

  test('entries older than 30 days are removed, younger ones stay', () async {
    await trash.trash(TrashKind.bird, 'b1');
    now = now.add(const Duration(days: 20));
    await trash.trash(TrashKind.contact, 'c1');

    now = now.add(const Duration(days: 11));
    final removed = await trash.purgeExpired();

    expect(removed, 4);
    expect(await all('birds'), {'b2', 'b3'});
    expect(await all('contacts'), {'c1'});
    final egg = await db
        .customSelect("SELECT bird_id FROM eggs WHERE id = 'e1'")
        .getSingle();
    expect(egg.read<String?>('bird_id'), isNull);
  });

  test('the trash lists its entries newest first', () async {
    await trash.trash(TrashKind.bird, 'b1');
    now = now.add(const Duration(minutes: 1));
    await trash.trash(TrashKind.contact, 'c1');
    now = now.add(const Duration(minutes: 1));
    await trash.trash(TrashKind.brood, 'r1');

    final entries = await trash.watch().first;

    expect(
      [for (final e in entries) (e.kind, e.name, e.dependents)],
      [
        (TrashKind.brood, 'DE-2 × DE-3', 2),
        (TrashKind.contact, 'Erika Muster', 0),
        (TrashKind.bird, 'DE-1', 3),
      ],
    );
    expect(entries.last.deletedAt, DateTime.utc(2026, 12, 13, 10));
  });

  test('the list follows a restore', () async {
    await trash.trash(TrashKind.contact, 'c1');
    final lists = trash.watch();
    expect(await lists.first, hasLength(1));

    await trash.restore(TrashKind.contact, 'c1');

    expect(await lists.first, isEmpty);
  });
}
