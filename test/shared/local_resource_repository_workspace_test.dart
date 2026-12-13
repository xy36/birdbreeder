import 'package:birdbreeder/mapper/local/local_species_mapper.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:birdbreeder/shared/repositories/local_resource_repository.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins how records join the local Bestand and how the trash mark hides
/// them (B-19, B-16b).
void main() {
  late local_db.AppDatabase db;
  late LocalResourceRepository<Species, local_db.SpeciesTableData> repository;

  setUp(() {
    db = local_db.AppDatabase.forTesting(NativeDatabase.memory());
    repository = LocalResourceRepository(
      database: db,
      tableName: 'species',
      loggingService: LoggingService(),
      fromJson: local_db.SpeciesTableData.fromJson,
      toJson: (d) => d.toJson(),
      fromDto: (dto) =>
          LocalSpeciesMapper().convert<local_db.SpeciesTableData, Species>(dto),
      toDto: (m) =>
          LocalSpeciesMapper().convert<Species, local_db.SpeciesTableData>(m),
      boolColumns: {'endangered', 'reportable'},
    );
  });
  tearDown(() => db.close());

  Future<Map<String, Object?>> rawRow(String id) async =>
      (await db.customSelect(
        'SELECT workspace_id, deleted FROM species WHERE id = ?',
        variables: [Variable<String>(id)],
      ).getSingle())
          .data;

  Future<Species> create(String name) async =>
      (await repository.create(Species.create(name: name))).asValue!.value;

  Future<void> markDeleted(String id) => db.customStatement(
        "UPDATE species SET deleted = '2026-12-13T00:00:00.000Z' WHERE id = ?",
        [id],
      );

  test('a new database has exactly one Bestand', () async {
    final id = await WorkspaceService(db).id();

    final rows = await db.customSelect('SELECT id FROM workspaces').get();
    expect(rows.map((r) => r.read<String>('id')), [id]);
    expect(await WorkspaceService(db).id(), id);
  });

  test('a new record joins the local Bestand', () async {
    final species = await create('Wellensittich');

    expect(
      (await rawRow(species.id))['workspace_id'],
      await WorkspaceService(db).id(),
    );
  });

  test('an update keeps the Bestand and the trash mark', () async {
    final species = await create('Wellensittich');
    final workspace = (await rawRow(species.id))['workspace_id'];

    await repository.update(species.id, species.copyWith(name: 'Kanarie'));

    expect(await rawRow(species.id), {
      'workspace_id': workspace,
      'deleted': null,
    });
  });

  test('records in the trash stay out of every read', () async {
    final kept = await create('Wellensittich');
    final trashed = await create('Kanarienvogel');
    final stream = repository.watchAll();

    await markDeleted(trashed.id);

    expect(
      (await repository.getAll()).asValue!.value.map((s) => s.id),
      [kept.id],
    );
    expect((await repository.getById(trashed.id)).isError, isTrue);
    expect(await repository.watchById(trashed.id).first, isNull);
    expect((await stream.first).map((s) => s.id), [kept.id]);
  });
}
