import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/bird_color_extension.dart';
import 'package:birdbreeder/core/extensions/brood_extension.dart';
import 'package:birdbreeder/core/extensions/cage_extension.dart';
import 'package:birdbreeder/core/extensions/species_extension.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/authentication/i_authentication_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';

extension BirdsExtension on Bird {
  bool filter(String filter) {
    final isRingNumberMatch =
        ringNumber?.toLowerCase().contains(filter.toLowerCase()) ?? false;
    final isColorMatch =
        colorResolved?.name?.toLowerCase().contains(filter.toLowerCase()) ??
            false;
    final isSpeciesMatch =
        speciesResolved?.name?.toLowerCase().contains(filter.toLowerCase()) ??
            false;

    final isCageMatch =
        cageResolved?.name?.toLowerCase().contains(filter.toLowerCase()) ??
            false;

    return isRingNumberMatch || isColorMatch || isSpeciesMatch || isCageMatch;
  }

  /// Sets the owner to the current user's contact.
  ///
  /// Remote mode uses the logged-in user's linked contact. In local mode
  /// there is no logged-in user, so it falls back to the contact flagged as
  /// app user — the same contact the birds overview filters on by default.
  Bird addUserAsOwner() {
    return copyWith(
      ownerId: s1<IAuthenticationService>()
              .currentUser()
              .asValue
              ?.value
              ?.contactId ??
          _birdBreederResources().contacts.appUser?.id,
    );
  }

  BirdBreederResources Function() get _birdBreederResources =>
      () => s1.get<BirdBreederCubit>().state.birdBreederResources;

  Species? get speciesResolved => speciesId == null
      ? null
      : _birdBreederResources().species.findById(speciesId!);

  Cage? get cageResolved =>
      cageId == null ? null : _birdBreederResources().cages.findById(cageId!);

  Contact? get ownerResolved => ownerId == null
      ? null
      : _birdBreederResources().contacts.findById(ownerId!);

  Contact? get boughtFromResolved => boughtFromId == null
      ? null
      : _birdBreederResources().contacts.findById(boughtFromId!);

  Contact? get soldToResolved => soldToId == null
      ? null
      : _birdBreederResources().contacts.findById(soldToId!);

  Contact? get breederResolved => breederId == null
      ? null
      : _birdBreederResources().contacts.findById(breederId!);

  BirdColor? get colorResolved => colorId == null
      ? null
      : _birdBreederResources().colors.findById(colorId!);

  Bird? get fatherResolved => fatherId == null
      ? null
      : _birdBreederResources().birds.findById(fatherId!);

  Bird? get motherResolved => motherId == null
      ? null
      : _birdBreederResources().birds.findById(motherId!);

  Brood? get broodResolved => broodId == null
      ? null
      : _birdBreederResources().broods.findById(broodId!);

  List<Bird> get childrenResolved {
    return _birdBreederResources()
        .birds
        .where((e) => id == e.fatherId || id == e.motherId)
        .toList();
  }

  /// This bird's photos, ordered by [BirdImage.position].
  List<BirdImage> get imagesResolved {
    return _birdBreederResources()
        .birdImages
        .where((i) => i.birdId == id)
        .sortedBy((i) => i.position);
  }

  InbreedingCalculator get _inbreedingCalculator => InbreedingCalculator(
        resolve: (id) =>
            id == null ? null : _birdBreederResources().birds.findById(id),
      );

  /// Wright inbreeding coefficient of this bird (coancestry of its parents).
  InbreedingResult get inbreedingResult => _inbreedingCalculator.forBird(this);

  DateTime? get effectiveBornAt => hatchedAt ?? laidAt ?? fledgedAt ?? bornAt;

  bool changed<T>(Bird? initial, T? Function(Bird) pick) {
    if (initial == null) return false;
    final a = pick(this);
    final b = pick(initial);
    // einfache Equality – bei Collections ggf. DeepCollectionEquality nutzen
    return a != b;
  }

  /// Canonical indicator that a bird has been sold.
  ///
  /// `saleStatus` is the single source of truth; `soldAt`/`soldToId` are
  /// metadata captured alongside a sale, not the truth flag.
  bool get isSold => saleStatus == SaleStatus.sold;

  /// Canonical indicator that a bird is owned by the current user.
  bool get isOwn => ownerResolved?.isAppUser ?? false;

  // getter for birds that are alive and owned by me
  bool get isOwnAndAlive {
    // only true if owner is me and bird is not sold and not deceased
    if (!isOwn || isExternal) return false;
    final isAlive = diedAt == null;
    return !isSold && isAlive;
  }
}

extension BirdsListExtension on List<Bird> {
  // filter for birds that are alive and owned by me
  List<Bird> get relevantBirds {
    return where((b) => b.isOwnAndAlive).toList();
  }

  List<Bird> filter(String filter) {
    return where((element) => element.filter(filter)).toList();
  }

  Bird? findById(String id) {
    return firstOrNullWhere((element) => element.id == id);
  }
}

/// Wright inbreeding coefficient of a hypothetical offspring of [sire] and
/// [dam], resolved against the current bird resources.
InbreedingResult inbreedingForPair(Bird sire, Bird dam) {
  final birds = s1.get<BirdBreederCubit>().state.birdBreederResources.birds;
  return InbreedingCalculator(
    resolve: (id) => id == null ? null : birds.findById(id),
  ).forOffspring(sire, dam);
}
