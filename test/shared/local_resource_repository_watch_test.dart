import 'package:async/async.dart';
import 'package:birdbreeder/mapper/local/local_species_mapper.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/shared/repositories/local_resource_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins the live streams of the repository: every write through any
/// repository on the same table must reach every watcher of that table.
void main() {
  late local_db.AppDatabase db;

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
      );

  setUp(() => db = local_db.AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  List<String?> names(List<Species> species) =>
      species.map((s) => s.name).toList();

  test('watchAll follows create, update and delete', () async {
    final repository = speciesRepo();
    final events = StreamQueue(repository.watchAll().map(names));
    addTearDown(events.cancel);

    expect(await events.next, isEmpty);

    final created =
        (await repository.create(Species.create(name: 'Wellensittich')))
            .asValue!
            .value;
    expect(await events.next, ['Wellensittich']);

    await repository.update(
      created.id,
      created.copyWith(name: 'Kanarienvogel'),
    );
    expect(await events.next, ['Kanarienvogel']);

    await repository.delete(created.id);
    expect(await events.next, isEmpty);
  });

  test('a write through another repository reaches the watcher', () async {
    final events = StreamQueue(speciesRepo().watchAll().map(names));
    addTearDown(events.cancel);
    expect(await events.next, isEmpty);

    await speciesRepo().create(Species.create(name: 'Zebrafink'));

    expect(await events.next, ['Zebrafink']);
  });

  test('watchById emits the record, its change, then null', () async {
    final repository = speciesRepo();
    final created =
        (await repository.create(Species.create(name: 'Gouldamadine')))
            .asValue!
            .value;
    final events =
        StreamQueue(repository.watchById(created.id).map((s) => s?.name));
    addTearDown(events.cancel);

    expect(await events.next, 'Gouldamadine');

    await repository.update(
      created.id,
      created.copyWith(name: 'Gouldamadine-Mutation'),
    );
    expect(await events.next, 'Gouldamadine-Mutation');

    await repository.delete(created.id);
    expect(await events.next, isNull);
  });

  test('watchById emits null for an unknown id', () async {
    expect(await speciesRepo().watchById('missing').first, isNull);
  });
}
