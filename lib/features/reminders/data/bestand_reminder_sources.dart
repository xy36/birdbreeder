import 'package:birdbreeder/mapper/local/local_bird_mapper.dart';
import 'package:birdbreeder/mapper/local/local_breeding_pair_mapper.dart';
import 'package:birdbreeder/mapper/local/local_brood_mapper.dart';
import 'package:birdbreeder/mapper/local/local_contact_mapper.dart';
import 'package:birdbreeder/mapper/local/local_egg_mapper.dart';
import 'package:birdbreeder/mapper/local/local_species_mapper.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:birdbreeder/shared/repositories/local_resource_repository.dart';

/// The stock of a Bestand that is on this device but not shown.
///
/// `sharedId` is `null` for the own Bestand; `ownerName` is the name of
/// the app user in that Bestand, its owner for a shared one.
typedef OtherBestand = ({
  String? sharedId,
  String? ownerName,
  BirdBreederResources resources,
});

/// Reads the Bestände on this device that are not shown, for the reminders
/// of all of them (B-93).
///
/// Only one Bestand syncs at a time, so the others change only while they
/// are shown; reading them once per start is enough.
class BestandReminderSources {
  /// Creates the reader for the Bestände [active] knows of.
  BestandReminderSources({
    required this.active,
    required this.logging,
    local_db.AppDatabase Function(String name)? open,
  }) : open = open ?? _openNamed;

  static local_db.AppDatabase _openNamed(String name) =>
      local_db.AppDatabase(name);

  /// Which Bestand is shown and which others are on this device.
  final ActiveBestand active;

  /// Logs failed reads.
  final LoggingService logging;

  /// Opens a Bestand's database by name.
  final local_db.AppDatabase Function(String name) open;

  /// The other Bestände, the own one first; one that cannot be read is
  /// left out.
  Future<List<OtherBestand>> read() async {
    final others = <String?>[
      if (active.isShared) null,
      for (final id in active.sharedOnDevice)
        if (id != active.sharedId) id,
    ];
    return [
      for (final id in others)
        if (await _read(id) case final bestand?) bestand,
    ];
  }

  Future<OtherBestand?> _read(String? id) async {
    final database = open(ActiveBestand.databaseNameFor(id));
    try {
      final resources = await _resources(database);
      final owner = resources.contacts.where((c) => c.isAppUser).firstOrNull;
      final name = [owner?.firstName, owner?.lastName]
          .whereType<String>()
          .where((part) => part.trim().isNotEmpty)
          .join(' ');
      return (
        sharedId: id,
        ownerName: name.isEmpty ? null : name,
        resources: resources,
      );
    } on Object catch (error, stackTrace) {
      logging.logger.w(
        'Reminders of Bestand ${id ?? 'own'} unreadable',
        error: error,
        stackTrace: stackTrace,
      );
      return null;
    } finally {
      await database.close();
    }
  }

  Future<BirdBreederResources> _resources(local_db.AppDatabase db) async {
    LocalResourceRepository<M, D> repo<M, D>(
      String table,
      D Function(Map<String, dynamic>) fromJson,
      M Function(D) fromDto, [
      Set<String> boolColumns = const {},
    ]) =>
        LocalResourceRepository<M, D>(
          database: db,
          tableName: table,
          loggingService: logging,
          fromJson: fromJson,
          toJson: (_) => throw UnsupportedError('read only'),
          fromDto: fromDto,
          toDto: (_) => throw UnsupportedError('read only'),
          boolColumns: boolColumns,
        );

    Future<List<M>> all<M, D>(LocalResourceRepository<M, D> repository) async {
      final result = await repository.getAll();
      if (result.asError case final error?) throw StateError('${error.error}');
      return result.asValue!.value;
    }

    return BirdBreederResources(
      birds: await all(
        repo<Bird, local_db.Bird>(
          'birds',
          local_db.Bird.fromJson,
          (dto) => LocalBirdMapper().convert<local_db.Bird, Bird>(dto),
          {'unknown_lifecycle', 'is_external'},
        ),
      ),
      breedingPairs: await all(
        repo<BreedingPair, local_db.BreedingPair>(
          'breeding_pairs',
          local_db.BreedingPair.fromJson,
          (dto) => LocalBreedingPairMapper()
              .convert<local_db.BreedingPair, BreedingPair>(dto),
        ),
      ),
      broods: await all(
        repo<Brood, local_db.Brood>(
          'broods',
          local_db.Brood.fromJson,
          (dto) => LocalBroodMapper().convert<local_db.Brood, Brood>(dto),
        ),
      ),
      eggs: await all(
        repo<Egg, local_db.Egg>(
          'eggs',
          local_db.Egg.fromJson,
          (dto) => LocalEggMapper().convert<local_db.Egg, Egg>(dto),
        ),
      ),
      species: await all(
        repo<Species, local_db.SpeciesTableData>(
          'species',
          local_db.SpeciesTableData.fromJson,
          (dto) => LocalSpeciesMapper()
              .convert<local_db.SpeciesTableData, Species>(dto),
          {'endangered', 'reportable'},
        ),
      ),
      contacts: await all(
        repo<Contact, local_db.Contact>(
          'contacts',
          local_db.Contact.fromJson,
          (dto) => LocalContactMapper().convert<local_db.Contact, Contact>(dto),
          {'is_app_user'},
        ),
      ),
      birdImages: const [],
      cages: const [],
      colors: const [],
      finances: const [],
      financesCategories: const [],
    );
  }
}
