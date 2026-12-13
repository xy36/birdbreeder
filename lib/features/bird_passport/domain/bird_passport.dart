/// The bird passport: a frozen copy of one bird for another breeder.
///
/// A passport carries a bird, its ancestors, photos and health history from
/// one breeder's records into another's (decisions B-30 to B-38b). The same
/// format is used for a file handed over directly and, later, for a transfer
/// through the server.
library;

import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bird_passport.freezed.dart';
part 'bird_passport.g.dart';

/// Version of the passport format this app writes and the newest it reads.
const int passportFormatVersion = 1;

/// File extension of a passport file.
const String passportFileExtension = '.bbpass.zip';

/// How much of the ancestors a passport carries.
enum AncestorDetail {
  /// Ring number, species, colour, sex, hatch year and breeder (B-31).
  basic,

  /// Every field the main bird carries, photos included.
  full,
}

/// What the seller chose to put into a passport.
@freezed
abstract class PassportOptions with _$PassportOptions {
  /// Creates passport options; the defaults are those of decision B-33.
  const factory PassportOptions({
    /// Hatch, fledge, birth and death dates.
    @Default(true) bool lifecycle,

    /// The day the egg was laid.
    @Default(true) bool brood,
    @Default(true) bool health,
    @Default(true) bool images,

    /// The seller's notes, which are often private.
    @Default(false) bool notes,

    /// Generations of ancestors, from 0 (none) to 5.
    @Default(3) int generations,
    @Default(AncestorDetail.basic) AncestorDetail ancestorDetail,
  }) = _PassportOptions;

  /// Reads options from a passport manifest.
  factory PassportOptions.fromJson(Map<String, dynamic> json) =>
      _$PassportOptionsFromJson(json);

  /// The largest number of ancestor generations a passport carries.
  static const int maxGenerations = 5;
}

/// The seller, as far as they share it (B-38b): never address or phone.
@freezed
abstract class PassportSeller with _$PassportSeller {
  /// Creates the seller block.
  const factory PassportSeller({
    required String name,
    String? breederNumber,
  }) = _PassportSeller;

  /// Reads the seller block.
  factory PassportSeller.fromJson(Map<String, dynamic> json) =>
      _$PassportSellerFromJson(json);
}

/// The price the seller asks, in the currency the seller displays.
@freezed
abstract class PassportPrice with _$PassportPrice {
  /// Creates a price.
  const factory PassportPrice({
    required double amount,
    String? currency,
  }) = _PassportPrice;

  /// Reads a price.
  factory PassportPrice.fromJson(Map<String, dynamic> json) =>
      _$PassportPriceFromJson(json);
}

/// One health record of a passport bird.
@freezed
abstract class PassportHealthRecord with _$PassportHealthRecord {
  /// Creates a health record of a passport bird.
  const factory PassportHealthRecord({
    required HealthRecordKind kind,
    required DateTime date,
    String? name,
    String? dose,
    double? weightGrams,
    DateTime? endsAt,
    String? notes,
  }) = _PassportHealthRecord;

  /// Reads a health record.
  factory PassportHealthRecord.fromJson(Map<String, dynamic> json) =>
      _$PassportHealthRecordFromJson(json);
}

/// A bird as a passport carries it: the main bird or an ancestor.
@freezed
abstract class PassportBird with _$PassportBird {
  /// Creates a passport bird.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory PassportBird({
    /// Id of the bird where it was first recorded.
    ///
    /// Stays the same when a bird is passed on again, so a breeder who
    /// receives the same ancestor twice keeps one copy (B-31).
    required String originId,

    /// Records the bird was first kept in, once accounts exist.
    String? originWorkspaceId,
    String? ringNumber,
    String? speciesName,
    String? colorName,
    @Default(Sex.unknown) Sex sex,
    String? fatherOriginId,
    String? motherOriginId,

    /// Year of hatching; all an ancestor carries in basic detail.
    int? hatchYear,
    DateTime? laidAt,
    DateTime? hatchedAt,
    DateTime? fledgedAt,
    DateTime? bornAt,
    DateTime? diedAt,
    String? deathCause,

    /// Name of the breeder, as the seller knows them.
    String? breederName,

    /// Whether the seller bred this bird themselves.
    @Default(false) bool bredBySeller,
    String? notes,
    @Default([]) List<PassportHealthRecord> health,

    /// Content hashes of the photos, in display order.
    @Default([]) List<String> images,
  }) = _PassportBird;

  /// Reads a passport bird.
  factory PassportBird.fromJson(Map<String, dynamic> json) =>
      _$PassportBirdFromJson(json);
}

/// The manifest of a passport file.
@freezed
abstract class PassportManifest with _$PassportManifest {
  /// Creates a manifest.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory PassportManifest({
    required int format,
    required DateTime createdAt,
    required PassportOptions options,
    String? appVersion,
    PassportSeller? seller,
    PassportPrice? price,

    /// SHA-256 of the JSON entries, keyed by entry name.
    @Default({}) Map<String, String> checksums,
  }) = _PassportManifest;

  /// Reads a manifest.
  factory PassportManifest.fromJson(Map<String, dynamic> json) =>
      _$PassportManifestFromJson(json);
}

/// A whole passport: manifest, bird, ancestors and photo bytes.
@freezed
abstract class BirdPassport with _$BirdPassport {
  /// Creates a passport.
  const factory BirdPassport({
    required PassportManifest manifest,
    required PassportBird bird,
    @Default([]) List<PassportBird> ancestors,

    /// Photo originals keyed by content hash.
    @Default({}) Map<String, List<int>> images,

    /// Photo previews keyed by the hash of their original.
    @Default({}) Map<String, List<int>> thumbnails,
  }) = _BirdPassport;

  const BirdPassport._();

  /// The main bird and its ancestors.
  Iterable<PassportBird> get allBirds => [bird, ...ancestors];
}
