import 'package:birdbreeder/mapper/local/local_bird_image_mapper.dart';
import 'package:birdbreeder/mapper/local/local_bird_mapper.dart';
import 'package:birdbreeder/mapper/local/local_breeding_pair_mapper.dart';
import 'package:birdbreeder/mapper/local/local_brood_mapper.dart';
import 'package:birdbreeder/mapper/local/local_cage_mapper.dart';
import 'package:birdbreeder/mapper/local/local_color_mapper.dart';
import 'package:birdbreeder/mapper/local/local_contact_mapper.dart';
import 'package:birdbreeder/mapper/local/local_egg_mapper.dart';
import 'package:birdbreeder/mapper/local/local_finances_category_mapper.dart';
import 'package:birdbreeder/mapper/local/local_finances_mapper.dart';
import 'package:birdbreeder/mapper/local/local_health_record_mapper.dart';
import 'package:birdbreeder/mapper/local/local_species_mapper.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/database/app_database.dart' as db;
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:birdbreeder/shared/repositories/local_resource_repository.dart';

/// The app's repositories over one [db.AppDatabase], wired as in
/// `registerLocal`, for tests that need real tables.
class TestRepositories {
  /// Creates the repositories for [database].
  TestRepositories(this.database, {this.lock});

  /// The database all repositories write to.
  final db.AppDatabase database;

  /// Refuses writes while locked.
  final WriteLock? lock;

  LocalResourceRepository<M, D> _repo<M, D>(
    String table,
    D Function(Map<String, dynamic>) fromJson,
    Map<String, dynamic> Function(D) toJson,
    M Function(D) fromDto,
    D Function(M) toDto, [
    Set<String> boolColumns = const {},
  ]) =>
      LocalResourceRepository<M, D>(
        database: database,
        tableName: table,
        loggingService: LoggingService(),
        fromJson: fromJson,
        toJson: toJson,
        fromDto: fromDto,
        toDto: toDto,
        boolColumns: boolColumns,
        lock: lock,
      );

  /// Contacts.
  late final LocalResourceRepository<Contact, db.Contact> contacts =
      _repo<Contact, db.Contact>(
    'contacts',
    db.Contact.fromJson,
    (d) => d.toJson(),
    (d) => LocalContactMapper().convert<db.Contact, Contact>(d),
    (m) => LocalContactMapper().convert<Contact, db.Contact>(m),
    {'is_app_user'},
  );

  /// Species.
  late final LocalResourceRepository<Species, db.SpeciesTableData> species =
      _repo<Species, db.SpeciesTableData>(
    'species',
    db.SpeciesTableData.fromJson,
    (d) => d.toJson(),
    (d) => LocalSpeciesMapper().convert<db.SpeciesTableData, Species>(d),
    (m) => LocalSpeciesMapper().convert<Species, db.SpeciesTableData>(m),
    {'endangered', 'reportable'},
  );

  /// Colours.
  late final LocalResourceRepository<BirdColor, db.BirdColor> colors =
      _repo<BirdColor, db.BirdColor>(
    'bird_colors',
    db.BirdColor.fromJson,
    (d) => d.toJson(),
    (d) => LocalColorMapper().convert<db.BirdColor, BirdColor>(d),
    (m) => LocalColorMapper().convert<BirdColor, db.BirdColor>(m),
  );

  /// Cages.
  late final LocalResourceRepository<Cage, db.Cage> cages =
      _repo<Cage, db.Cage>(
    'cages',
    db.Cage.fromJson,
    (d) => d.toJson(),
    (d) => LocalCageMapper().convert<db.Cage, Cage>(d),
    (m) => LocalCageMapper().convert<Cage, db.Cage>(m),
  );

  /// Finance categories.
  late final LocalResourceRepository<FinanceCategory, db.FinanceCategory>
      financeCategories = _repo<FinanceCategory, db.FinanceCategory>(
    'finance_categories',
    db.FinanceCategory.fromJson,
    (d) => d.toJson(),
    (d) => LocalFinancesCategoryMapper()
        .convert<db.FinanceCategory, FinanceCategory>(d),
    (m) => LocalFinancesCategoryMapper()
        .convert<FinanceCategory, db.FinanceCategory>(m),
  );

