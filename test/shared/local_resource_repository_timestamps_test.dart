import 'package:birdbreeder/mapper/local/local_species_mapper.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/shared/repositories/local_resource_repository.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins how the repository stamps records: ids, `created` and `updated` are
/// the base the sync resolves conflicts on (B-63).
void main() {
  late local_db.AppDatabase db;
  late DateTime now;

  LocalResourceRepository<Species, local_db.SpeciesTableData> speciesRepo() =>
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
        clock: () => now,
      );

  Future<Map<String, Object?>> rawRow(String id) async =>
      (await db.customSelect(
        'SELECT created, updated FROM species WHERE id = ?',
        variables: [Variable<String>(id)],
      ).getSingle())
          .data;

  Future<Species> create(Species species) async =>
      (await speciesRepo().create(species)).asValue!.value;

  setUp(() {
    db = local_db.AppDatabase.forTesting(NativeDatabase.memory());
    now = DateTime.utc(2026, 3, 4, 5, 6, 7, 891, 234);
  });
  tearDown(() => db.close());

  group('create', () {
    test('stamps created and updated as UTC ISO text in milliseconds',
        () async {
      final species = await create(Species.create(name: 'Wellensittich'));

      expect(await rawRow(species.id), {
        'created': '2026-03-04T05:06:07.891Z',
        'updated': '2026-03-04T05:06:07.891Z',
      });
      expect(species.created, DateTime.utc(2026, 3, 4, 5, 6, 7, 891));
      expect(species.updated, species.created);
    });

    test('keeps a given created and stamps updated with now', () async {
      final species = await create(
        Species.create(name: 'Importiert')
            .copyWith(created: DateTime.utc(2020, 1, 2, 3, 4, 5, 6, 7)),
      );

      expect(await rawRow(species.id), {
        'created': '2020-01-02T03:04:05.006Z',
        'updated': '2026-03-04T05:06:07.891Z',
      });
    });

    test('gives new records a UUIDv7', () async {
      final species = await create(Species.create(name: 'Neu'));

      expect(
        species.id,
        matches(
          RegExp(
            '^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-'
            r'[0-9a-f]{12}$',
          ),
        ),
      );
    });

    test('keeps a given id, like the 15-character legacy ones', () async {
      final species = await create(
        Species.create(name: 'Alt').copyWith(id: 'abcdefghij12345'),
      );

      expect(species.id, 'abcdefghij12345');
    });
  });

  group('update', () {
    test('stamps updated and never touches created', () async {
      final species = await create(Species.create(name: 'Wellensittich'));
      now = DateTime.utc(2026, 3, 5, 8, 9, 10, 111);

      final updated = (await speciesRepo().update(
        species.id,
        species.copyWith(name: 'Kanarienvogel', created: null),
      ))
          .asValue!
          .value;

      expect(await rawRow(species.id), {
        'created': '2026-03-04T05:06:07.891Z',
        'updated': '2026-03-05T08:09:10.111Z',
      });
      expect(updated.name, 'Kanarienvogel');
      expect(updated.created, species.created);
    });

    test('fills a missing created of an old record with the update time',
        () async {
      await db.customInsert(
        "INSERT INTO species (id, name) VALUES ('legacy000000001', 'Alt')",
      );
      final legacy =
          (await speciesRepo().getById('legacy000000001')).asValue!.value;

      await speciesRepo().update(legacy.id, legacy.copyWith(name: 'Neu'));

      expect(await rawRow(legacy.id), {
        'created': '2026-03-04T05:06:07.891Z',
        'updated': '2026-03-04T05:06:07.891Z',
      });
    });
  });
}
