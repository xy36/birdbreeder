import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:collection/collection.dart';

/// Loads the bytes of a stored photo, or null if it is missing.
typedef PhotoLoader = Future<List<int>?> Function(String hash);

/// Builds a [BirdPassport] from the seller's records.
///
/// Collecting is pure; only [build] touches storage, through the loaders,
/// so tests can run it without files.
class PassportBuilder {
  /// Creates a builder over the seller's [resources].
  PassportBuilder(this.resources);

  /// The seller's records.
  final BirdBreederResources resources;

  late final Map<String, Bird> _birds = {
    for (final bird in resources.birds) bird.id: bird,
  };

  /// The passport for [bird], with photo bytes read through the loaders.
  Future<BirdPassport> build({
    required Bird bird,
    required PassportOptions options,
    required DateTime now,
    required PhotoLoader loadOriginal,
    required PhotoLoader loadThumbnail,
    PassportPrice? price,
    String? appVersion,
  }) async {
    final main = _passportBird(bird, options: options, isMain: true);
    final ancestors = collectAncestors(bird, options);
    final images = <String, List<int>>{};
    final thumbnails = <String, List<int>>{};
    for (final hash in {main, ...ancestors}.expand((b) => b.images)) {
      final original = await loadOriginal(hash);
      if (original == null) continue;
      images[hash] = original;
      final preview = await loadThumbnail(hash);
      if (preview != null) thumbnails[hash] = preview;
    }
    return BirdPassport(
      manifest: PassportManifest(
        format: passportFormatVersion,
        createdAt: now.toUtc(),
        options: options,
        appVersion: appVersion,
        seller: seller,
        price: price,
      ),
      bird: _withoutMissingImages(main, images),
      ancestors: [
        for (final ancestor in ancestors)
          _withoutMissingImages(ancestor, images),
      ],
      images: images,
      thumbnails: thumbnails,
    );
  }

  /// The seller as the passport names them: name and breeder number only.
  PassportSeller? get seller {
    final own = resources.contacts.appUser;
    if (own == null) return null;
    final name = own.fullName.trim();
    if (name.isEmpty && (own.number?.isEmpty ?? true)) return null;
    return PassportSeller(name: name, breederNumber: own.number);
  }

  /// Ancestors of [bird] up to the chosen number of generations.
  ///
  /// A bird that appears twice in the pedigree, as with line breeding, is
  /// carried once. Parent links of the last generation stay: the importer
  /// joins them to birds the buyer already has and drops the rest.
  List<PassportBird> collectAncestors(Bird bird, PassportOptions options) {
    final generations = options.generations.clamp(
      0,
      PassportOptions.maxGenerations,
    );
    final seen = <String>{bird.id};
    final result = <PassportBird>[];
    var current = [bird];
    for (var generation = 0; generation < generations; generation++) {
      final next = <Bird>[];
      for (final child in current) {
        for (final parentId in [child.fatherId, child.motherId]) {
          final parent = parentId == null ? null : _birds[parentId];
          if (parent == null || !seen.add(parent.id)) continue;
          next.add(parent);
          result.add(_passportBird(parent, options: options, isMain: false));
        }
      }
      current = next;
    }
    return result;
  }

  PassportBird _passportBird(
    Bird bird, {
    required PassportOptions options,
    required bool isMain,
  }) {
    final full = isMain || options.ancestorDetail == AncestorDetail.full;
    final hatched = bird.hatchedAt ?? bird.bornAt;
    final father = bird.fatherId == null ? null : _birds[bird.fatherId];
    final mother = bird.motherId == null ? null : _birds[bird.motherId];
    return PassportBird(
      originId: _originId(bird),
      originWorkspaceId: bird.originWorkspaceId,
      ringNumber: bird.ringNumber,
      speciesName: _speciesName(bird.speciesId),
      colorName: _colorName(bird.colorId),
      sex: bird.sex,
      fatherOriginId: father == null ? null : _originId(father),
      motherOriginId: mother == null ? null : _originId(mother),
      hatchYear: hatched?.year,
      laidAt: full && options.brood ? bird.laidAt : null,
      hatchedAt: full && options.lifecycle ? bird.hatchedAt : null,
      fledgedAt: full && options.lifecycle ? bird.fledgedAt : null,
      bornAt: full && options.lifecycle ? bird.bornAt : null,
      diedAt: full && options.lifecycle ? bird.diedAt : null,
      deathCause: full && options.lifecycle ? bird.deathCause : null,
      breederName: _breederName(bird),
      bredBySeller: _isBredBySeller(bird),
      notes: full && options.notes ? bird.notes : null,
      health: full && options.health ? _health(bird.id) : const [],
      images: full && options.images ? _images(bird.id) : const [],
    );
  }

  /// The id a bird keeps across passports: where it was first recorded.
  static String _originId(Bird bird) => bird.originBirdId ?? bird.id;

  String? _speciesName(String? id) =>
      resources.species.firstWhereOrNull((s) => s.id == id)?.name;

  String? _colorName(String? id) =>
      resources.colors.firstWhereOrNull((c) => c.id == id)?.name;

  String? _breederName(Bird bird) {
    final contact = bird.breederId == null
        ? null
        : resources.contacts.findById(bird.breederId!);
    final name = contact?.fullName.trim();
    if (name != null && name.isNotEmpty) return name;
    return bird.originBreeder;
  }

  bool _isBredBySeller(Bird bird) {
    final own = resources.contacts.appUser;
    return own != null && bird.breederId == own.id;
  }

  List<PassportHealthRecord> _health(String birdId) => [
        for (final record in resources.healthRecords)
          if (record.birdId == birdId)
            PassportHealthRecord(
              kind: record.kind,
              date: record.date,
              name: record.name,
              dose: record.dose,
              weightGrams: record.weightGrams,
              endsAt: record.endsAt,
              notes: record.notes,
            ),
      ]..sort((a, b) => a.date.compareTo(b.date));

  List<String> _images(String birdId) {
    final images = resources.birdImages
        .where((image) => image.birdId == birdId)
        .toList()
      ..sort((a, b) => a.position.compareTo(b.position));
    return [for (final image in images) image.hash];
  }

  static PassportBird _withoutMissingImages(
    PassportBird bird,
    Map<String, List<int>> images,
  ) =>
      bird.copyWith(images: bird.images.where(images.containsKey).toList());
}