  /// Birds.
  late final LocalResourceRepository<Bird, db.Bird> birds =
      _repo<Bird, db.Bird>(
    'birds',
    db.Bird.fromJson,
    (d) => d.toJson(),
    (d) => LocalBirdMapper().convert<db.Bird, Bird>(d),
    (m) => LocalBirdMapper().convert<Bird, db.Bird>(m),
    {'unknown_lifecycle', 'is_external'},
  );

  /// Breeding pairs.
  late final LocalResourceRepository<BreedingPair, db.BreedingPair> pairs =
      _repo<BreedingPair, db.BreedingPair>(
    'breeding_pairs',
    db.BreedingPair.fromJson,
    (d) => d.toJson(),
    (d) => LocalBreedingPairMapper().convert<db.BreedingPair, BreedingPair>(d),
    (m) => LocalBreedingPairMapper().convert<BreedingPair, db.BreedingPair>(m),
  );

  /// Broods.
  late final LocalResourceRepository<Brood, db.Brood> broods =
      _repo<Brood, db.Brood>(
    'broods',
    db.Brood.fromJson,
    (d) => d.toJson(),
    (d) => LocalBroodMapper().convert<db.Brood, Brood>(d),
    (m) => LocalBroodMapper().convert<Brood, db.Brood>(m),
  );

  /// Eggs.
  late final LocalResourceRepository<Egg, db.Egg> eggs = _repo<Egg, db.Egg>(
    'eggs',
    db.Egg.fromJson,
    (d) => d.toJson(),
    (d) => LocalEggMapper().convert<db.Egg, Egg>(d),
    (m) => LocalEggMapper().convert<Egg, db.Egg>(m),
  );

  /// Bookings.
  late final LocalResourceRepository<Finance, db.Finance> finances =
      _repo<Finance, db.Finance>(
    'finances',
    db.Finance.fromJson,
    (d) => d.toJson(),
    (d) => LocalFinanceMapper().convert<db.Finance, Finance>(d),
    (m) => LocalFinanceMapper().convert<Finance, db.Finance>(m),
  );

  /// Health records.
  late final LocalResourceRepository<HealthRecord, db.HealthRecord> health =
      _repo<HealthRecord, db.HealthRecord>(
    'health_records',
    db.HealthRecord.fromJson,
    (d) => d.toJson(),
    (d) => LocalHealthRecordMapper().convert<db.HealthRecord, HealthRecord>(d),
    (m) => LocalHealthRecordMapper().convert<HealthRecord, db.HealthRecord>(m),
  );

  /// Photo records.
  late final LocalResourceRepository<BirdImage, db.BirdImage> images =
      _repo<BirdImage, db.BirdImage>(
    'bird_images',
    db.BirdImage.fromJson,
    (d) => d.toJson(),
    (d) => LocalBirdImageMapper().convert<db.BirdImage, BirdImage>(d),
    (m) => LocalBirdImageMapper().convert<BirdImage, db.BirdImage>(m),
  );

  /// Writes every record of [resources], referenced records first, in one
  /// transaction.
  Future<void> seed(BirdBreederResources resources) =>
      database.transaction(() async {
        await _all(contacts, resources.contacts);
        await _all(species, resources.species);
        await _all(colors, resources.colors);
        await _all(cages, resources.cages);
        await _all(financeCategories, resources.financesCategories);
        await _all(birds, resources.birds);
        await _all(pairs, resources.breedingPairs);
        await _all(broods, resources.broods);
        await _all(eggs, resources.eggs);
        await _all(finances, resources.finances);
        await _all(health, resources.healthRecords);
        await _all(images, resources.birdImages);
      });

  /// Reads every record back.
  Future<BirdBreederResources> load() async => BirdBreederResources(
        birds: await _read(birds),
        birdImages: await _read(images),
        breedingPairs: await _read(pairs),
        broods: await _read(broods),
        cages: await _read(cages),
        colors: await _read(colors),
        contacts: await _read(contacts),
        eggs: await _read(eggs),
        financesCategories: await _read(financeCategories),
        finances: await _read(finances),
        healthRecords: await _read(health),
        species: await _read(species),
      );

  Future<void> _all<T>(ICrudRepository<T> repository, List<T> items) async {
    for (final item in items) {
      final result = await repository.create(item);
      if (result.isError) throw StateError('seeding failed: $item');
    }
  }

  Future<List<T>> _read<T>(ICrudRepository<T> repository) async =>
      (await repository.getAll()).asValue!.value;
}
