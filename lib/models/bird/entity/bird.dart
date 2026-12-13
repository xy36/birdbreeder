import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/searchable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bird.freezed.dart';
part 'bird.g.dart';

typedef BirdId = String;
typedef CageId = String;
typedef SpeciesId = String;
typedef ColorId = String;
typedef BroodId = String;
typedef ContactId = String;

enum SaleStatus {
  notForSale,
  listed,
  reserved,
  sold;

  String getDisplayName(BuildContext context) {
    switch (this) {
      case SaleStatus.notForSale:
        return context.tr.common.sale_status.not_for_sale;
      case SaleStatus.listed:
        return context.tr.common.sale_status.listed;
      case SaleStatus.reserved:
        return context.tr.common.sale_status.reserved;
      case SaleStatus.sold:
        return context.tr.common.sale_status.sold;
    }
  }

  String getSubtitle(BuildContext context) {
    switch (this) {
      case SaleStatus.notForSale:
        return 'Dieser Vogel steht aktuell nicht zum Verkauf.';
      case SaleStatus.listed:
        return 'Dieser Vogel ist zum Verkauf angeboten.';
      case SaleStatus.reserved:
        return 'Dieser Vogel ist reserviert.';
      case SaleStatus.sold:
        return 'Dieser Vogel wurde verkauft.';
    }
  }
}

@freezed
abstract class Bird with _$Bird, Searchable {
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory Bird({
    required BirdId id,

    // Audit
    DateTime? created,
    DateTime? updated,

    // Identity
    String? ringNumber,
    SpeciesId? speciesId,
    ColorId? colorId,
    ContactId? ownerId,
    ContactId? breederId,

    // Sex & parents
    @Default(Sex.unknown) Sex sex,
    BirdId? fatherId,
    BirdId? motherId,

    // Housing & brood
    CageId? cageId,
    BroodId? broodId,

    // Lifecycle
    DateTime? laidAt,
    DateTime? hatchedAt,
    DateTime? fledgedAt,
    DateTime? bornAt,
    DateTime? diedAt,

    /// What the bird died of, if known. Only meaningful with [diedAt].
    String? deathCause,

    // Commerce
    @Default(SaleStatus.notForSale) SaleStatus saleStatus,
    DateTime? listedAt,
    DateTime? soldAt,
    double? askingPrice,
    double? finalPrice,
    DateTime? boughtAt,
    double? boughtPrice,
    ContactId? boughtFromId,
    ContactId? soldToId,

    // Lifecycle
    bool? unknownLifecycle,

    // Origin of a bird taken over through a bird passport.

    /// Id the bird has in the seller's records.
    ///
    /// Lets a later import recognise an ancestor that is already here.
    String? originBirdId,

    /// Records of the seller, when the passport came from an account.
    String? originWorkspaceId,

    /// Name of the breeder as the passport gave it.
    ///
    /// Used where the breeder is not one of the user's contacts, such as for
    /// ancestors.
    String? originBreeder,

    /// Whether this is a read-only ancestor brought in by a passport.
    ///
    /// External birds never count as the user's own and stay out of lists.
    @Default(false) bool isExternal,

    // Notes
    String? notes,
  }) = _Bird;

  const Bird._();

  factory Bird.fromJson(Map<String, dynamic> json) => _$BirdFromJson(json);

  /// Factory to create a new empty bird object (id is '', created/updated are null)
  factory Bird.create() => const Bird(
        id: '',
        unknownLifecycle: true,
      );

  factory Bird.fromEgg({
    required Egg egg,
  }) {
    return Bird.create().copyWith(
      ringNumber: egg.ringnumber,
      cageId: egg.cageId,
      speciesId: egg.speciesId,
      colorId: egg.colorId,
      broodId: egg.broodId,
      laidAt: egg.laidAt,
      hatchedAt: egg.hatchedAt,
      bornAt: egg.hatchedAt,
      notes: egg.notes,
      fledgedAt: egg.fledgedAt,
    );
  }

  @override
  String get searchIndex => [
        ringNumber,
        speciesResolved?.name,
        colorResolved?.name,
        cageResolved?.name,
        notes,
      ]
          .where((e) => e != null && e.trim().isNotEmpty)
          .map((e) => e!.toLowerCase())
          .join(' ');
}
