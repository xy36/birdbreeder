import 'package:birdbreeder/core/extensions/egg_extension.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';

/// What is expected to happen to an egg on a calendar day.
enum BreedingEventKind {
  /// The egg is still incubating and should hatch.
  hatch,

  /// The chick has hatched and should leave the nest.
  fledge,
}

/// One dated milestone of an egg, derived from the species' periods.
typedef BreedingEvent = ({
  BreedingEventKind kind,
  DateTime date,
  Egg egg,
  BreedingPair? pair,
});

/// Upcoming hatch and fledge dates of all eggs, computed from raw resources.
///
/// Dates come from the lay or hatch date plus the incubation or fledge period
/// of the egg's species (falling back to the mother's species). Eggs whose
/// species has no period set are left out, since no date can be derived.
class BreedingCalendar {
  const BreedingCalendar(this.events);

  /// Builds the calendar for [now]; events older than [overdueDays] are
  /// dropped because an egg that late was most likely not updated.
  factory BreedingCalendar.from(
    BirdBreederResources resources, {
    required DateTime now,
    int overdueDays = 14,
  }) {
    final today = dateOnly(now);
    final pairsById = {for (final p in resources.breedingPairs) p.id: p};
    final broodsById = {for (final b in resources.broods) b.id: b};
    final birdsById = {for (final b in resources.birds) b.id: b};
    final speciesById = {for (final s in resources.species) s.id: s};

    BreedingPair? pairOf(Egg egg) =>
        pairsById[broodsById[egg.broodId]?.breedingPair];

    final events = <BreedingEvent>[];
    for (final egg in resources.eggs) {
      final pair = pairOf(egg);
      final species =
          speciesById[egg.speciesId ?? birdsById[pair?.motherId]?.speciesId];
      final event = _eventOf(
        egg,
        incubationDays: species?.incubationDays,
        fledgeDays: species?.fledgeDays,
      );
      if (event == null) continue;
      final (kind, date) = event;
      if (today.difference(date).inDays > overdueDays) continue;
      events.add((kind: kind, date: date, egg: egg, pair: pair));
    }
    events.sort((a, b) => a.date.compareTo(b.date));
    return BreedingCalendar(events);
  }

  /// All events, earliest first.
  final List<BreedingEvent> events;

  /// Events on the calendar day of [day].
  List<BreedingEvent> on(DateTime day) {
    final target = dateOnly(day);
    return events.where((e) => e.date == target).toList();
  }

  /// The next milestone of [egg], or null when it has none to come.
  static (BreedingEventKind, DateTime)? _eventOf(
    Egg egg, {
    required int? incubationDays,
    required int? fledgeDays,
  }) {
    switch (egg.effectiveStatus) {
      case EggStatus.laid || EggStatus.fertilized:
        if (incubationDays == null) return null;
        return (
          BreedingEventKind.hatch,
          dateOnly(egg.laidAt).add(Duration(days: incubationDays)),
        );
      case EggStatus.hatched:
        final hatchedAt = egg.hatchedAt;
        if (fledgeDays == null || hatchedAt == null) return null;
        return (
          BreedingEventKind.fledge,
          dateOnly(hatchedAt).add(Duration(days: fledgeDays)),
        );
      case EggStatus.unfertilized ||
            EggStatus.fledged ||
            EggStatus.inStock ||
            EggStatus.dead ||
            EggStatus.unknown:
        return null;
    }
  }

  /// The local calendar day of [date] at midnight.
  static DateTime dateOnly(DateTime date) {
    final local = date.toLocal();
    return DateTime(local.year, local.month, local.day);
  }
}
