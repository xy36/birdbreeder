import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/shared/utils/natural_compare.dart';

/// Living birds that belong to another contact without being marked as sold.
///
/// Older records often note a sale only by a changed owner. Those birds can
/// be taken over as sold; birds the user did not breed may also be someone
/// else's ancestors and are kept apart.
class ForeignBirds {
  const ForeignBirds._({required this.bred, required this.others});

  /// Finds them in [resources], limited to [onlyIds] if given.
  factory ForeignBirds.from(
    BirdBreederResources resources, {
    Set<String>? onlyIds,
  }) {
    final me = resources.contacts.appUser?.id;
    final contacts = {for (final contact in resources.contacts) contact.id};
    final foreign = [
      if (me != null)
        for (final bird in resources.birds)
          if (bird.ownerId != me &&
              contacts.contains(bird.ownerId) &&
              !bird.isExternal &&
              bird.diedAt == null &&
              bird.saleStatus != SaleStatus.sold &&
              (onlyIds?.contains(bird.id) ?? true))
            bird,
    ]..sort((a, b) => naturalCompare(a.ringNumber ?? '', b.ringNumber ?? ''));
    return ForeignBirds._(
      bred: foreign.where((bird) => bird.breederId == me).toList(),
      others: foreign.where((bird) => bird.breederId != me).toList(),
    );
  }

  /// Birds the user bred, so most likely sold.
  final List<Bird> bred;

  /// Birds with another or no breeder.
  final List<Bird> others;

  /// How many there are.
  int get count => bred.length + others.length;

  /// Whether there are none.
  bool get isEmpty => count == 0;

  /// [bird] as the app records a sale: the owner so far is the buyer, and
  /// the bird stays in the records of [me] without a cage.
  ///
  /// The date of the sale is unknown and stays empty.
  static Bird asSold(Bird bird, {required String me}) => bird.copyWith(
        saleStatus: SaleStatus.sold,
        soldToId: bird.soldToId ?? bird.ownerId,
        ownerId: me,
        cageId: null,
      );
}
