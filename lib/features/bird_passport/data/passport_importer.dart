import 'dart:typed_data';

import 'package:async/async.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_import_plan.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:uuid/uuid.dart';

/// Stores a photo and its preview; returns the content hash, or null where
/// photos cannot be stored, such as on the web.
typedef PhotoStore = Future<String?> Function(
  Uint8List original,
  Uint8List? preview,
);

/// Runs a write block atomically, such as a database transaction.
typedef Atomically = Future<void> Function(Future<void> Function() block);

/// Thrown when a write fails; the import is rolled back.
class PassportImportException implements Exception {
  /// Creates the exception for the failed [step].
  const PassportImportException(this.step, this.error);

  /// What was being written.
  final String step;

  /// The repository's error.
  final Object? error;

  @override
  String toString() => 'PassportImportException($step: $error)';
}

/// The repositories an import writes to.
class PassportRepositories {
  /// Bundles the repositories.
  const PassportRepositories({
    required this.birds,
    required this.species,
    required this.colors,
    required this.contacts,
    required this.health,
    required this.images,
    required this.finances,
  });

  /// Birds.
  final ICrudRepository<Bird> birds;

  /// Species.
  final ICrudRepository<Species> species;

  /// Colours.
  final ICrudRepository<BirdColor> colors;

  /// Contacts.
  final ICrudRepository<Contact> contacts;

  /// Health records.
  final ICrudRepository<HealthRecord> health;

  /// Photo records.
  final ICrudRepository<BirdImage> images;

  /// Bookings.
  final ICrudRepository<Finance> finances;
}

