import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:collection/collection.dart';

/// What importing a passport would do with the buyer's records.
///
/// Built without side effects, so the preview can show it and the buyer can
/// adjust the choices before anything is written.
class PassportImportPlan {
  /// Works out the plan for [passport] against the buyer's [resources].
  factory PassportImportPlan.of(
    BirdPassport passport,
    BirdBreederResources resources,
  ) {
    final local = resources.birds;
    final known = <String, Bird>{};
    final suggested = <String, Bird>{};
    for (final bird in passport.allBirds) {
      final exact = local.firstWhereOrNull(
        (b) => b.originBirdId == bird.originId || b.id == bird.originId,
      );
      if (exact != null) {
        known[bird.originId] = exact;
      } else if (bird != passport.bird) {
        final same = _sameRing(bird, local, resources);
        if (same != null) suggested[bird.originId] = same;
      }
    }
    return PassportImportPlan._(
      passport: passport,
      known: known,
      suggested: suggested,
      species: _match(
        passport.allBirds.map((b) => b.speciesName),
        {for (final s in resources.species) s.name: s.id},
      ),
      colors: _match(
        passport.allBirds.map((b) => b.colorName),
        {for (final c in resources.colors) c.name: c.id},
      ),
      seller: matchBreeder(passport.manifest.seller, resources.contacts),
    );
  }

  PassportImportPlan._({
    required this.passport,
    required this.known,
    required this.suggested,
    required this.species,
    required this.colors,
    required this.seller,
  });

  /// The passport being imported.
  final BirdPassport passport;

  /// Passport birds the buyer already has, by origin id.
  ///
  /// They were imported before or bred by the buyer; they are reused as they
  /// are.
  final Map<String, Bird> known;

  /// Ancestors that look like a bird of the buyer: same ring number and
  /// species. The buyer decides whether to link them.
  final Map<String, Bird> suggested;

  /// Species names mapped to the buyer's species id, or null for new ones.
  final Map<String, String?> species;

  /// Colour names mapped to the buyer's colour id, or null for new ones.
  final Map<String, String?> colors;

  /// The buyer's contact that looks like the seller, if any.
  final Contact? seller;

  /// The buyer's copy of the main bird, if there is one.
  Bird? get existingBird => known[passport.bird.originId];

  /// Whether the main bird is already one of the buyer's own birds.
  ///
  /// Importing again would only duplicate it.
  bool get isAlreadyImported => !(existingBird?.isExternal ?? true);

  /// Whether the main bird is here as an ancestor and will be taken over.
  bool get takesOverAncestor => existingBird?.isExternal ?? false;

  /// Ancestors the import adds, given the suggestions the buyer [linked].
  int newAncestors(Set<String> linked) => passport.ancestors
      .where(
        (a) => !known.containsKey(a.originId) && !linked.contains(a.originId),
      )
      .length;

  static Bird? _sameRing(
    PassportBird bird,
    List<Bird> local,
    BirdBreederResources resources,
  ) {
    final ring = _key(bird.ringNumber);
    if (ring.isEmpty) return null;
    final species = _key(bird.speciesName);
    return local.firstWhereOrNull((b) {
      if (_key(b.ringNumber) != ring) return false;
      if (species.isEmpty) return true;
      final name =
          resources.species.firstWhereOrNull((s) => s.id == b.speciesId)?.name;
      return name == null || _key(name) == species;
    });
  }

  static Map<String, String?> _match(
    Iterable<String?> names,
    Map<String?, String> existing,
  ) {
    final byKey = {
      for (final entry in existing.entries)
        if (_key(entry.key).isNotEmpty) _key(entry.key): entry.value,
    };
    return {
      for (final name in names)
        if (_key(name).isNotEmpty) name!.trim(): byKey[_key(name)],
    };
  }

  /// The contact that most likely is [seller]: same breeder number first,
  /// then same name. The own contact never matches.
  static Contact? matchBreeder(PassportSeller? seller, List<Contact> contacts) {
    if (seller == null) return null;
    final number = _key(seller.breederNumber);
    final name = _key(seller.name);
    return contacts.firstWhereOrNull(
          (c) => !c.isAppUser && number.isNotEmpty && _key(c.number) == number,
        ) ??
        contacts.firstWhereOrNull(
          (c) =>
              !c.isAppUser &&
              name.isNotEmpty &&
              _key('${c.firstName ?? ''} ${c.lastName ?? ''}') == name,
        );
  }

  static String _key(String? value) =>
      (value ?? '').trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
}

/// How the buyer records the seller.
sealed class SellerChoice {
  const SellerChoice();
}

/// Add the seller as a new contact.
final class NewSellerContact extends SellerChoice {
  /// Creates the choice.
  const NewSellerContact();
}

/// Use one of the buyer's contacts.
final class ExistingSellerContact extends SellerChoice {
  /// Creates the choice for [contactId].
  const ExistingSellerContact(this.contactId);

  /// The buyer's contact.
  final String contactId;
}

/// Do not record the seller.
final class NoSellerContact extends SellerChoice {
  /// Creates the choice.
  const NoSellerContact();
}

/// What the buyer decided in the preview.
class PassportImportChoices {
  /// Creates the buyer's choices.
  const PassportImportChoices({
    required this.seller,
    this.linked = const {},
    this.expenseCategoryId,
    this.expenseTitle = '',
  });

  /// Suggested matches the buyer accepted, by origin id.
  final Set<String> linked;

  /// How the seller is recorded.
  final SellerChoice seller;

  /// Category of the expense to book, or null to book none (B-36).
  final String? expenseCategoryId;

  /// Title of the booked expense.
  final String expenseTitle;
}
