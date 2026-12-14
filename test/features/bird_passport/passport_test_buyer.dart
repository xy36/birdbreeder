import 'dart:typed_data';

import 'package:birdbreeder/features/bird_passport/data/passport_codec.dart';
import 'package:birdbreeder/features/bird_passport/data/passport_importer.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_builder.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_import_plan.dart';
import 'package:birdbreeder/mapper/local/local_bird_image_mapper.dart';
import 'package:birdbreeder/mapper/local/local_bird_mapper.dart';
import 'package:birdbreeder/mapper/local/local_color_mapper.dart';
import 'package:birdbreeder/mapper/local/local_contact_mapper.dart';
import 'package:birdbreeder/mapper/local/local_finances_mapper.dart';
import 'package:birdbreeder/mapper/local/local_health_record_mapper.dart';
import 'package:birdbreeder/mapper/local/local_species_mapper.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/database/app_database.dart' as db;
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/services/sync/sync_tracker.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:birdbreeder/shared/repositories/local_resource_repository.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'passport_fixtures.dart';

/// The buyer's device: a real database behind the app's repositories.
class PassportTestBuyer {
  /// Creates the device; with [tracker], its writes are recorded for sync.
  PassportTestBuyer({db.AppDatabase? database, this.tracker})
      : database =
            database ?? db.AppDatabase.forTesting(NativeDatabase.memory());

  final db.AppDatabase database;
  final SyncTracker? tracker;
  final photos = <String, List<int>>{};
  final previews = <String, List<int>>{};

  late final repositories = PassportRepositories(
    birds: _repo<Bird, db.Bird>(
      'birds',
      db.Bird.fromJson,
      (d) => d.toJson(),
      (d) => LocalBirdMapper().convert<db.Bird, Bird>(d),
      (m) => LocalBirdMapper().convert<Bird, db.Bird>(m),
      {'unknown_lifecycle', 'is_external'},
    ),
    species: _repo<Species, db.SpeciesTableData>(
      'species',
      db.SpeciesTableData.fromJson,
      (d) => d.toJson(),
      (d) => LocalSpeciesMapper().convert<db.SpeciesTableData, Species>(d),
      (m) => LocalSpeciesMapper().convert<Species, db.SpeciesTableData>(m),
      {'endangered', 'reportable'},
    ),
    colors: _repo<BirdColor, db.BirdColor>(
      'bird_colors',
      db.BirdColor.fromJson,
      (d) => d.toJson(),
      (d) => LocalColorMapper().convert<db.BirdColor, BirdColor>(d),
      (m) => LocalColorMapper().convert<BirdColor, db.BirdColor>(m),
    ),
    contacts: _repo<Contact, db.Contact>(
      'contacts',
      db.Contact.fromJson,
      (d) => d.toJson(),
      (d) => LocalContactMapper().convert<db.Contact, Contact>(d),
      (m) => LocalContactMapper().convert<Contact, db.Contact>(m),
      {'is_app_user'},
    ),
    health: _repo<HealthRecord, db.HealthRecord>(
      'health_records',
      db.HealthRecord.fromJson,
      (d) => d.toJson(),
      (d) =>
          LocalHealthRecordMapper().convert<db.HealthRecord, HealthRecord>(d),
      (m) =>
          LocalHealthRecordMapper().convert<HealthRecord, db.HealthRecord>(m),
    ),
    images: _repo<BirdImage, db.BirdImage>(
      'bird_images',
      db.BirdImage.fromJson,
      (d) => d.toJson(),
      (d) => LocalBirdImageMapper().convert<db.BirdImage, BirdImage>(d),
      (m) => LocalBirdImageMapper().convert<BirdImage, db.BirdImage>(m),
    ),
    finances: _repo<Finance, db.Finance>(
      'finances',
      db.Finance.fromJson,
      (d) => d.toJson(),
      (d) => LocalFinanceMapper().convert<db.Finance, Finance>(d),
      (m) => LocalFinanceMapper().convert<Finance, db.Finance>(m),
    ),
  );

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
        tracker: tracker,
      );

  late final importer = PassportImporter(
    repositories: repositories,
    atomically: database.transaction,
    storePhoto: (original, preview) async {
      final hash = sha256.convert(original).toString();
      photos[hash] = original;
      if (preview != null) previews[hash] = preview;
      return hash;
    },
    clock: () => DateTime.utc(2026, 12, 13),
  );

  Future<List<T>> all<T>(ICrudRepository<T> repository) async =>
      (await repository.getAll()).asValue!.value;

  Future<BirdBreederResources> resources() async => emptyResources().copyWith(
        birds: await all(repositories.birds),
        species: await all(repositories.species),
        colors: await all(repositories.colors),
        contacts: await all(repositories.contacts),
        healthRecords: await all(repositories.health),
        birdImages: await all(repositories.images),
        finances: await all(repositories.finances),
      );

  Future<Bird> import(
    List<int> file, {
    PassportImportChoices choices = const PassportImportChoices(
      seller: NewSellerContact(),
    ),
    String? own,
  }) async {
    final plan = PassportImportPlan.of(
      PassportCodec.decode(file),
      await resources(),
    );
    return importer.run(plan, choices, ownContactId: own);
  }
}

/// Builds the seller's passport file with real photo bytes.
Future<Uint8List> sellerFile({
  PassportOptions options = const PassportOptions(),
  PassportPrice? price,
  BirdBreederResources? resources,
}) async {
  final seller = resources ?? sellerResources();
  // Stand-in photos: their names become their real content hashes.
  final bytesFor = {
    for (final h in ['h1', 'h2', 'h3']) h: h.codeUnits,
  };
  final hashed = {
    for (final MapEntry(:key, :value) in bytesFor.entries)
      key: sha256.convert(value).toString(),
  };
  final withHashes = seller.copyWith(
    birdImages: [
      for (final image in seller.birdImages)
        image.copyWith(hash: hashed[image.hash]!),
    ],
  );
  final byHash = {
    for (final MapEntry(:key, :value) in bytesFor.entries) hashed[key]!: value,
  };
  final passport = await PassportBuilder(withHashes).build(
    bird: withHashes.birds.first,
    options: options,
    now: DateTime.utc(2026, 12, 12),
    loadOriginal: (hash) async => byHash[hash],
    loadThumbnail: (_) async => null,
    price: price,
  );
  return PassportCodec.encode(passport);
}