/// Writes a planned passport import into the buyer's records.
class PassportImporter {
  /// Creates an importer.
  PassportImporter({
    required this.repositories,
    required this.atomically,
    required this.storePhoto,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  /// Where the import writes.
  final PassportRepositories repositories;

  /// Wraps the database writes so a failure leaves nothing half imported.
  final Atomically atomically;

  /// Puts photos into the image store. Runs before the database writes;
  /// a photo left behind by a failed import is removed by the next cleanup.
  final PhotoStore storePhoto;

  final DateTime Function() _clock;

  static const _uuid = Uuid();

  /// Imports [plan] as the buyer chose in [choices]; returns the main bird.
  ///
  /// [ownContactId] is the buyer's own contact, who becomes the owner.
  Future<Bird> run(
    PassportImportPlan plan,
    PassportImportChoices choices, {
    required String? ownContactId,
  }) async {
    final passport = plan.passport;
    final hashes = await _storePhotos(passport);
    late Bird imported;
    await atomically(() async {
      final species = await _ensureNames(
        plan.species,
        (name) async => (await _create(
          repositories.species,
          Species.create(name: name),
          'species',
        ))
            .id,
      );
      final colors = await _ensureNames(
        plan.colors,
        (name) async => (await _create(
          repositories.colors,
          BirdColor.create(name: name),
          'color',
        ))
            .id,
      );
      final sellerId = await _seller(passport.manifest.seller, choices);
      final ids = _localIds(plan, choices);
      for (final ancestor in passport.ancestors) {
        if (!_isNew(plan, choices, ancestor)) continue;
        final bird = _bird(ancestor, ids, species, colors).copyWith(
          id: ids[ancestor.originId]!,
          isExternal: true,
        );
        await _create(repositories.birds, bird, 'ancestor');
        await _attach(ancestor, bird.id, hashes);
      }
      imported = await _main(
        plan,
        _bird(passport.bird, ids, species, colors),
        ownContactId: ownContactId,
        sellerId: sellerId,
      );
      await _attach(passport.bird, imported.id, hashes);
      await _expense(passport, choices, imported.id);
    });
    return imported;
  }

  bool _isNew(
    PassportImportPlan plan,
    PassportImportChoices choices,
    PassportBird bird,
  ) =>
      !plan.known.containsKey(bird.originId) &&
      !choices.linked.contains(bird.originId);

  /// Local ids of every passport bird: reused, linked or freshly issued.
  Map<String, String> _localIds(
    PassportImportPlan plan,
    PassportImportChoices choices,
  ) =>
      {
        for (final bird in plan.passport.allBirds)
          bird.originId: plan.known[bird.originId]?.id ??
              (choices.linked.contains(bird.originId)
                  ? plan.suggested[bird.originId]?.id
                  : null) ??
              _uuid.v7(),
      };

  Bird _bird(
    PassportBird bird,
    Map<String, String> ids,
    Map<String, String> species,
    Map<String, String> colors,
  ) =>
      Bird(
        id: '',
        ringNumber: bird.ringNumber,
        speciesId: species[bird.speciesName?.trim()],
        colorId: colors[bird.colorName?.trim()],
        sex: bird.sex,
        fatherId: ids[bird.fatherOriginId],
        motherId: ids[bird.motherOriginId],
        laidAt: bird.laidAt,
        hatchedAt: bird.hatchedAt ??
            (bird.hatchYear == null ? null : DateTime.utc(bird.hatchYear!)),
        fledgedAt: bird.fledgedAt,
        bornAt: bird.bornAt,
        diedAt: bird.diedAt,
        deathCause: bird.deathCause,
        notes: bird.notes,
        originBirdId: bird.originId,
        originWorkspaceId: bird.originWorkspaceId,
        originBreeder: bird.breederName,
        unknownLifecycle: bird.hatchedAt == null && bird.bornAt == null,
      );

  Future<Bird> _main(
    PassportImportPlan plan,
    Bird bird, {
    required String? ownContactId,
    required String? sellerId,
  }) async {
    final passport = plan.passport;
    final existing = plan.existingBird;
    final main = bird.copyWith(
      id: existing?.id ?? _uuid.v7(),
      ownerId: ownContactId,
      breederId: passport.bird.bredBySeller ? sellerId : null,
      boughtFromId: sellerId,
      boughtAt: _clock().toUtc(),
      boughtPrice: passport.manifest.price?.amount,
      // A bird's own data never came as a bare hatch year.
      hatchedAt: passport.bird.hatchedAt,
    );
    if (existing != null) {
      return _unwrap(
        await repositories.birds.update(existing.id, main),
        'take over',
      );
    }
    return _create(repositories.birds, main, 'bird');
  }

  Future<void> _attach(
    PassportBird bird,
    String birdId,
    Map<String, String> hashes,
  ) async {
    for (final record in bird.health) {
      await _create(
        repositories.health,
        HealthRecord(
          id: '',
          birdId: birdId,
          kind: record.kind,
          date: record.date,
          name: record.name,
          dose: record.dose,
          weightGrams: record.weightGrams,
          endsAt: record.endsAt,
          notes: record.notes,
        ),
        'health',
      );
    }
    for (final (position, hash) in bird.images.indexed) {
      final stored = hashes[hash];
      if (stored == null) continue;
      await _create(
        repositories.images,
        BirdImage(id: '', birdId: birdId, hash: stored, position: position),
        'photo',
      );
    }
  }

  Future<Map<String, String>> _storePhotos(BirdPassport passport) async {
    final stored = <String, String>{};
    for (final MapEntry(key: hash, value: bytes) in passport.images.entries) {
      final preview = passport.thumbnails[hash];
      final local = await storePhoto(
        Uint8List.fromList(bytes),
        preview == null ? null : Uint8List.fromList(preview),
      );
      if (local != null) stored[hash] = local;
    }
    return stored;
  }

  /// Ids for every name: matched ones as they are, the rest created.
  static Future<Map<String, String>> _ensureNames(
    Map<String, String?> matches,
    Future<String> Function(String name) create,
  ) async =>
      {
        for (final MapEntry(key: name, value: id) in matches.entries)
          name: id ?? await create(name),
      };

  Future<String?> _seller(
    PassportSeller? seller,
    PassportImportChoices choices,
  ) async =>
      switch (choices.seller) {
        ExistingSellerContact(:final contactId) => contactId,
        NoSellerContact() => null,
        NewSellerContact() when seller == null => null,
        NewSellerContact() => (await _create(
            repositories.contacts,
            contactFor(seller!),
            'seller',
          ))
              .id,
      };

  /// A contact for a breeder who shared [seller]'s details; the last word of
  /// the name is the last name.
  static Contact contactFor(PassportSeller seller) {
    final parts = seller.name.trim().split(RegExp(r'\s+'))
      ..removeWhere((part) => part.isEmpty);
    final last = parts.isEmpty ? null : parts.removeLast();
    return Contact.create().copyWith(
      firstName: parts.isEmpty ? null : parts.join(' '),
      lastName: last,
      number: seller.breederNumber,
    );
  }

  Future<void> _expense(
    BirdPassport passport,
    PassportImportChoices choices,
    String birdId,
  ) async {
    final price = passport.manifest.price;
    final category = choices.expenseCategoryId;
    if (price == null || category == null) return;
    await _create(
      repositories.finances,
      Finance(
        id: '',
        categoryId: category,
        amount: price.amount,
        title: choices.expenseTitle,
        birdId: birdId,
        date: _clock().toUtc(),
      ),
      'expense',
    );
  }

  static Future<T> _create<T>(
    ICrudRepository<T> repository,
    T item,
    String step,
  ) async =>
      _unwrap(await repository.create(item), step);

  static T _unwrap<T>(Result<T> result, String step) {
    final value = result.asValue?.value;
    if (value == null) {
      throw PassportImportException(step, result.asError?.error);
    }
    return value;
  }
}
