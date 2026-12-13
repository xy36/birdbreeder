import 'package:birdbreeder/services/database/app_database.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated/schema.dart';
import 'generated/schema_v5.dart' as v5;
import 'generated/schema_v8.dart' as v8;

/// Verifies that the Drift schema migrations produce the expected schema and
/// keep existing data intact.
///
/// Baseline: v1 is the first tracked schema version. For each new schema
/// version add a `from N to N+1` case below — see the migration workflow doc
/// in `app_database.dart`.
void main() {
  late SchemaVerifier verifier;

  setUpAll(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  test('migrating from v1 yields the expected schema', () async {
    final connection = await verifier.startAt(1);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 1);
  });

  test('migrating from v1 to v2 yields the expected schema', () async {
    final connection = await verifier.startAt(1);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 2);
  });

  test('migrating from v2 to v3 yields the expected schema', () async {
    final connection = await verifier.startAt(2);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 3);
  });

  test('migrating from v3 to v4 yields the expected schema', () async {
    final connection = await verifier.startAt(3);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 4);
  });

  test('migrating from v4 to v5 yields the expected schema', () async {
    final connection = await verifier.startAt(4);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 5);
  });

  test('migrating from v5 to v6 yields the expected schema', () async {
    final connection = await verifier.startAt(5);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 6);
  });

  test('migrating from v6 to v7 yields the expected schema', () async {
    final connection = await verifier.startAt(6);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 7);
  });

  test('migrating from v7 to v8 yields the expected schema', () async {
    final connection = await verifier.startAt(7);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 8);
  });

  test('migrating from v8 to v9 yields the expected schema', () async {
    final connection = await verifier.startAt(8);
    final db = AppDatabase.forTesting(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 9);
  });

  test('birds from v5 keep their data and are not external in v9', () async {
    final schema = await verifier.schemaAt(5);
    final old = v5.DatabaseAtV5(schema.newConnection());
    await old.customStatement(
      "INSERT INTO birds (id, ringnumber) VALUES ('bird00000000001', "
      "'DE-123-24')",
    );
    await old.close();

    final db = AppDatabase.forTesting(schema.newConnection());
    addTearDown(db.close);
    await verifier.migrateAndValidate(db, 9);

    final bird = await db.select(db.birds).getSingle();
    expect(bird.ringnumber, 'DE-123-24');
    expect(bird.isExternal, isFalse);
    expect(bird.originBirdId, isNull);
  });

  test('a v8 pedigree survives v9 and takes the new origin fields', () async {
    final schema = await verifier.schemaAt(8);
    final old = v8.DatabaseAtV8(schema.newConnection());
    await old.customStatement(
      'INSERT INTO birds (id, ringnumber, father, mother) VALUES '
      "('child0000000001', 'DE-1-26', 'father000000001', 'mother000000001'), "
      "('father000000001', 'DE-2-25', NULL, NULL), "
      "('mother000000001', 'DE-3-25', NULL, NULL)",
    );
    await old.close();

    final db = AppDatabase.forTesting(schema.newConnection());
    addTearDown(db.close);
    await verifier.migrateAndValidate(db, 9);

    await (db.update(db.birds)..where((b) => b.id.equals('father000000001')))
        .write(
      const BirdsCompanion(
        isExternal: Value(true),
        originBirdId: Value('seller-father'),
        originWorkspaceId: Value('seller-workspace'),
        originBreeder: Value('Erika Muster'),
      ),
    );

    final birds = {
      for (final b in await db.select(db.birds).get()) b.id: b,
    };
    expect(birds['child0000000001']!.father, 'father000000001');
    expect(birds['child0000000001']!.mother, 'mother000000001');
    expect(birds['child0000000001']!.isExternal, isFalse);
    final father = birds['father000000001']!;
    expect(father.isExternal, isTrue);
    expect(father.originBirdId, 'seller-father');
    expect(father.originWorkspaceId, 'seller-workspace');
    expect(father.originBreeder, 'Erika Muster');
  });

  // Restoring a backup writes its raw SQLite file over the live database, so
  // the next launch opens a file that may be several versions behind. These
  // cover the multi-step jumps `stepByStep` then has to make in one go.
  for (final from in const [1, 2, 3, 4, 5, 6, 7]) {
    test('restoring a v$from backup migrates all the way to v9', () async {
      final connection = await verifier.startAt(from);
      final db = AppDatabase.forTesting(connection);
      addTearDown(db.close);

      await verifier.migrateAndValidate(db, 9);
    });
  }
}
