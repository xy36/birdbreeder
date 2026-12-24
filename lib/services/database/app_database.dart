import 'package:birdbreeder/services/database/schema_versions.dart';
import 'package:birdbreeder/services/platform/database/database_connection.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

part 'app_database.g.dart';

// ──────────────────────────────────────────
// Table definitions
// ──────────────────────────────────────────

class Birds extends Table {
  TextColumn get id => text()();
  TextColumn get ringnumber => text().nullable()();
  TextColumn get species => text().nullable()();
  TextColumn get color => text().nullable()();
  TextColumn get sex => text().withDefault(const Constant('unknown'))();
  TextColumn get father => text().nullable()();
  TextColumn get mother => text().nullable()();
  TextColumn get cage => text().nullable()();
  TextColumn get brood => text().nullable()();
  DateTimeColumn get laidAt => dateTime().nullable()();
  DateTimeColumn get hatchedAt => dateTime().nullable()();
  DateTimeColumn get fledgedAt => dateTime().nullable()();
  DateTimeColumn get bornAt => dateTime().nullable()();
  DateTimeColumn get diedAt => dateTime().nullable()();
  TextColumn get deathCause => text().nullable()();
  TextColumn get saleStatus =>
      text().withDefault(const Constant('notForSale'))();
  DateTimeColumn get listedAt => dateTime().nullable()();
  DateTimeColumn get soldAt => dateTime().nullable()();
  RealColumn get askingPrice => real().nullable()();
  RealColumn get finalPrice => real().nullable()();
  DateTimeColumn get boughtAt => dateTime().nullable()();
  RealColumn get boughtPrice => real().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get boughtFrom => text().nullable()();
  TextColumn get soldTo => text().nullable()();
  TextColumn get owner => text().nullable()();
  TextColumn get breeder => text().nullable()();
  BoolColumn get unknownLifecycle => boolean().nullable()();
  TextColumn get originBirdId => text().nullable()();
  TextColumn get originWorkspaceId => text().nullable()();
  TextColumn get originBreeder => text().nullable()();
  BoolColumn get isExternal => boolean().withDefault(const Constant(false))();
  TextColumn get user => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class BreedingPairs extends Table {
  TextColumn get id => text()();
  TextColumn get father => text()();
  TextColumn get mother => text()();
  TextColumn get status => text()();
  TextColumn get cage => text().nullable()();
  DateTimeColumn get start => dateTime().nullable()();
  DateTimeColumn get end => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get user => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Broods extends Table {
  TextColumn get id => text()();
  TextColumn get breedingPair => text().nullable()();
  TextColumn get cage => text().nullable()();
  DateTimeColumn get start => dateTime().nullable()();
  DateTimeColumn get end => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get user => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Eggs extends Table {
  TextColumn get id => text()();
  TextColumn get brood => text()();
  IntColumn get number => integer()();
  DateTimeColumn get laidAt => dateTime()();
  DateTimeColumn get hatchedAt => dateTime().nullable()();
  DateTimeColumn get fertilizedAt => dateTime().nullable()();
  DateTimeColumn get unfertilizedAt => dateTime().nullable()();
  DateTimeColumn get fledgedAt => dateTime().nullable()();
  DateTimeColumn get diedAt => dateTime().nullable()();
  TextColumn get status => text().withDefault(const Constant('laid'))();
  TextColumn get ringnumber => text().nullable()();
  TextColumn get color => text().nullable()();
  TextColumn get cage => text().nullable()();
  TextColumn get species => text().nullable()();
  TextColumn get birdId => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Photos attached to a bird. `hash` is the content hash of the blob stored in
/// the local ImageStore; `position` orders images within a bird.
class BirdImages extends Table {
  TextColumn get id => text()();
  TextColumn get bird => text()();
  TextColumn get hash => text()();
  IntColumn get position => integer().withDefault(const Constant(0))();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Reusable letterheads for exported PDFs.
///
/// `logoHash` points at a blob in the local ImageStore, exactly like
/// [BirdImages.hash] — which is why `ImageReferenceResolver` has to count this
/// column too, or the garbage collector would reclaim a logo nobody else
/// references.
@DataClassName('PdfHeaderProfileRow')
class PdfHeaderProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  TextColumn get layout => text().withDefault(const Constant('logoLeft'))();
  TextColumn get logoHash => text().nullable()();
  TextColumn get logoSize => text().withDefault(const Constant('medium'))();
  TextColumn get titleTemplate => text().nullable()();
  TextColumn get subtitleTemplate => text().nullable()();
  BoolColumn get showAddressBlock =>
      boolean().withDefault(const Constant(true))();
  TextColumn get addressOverride => text().nullable()();
  BoolColumn get showDate => boolean().withDefault(const Constant(true))();
  BoolColumn get showCount => boolean().withDefault(const Constant(true))();
  BoolColumn get showFilterSummary =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showBreederNumber =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showDivider => boolean().withDefault(const Constant(true))();
  TextColumn get footerTemplate => text().nullable()();
  BoolColumn get showPageNumbers =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Weighings, medication, vaccinations, illnesses and care of one bird.
///
/// One table for every kind keeps the history in a single timeline; the
/// columns a kind does not use stay null (`weightGrams` only for weighings,
/// `dose` and `endsAt` only for medication).
class HealthRecords extends Table {
  TextColumn get id => text()();
  TextColumn get bird => text()();
  TextColumn get kind => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get name => text().nullable()();
  TextColumn get dose => text().nullable()();
  RealColumn get weightGrams => real().nullable()();
  DateTimeColumn get endsAt => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Contacts extends Table {
  TextColumn get id => text()();
  TextColumn get number => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get cellPhoneNumber => text().nullable()();
  TextColumn get title => text().nullable()();
  TextColumn get firstName => text().nullable()();
  TextColumn get lastName => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get city => text().nullable()();
  TextColumn get country => text().nullable()();
  TextColumn get postalCode => text().nullable()();
  TextColumn get website => text().nullable()();
  BoolColumn get isAppUser => boolean().withDefault(const Constant(false))();
  TextColumn get user => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  /// The contact's photo in the local ImageStore, like [BirdImages.hash].
  TextColumn get photoHash => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Finances extends Table {
  TextColumn get id => text()();
  TextColumn get category => text()();
  TextColumn get title => text()();
  RealColumn get amount => real()();
  TextColumn get notes => text().nullable()();
  TextColumn get bird => text().nullable()();
  DateTimeColumn get date => dateTime().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class FinanceCategories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get color => text()();
  TextColumn get kind => text()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class SpeciesTable extends Table {
  @override
  String get tableName => 'species';

  TextColumn get id => text()();
  TextColumn get name => text().nullable()();
  TextColumn get latName => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  IntColumn get incubationDays => integer().nullable()();
  IntColumn get fledgeDays => integer().nullable()();
  BoolColumn get endangered => boolean().withDefault(const Constant(false))();
  BoolColumn get reportable => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  TextColumn get user => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Cages extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().nullable()();
  TextColumn get description => text().nullable()();
  IntColumn get width => integer().nullable()();
  IntColumn get height => integer().nullable()();
  IntColumn get depth => integer().nullable()();
  TextColumn get type => text().nullable()();
  TextColumn get location => text().nullable()();
  IntColumn get capacity => integer().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get user => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class BirdColors extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().nullable()();
  TextColumn get hex => text().nullable()();
  TextColumn get inheritance => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get user => text().nullable()();
  DateTimeColumn get created => dateTime().nullable()();
  DateTimeColumn get updated => dateTime().nullable()();
  TextColumn get workspaceId => text().nullable()();
  DateTimeColumn get deleted => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// The local Bestand: exactly one row, written when the database is created
/// or upgraded to schema 10 (B-19).
///
/// Every synced record carries its id in `workspace_id`. Linking the first
/// device to an account creates the Bestand on the server with this id, so
/// nothing has to be rewritten.
class Workspaces extends Table {
  TextColumn get id => text()();

  @override
  Set<Column> get primaryKey => {id};
}

// ──────────────────────────────────────────
// Database
// ──────────────────────────────────────────

@DriftDatabase(
  tables: [
    Birds,
    BreedingPairs,
    Broods,
    Eggs,
    BirdImages,
    Contacts,
    Finances,
    FinanceCategories,
    SpeciesTable,
    Cages,
    BirdColors,
    PdfHeaderProfiles,
    HealthRecords,
    Workspaces,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Opens the database [name]; every Bestand has one of its own (B-91).
  AppDatabase([String name = 'birdbreeder'])
      : super(openDatabaseConnection(name));

  /// Connects to an explicit executor. Used by migration tests.
  AppDatabase.forTesting(super.e);

  /// Connects to an explicit executor, such as a restored copy in the browser.
  AppDatabase.connect(super.e);

  /// Schema this app writes; backups record it so older apps can refuse
  /// a database they could not open.
  static const int latestSchemaVersion = 11;

  @override
  int get schemaVersion => latestSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createWorkspace();
        },
        onUpgrade: stepByStep(
          from1To2: (m, schema) async {
            await m.addColumn(schema.eggs, schema.eggs.unfertilizedAt);
          },
          from2To3: (m, schema) async {
            await m.addColumn(schema.eggs, schema.eggs.diedAt);
          },
          from3To4: (m, schema) async {
            await m.createTable(schema.birdImages);
          },
          from4To5: (m, schema) async {
            await m.createTable(schema.pdfHeaderProfiles);
          },
          from5To6: (m, schema) async {
            await m.addColumn(schema.species, schema.species.endangered);
          },
          from6To7: (m, schema) async {
            await m.addColumn(schema.species, schema.species.reportable);
          },
          from7To8: (m, schema) async {
            await m.createTable(schema.healthRecords);
            await m.addColumn(schema.birds, schema.birds.deathCause);
          },
          from8To9: (m, schema) async {
            await m.addColumn(schema.birds, schema.birds.originBirdId);
            await m.addColumn(schema.birds, schema.birds.originWorkspaceId);
            await m.addColumn(schema.birds, schema.birds.originBreeder);
            await m.addColumn(schema.birds, schema.birds.isExternal);
          },
          from9To10: (m, schema) async {
            await m.createTable(schema.workspaces);
            final workspaceId = await _createWorkspace();
            final tables = [
              (schema.birds, schema.birds.workspaceId, schema.birds.deleted),
              (
                schema.breedingPairs,
                schema.breedingPairs.workspaceId,
                schema.breedingPairs.deleted,
              ),
              (schema.broods, schema.broods.workspaceId, schema.broods.deleted),
              (schema.eggs, schema.eggs.workspaceId, schema.eggs.deleted),
              (
                schema.birdImages,
                schema.birdImages.workspaceId,
                schema.birdImages.deleted,
              ),
              (
                schema.healthRecords,
                schema.healthRecords.workspaceId,
                schema.healthRecords.deleted,
              ),
              (
                schema.contacts,
                schema.contacts.workspaceId,
                schema.contacts.deleted,
              ),
              (
                schema.finances,
                schema.finances.workspaceId,
                schema.finances.deleted,
              ),
              (
                schema.financeCategories,
                schema.financeCategories.workspaceId,
                schema.financeCategories.deleted,
              ),
              (
                schema.species,
                schema.species.workspaceId,
                schema.species.deleted,
              ),
              (schema.cages, schema.cages.workspaceId, schema.cages.deleted),
              (
                schema.birdColors,
                schema.birdColors.workspaceId,
                schema.birdColors.deleted,
              ),
            ];
            for (final (table, workspace, deleted) in tables) {
              await m.addColumn(table, workspace);
              await m.addColumn(table, deleted);
              await _backfill(table.actualTableName, workspaceId);
            }
          },
          from10To11: (m, schema) async {
            await m.addColumn(schema.contacts, schema.contacts.photoHash);
          },
        ),
      );

  /// Deletes every record, the sync state included, and starts an empty
  /// Bestand under a new id.
  Future<void> clear() => transaction(() async {
        final tables = await customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' "
          "AND name NOT LIKE 'sqlite_%'",
        ).get();
        for (final table in tables) {
          await customStatement('DELETE FROM "${table.read<String>('name')}"');
        }
        await _createWorkspace();
      });

  /// Writes the one row of `workspaces` with a new id and returns it.
  Future<String> _createWorkspace() async {
    final id = const Uuid().v7();
    await customStatement('INSERT INTO workspaces (id) VALUES (?)', [id]);
    return id;
  }

  /// Puts every record of [table] into the Bestand [workspaceId] and fills
  /// a missing `created` or `updated`, which records from before the
  /// repository set both may lack (B-63).
  Future<void> _backfill(String table, String workspaceId) => customStatement(
        'UPDATE $table SET workspace_id = ?, '
        'created = COALESCE(created, updated, ?), '
        'updated = COALESCE(updated, created, ?)',
        [workspaceId, _migrationTime, _migrationTime],
      );

  /// When the upgrade ran, in the text form the repository writes.
  static final String _migrationTime =
      DateTime.now().toUtc().copyWith(microsecond: 0).toIso8601String();
}

// ──────────────────────────────────────────
// Schema-Migration: Workflow for DB Column Changes
// ──────────────────────────────────────────
//
// Only real Drift-`Table` columns need a migration. In-memory fields
// (e.g. `BirdFilter`, computed getters) are irrelevant. Workflow when
// changing one of the tables above:
//
//   1. Change column in the Table class (e.g. new `TextColumn`).
//   2. Increment `schemaVersion` by 1.
//   3. fvm dart run build_runner build --delete-conflicting-outputs
//   4. fvm dart run drift_dev schema dump \
//        lib/services/database/app_database.dart drift_schemas/
//   5. fvm dart run drift_dev schema steps \
//        drift_schemas/ lib/services/database/schema_versions.dart
//   6. In the newly generated `stepByStep(...)` fill the fromNToM callback,
//      e.g. `await m.addColumn(schema.birds, schema.birds.newField);`.
//   7. fvm dart run drift_dev schema generate \
//        drift_schemas/ test/migrations/generated/
//   8. Add migrations test for N→M, fvm flutter test test/migrations.
