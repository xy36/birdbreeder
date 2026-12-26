import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';

/// A dated step in a bird's life, shown in the profile's life history.
enum BirdEventKind {
  laid,
  hatched,
  fledged,
  bought,
  listed,
  sold,
  broodStarted,
  died
}

/// One entry of the life history. `other` names a contact or the partner
/// bird, depending on `kind`.
typedef BirdEvent = ({BirdEventKind kind, DateTime date, String? other});

/// Everything the bird profile shows that is derived from other records.
///
/// Computed from plain resources so it can be unit tested without the
/// service locator the `…Resolved` extensions depend on.
class BirdProfileFacts {
  const BirdProfileFacts({
    required this.father,
    required this.mother,
    required this.knownGrandparents,
    required this.children,
    required this.broodCount,
    required this.runningBroodDay,
    required this.partner,
    required this.bookings,
    required this.timeline,
  });

  /// Collects the facts about [bird] for the calendar day of [now].
  factory BirdProfileFacts.of(
    Bird bird,
    BirdBreederResources resources, {
    required DateTime now,
  }) {
    final birdsById = {for (final b in resources.birds) b.id: b};
    final contactsById = {for (final c in resources.contacts) c.id: c};
    final father = birdsById[bird.fatherId];
    final mother = birdsById[bird.motherId];
    final grandparents = [
      father?.fatherId,
      father?.motherId,
      mother?.fatherId,
      mother?.motherId,
    ].where(birdsById.containsKey);

    final pairs = resources.breedingPairs
        .where((p) => p.fatherId == bird.id || p.motherId == bird.id)
        .toList();
    final pairIds = {for (final p in pairs) p.id};
    final broods = resources.broods
        .where((b) => pairIds.contains(b.breedingPair))
        .toList();
    final today = _dateOnly(now);
    final running = broods.where((b) => _isRunning(b, today)).toList()
      ..sort((a, b) => b.start!.compareTo(a.start!));
    final runningPair = running.isEmpty
        ? null
        : pairs.firstWhere((p) => p.id == running.first.breedingPair);

    Bird? partnerOf(BreedingPair? pair) => pair == null
        ? null
        : birdsById[pair.fatherId == bird.id ? pair.motherId : pair.fatherId];

    return BirdProfileFacts(
      father: father,
      mother: mother,
      knownGrandparents: grandparents.length,
      children: resources.birds
          .where((b) => b.fatherId == bird.id || b.motherId == bird.id)
          .toList()
        ..sort(_youngestFirst),
      broodCount: broods.length,
      runningBroodDay: running.isEmpty
          ? null
          : today.difference(_dateOnly(running.first.start!)).inDays + 1,
      partner: partnerOf(runningPair),
      bookings: resources.finances.where((f) => f.birdId == bird.id).toList()
        ..sort(
          (a, b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)),
        ),
      timeline: _timeline(
        bird,
        contactsById,
        [
          for (final brood in broods)
            if (brood.start != null)
              (
                start: brood.start!,
                partner: partnerOf(
                  pairs.firstWhere((p) => p.id == brood.breedingPair),
                )?.ringNumber,
              ),
        ],
      ),
    );
  }

  final Bird? father;
  final Bird? mother;

  /// How many of the four grandparents are recorded.
  final int knownGrandparents;

  /// Every bird with this bird as father or mother.
  final List<Bird> children;

  /// Broods of all pairs this bird belongs to.
  final int broodCount;

  /// Day of the brood running right now, if any.
  final int? runningBroodDay;

  /// The partner in the running brood.
  final Bird? partner;

  /// Bookings linked to this bird, newest first.
  final List<Finance> bookings;

  /// Life history, newest first.
  final List<BirdEvent> timeline;

  static List<BirdEvent> _timeline(
    Bird bird,
    Map<String, Contact> contactsById,
    List<({DateTime start, String? partner})> broods,
  ) {
    String? nameOf(String? id) {
      final contact = contactsById[id];
      if (contact == null) return null;
      final name = [contact.firstName, contact.lastName]
          .whereType<String>()
          .where((part) => part.trim().isNotEmpty)
          .join(' ');
      return name.isEmpty ? null : name;
    }

    BirdEvent? event(BirdEventKind kind, DateTime? date, [String? other]) =>
        date == null ? null : (kind: kind, date: date, other: other);

    return [
      event(BirdEventKind.laid, bird.laidAt),
      event(BirdEventKind.hatched, bird.hatchedAt ?? bird.bornAt),
      event(BirdEventKind.fledged, bird.fledgedAt),
      event(BirdEventKind.bought, bird.boughtAt, nameOf(bird.boughtFromId)),
      if (bird.saleStatus != SaleStatus.notForSale)
        event(BirdEventKind.listed, bird.listedAt),
      event(BirdEventKind.sold, bird.soldAt, nameOf(bird.soldToId)),
      for (final brood in broods)
        event(BirdEventKind.broodStarted, brood.start, brood.partner),
      event(BirdEventKind.died, bird.diedAt),
    ].whereType<BirdEvent>().toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  static bool _isRunning(Brood brood, DateTime today) {
    final start = brood.start;
    if (start == null || _dateOnly(start).isAfter(today)) return false;
    final end = brood.end;
    return end == null || !_dateOnly(end).isBefore(today);
  }

  static DateTime _dateOnly(DateTime date) {
    final local = date.toLocal();
    return DateTime(local.year, local.month, local.day);
  }
}

/// Youngest first, undated birds last; siblings by ring number.
int _youngestFirst(Bird a, Bird b) {
  final (bornA, bornB) = (a.effectiveBornAt, b.effectiveBornAt);
  if ((bornA == null) != (bornB == null)) return bornA == null ? 1 : -1;
  final byAge = bornA == null ? 0 : bornB!.compareTo(bornA);
  return byAge != 0
      ? byAge
      : (a.ringNumber ?? '').compareTo(b.ringNumber ?? '');
}
