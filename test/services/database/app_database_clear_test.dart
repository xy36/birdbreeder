import 'package:birdbreeder/services/database/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('clearing leaves an empty Bestand under a new id', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    Future<List<Object?>> column(String sql) async => [
          for (final row in await database.customSelect(sql).get())
            row.data.values.first,
        ];

    final [before] = await column('SELECT id FROM workspaces');
    await database.customStatement("INSERT INTO birds (id) VALUES ('b')");
    // The sync adds its tables on its own, outside the schema.
    await database.customStatement('CREATE TABLE sync_state (value TEXT)');
    await database.customStatement("INSERT INTO sync_state VALUES ('cursor')");

    await database.clear();

    expect(await column('SELECT id FROM birds'), isEmpty);
    expect(await column('SELECT value FROM sync_state'), isEmpty);
    final [after] = await column('SELECT id FROM workspaces');
    expect(after, isNot(before));
  });
}
