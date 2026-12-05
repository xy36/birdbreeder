import 'package:birdbreeder/core/extensions/egg_extension.dart';
import 'package:birdbreeder/features/home/domain/breeding_calendar.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';

/// A task at the nest that a reminder points to.
enum ReminderKind {
  /// Hold the egg against a light to see whether it is fertile.
  candling,

  /// The egg should hatch.
  hatch,

  /// The chick's legs are still small enough to slip a closed ring on.
  ringing,

  /// The chick should leave the nest.
  fledge,
}

/// One task for one egg on one day.
typedef BreedingReminder = ({
  ReminderKind kind,
  DateTime date,
  Egg egg,
  BreedingPair? pair,
});

/// All reminders of one calendar day, delivered as a single notification so
/// a busy breeding season does not flood the phone.
typedef ReminderDigest = ({DateTime date, List<BreedingReminder> reminders});

/// Derives the upcoming nest tasks from the stock.
abstract final class BreedingReminderPlanner {
  /// Reminders from the calendar day of [now] for [days] days, grouped per
  /// day and in date order. Days without a task are left out.
  static List<ReminderDigest> plan(
    BirdBreederResources resources,
    ReminderSettings settings, {
    required DateTime now,
    int days = 14,
  }) {
    if (!settings.enabled) return const [];
    final today = BreedingCalendar.dateOnly(now);
    final end = today.add(Duration(days: days));
    final byDay = <DateTime, List<BreedingReminder>>{};
    for (final reminder in all(resources, settings)) {
      if (reminder.date.isBefore(today) || !reminder.date.isBefore(end)) {
        continue;
      }
      (byDay[reminder.date] ??= []).add(reminder);
    }
    final dates = byDay.keys.toList()..sort();
    return [for (final date in dates) (date: date, reminders: byDay[date]!)];
  }

  /// Every task the kinds switched on in [settings] lead to, past ones
  /// included, ignoring whether reminders are enabled at all.
  ///
  /// A task only exists while its egg is still in the state that calls for
  /// it (an egg is candled while it is merely laid, a chick ringed while it
  /// has no ring number), so a past date means the task is still open.
  static Iterable<BreedingReminder> all(
    BirdBreederResources resources,
    ReminderSettings settings,
  ) sync* {
    final pairsById = {for (final p in resources.breedingPairs) p.id: p};
    final broodsById = {for (final b in resources.broods) b.id: b};
    final birdsById = {for (final b in resources.birds) b.id: b};
    final speciesById = {for (final s in resources.species) s.id: s};

    for (final egg in resources.eggs) {
      final pair = pairsById[broodsById[egg.broodId]?.breedingPair];
      final species =
          speciesById[egg.speciesId ?? birdsById[pair?.motherId]?.speciesId];
      BreedingReminder at(ReminderKind kind, DateTime from, int offset) => (
            kind: kind,
            date: BreedingCalendar.dateOnly(from).add(Duration(days: offset)),
            egg: egg,
            pair: pair,
          );

      final incubationDays = species?.incubationDays;
      final fledgeDays = species?.fledgeDays;
      final hatchedAt = egg.hatchedAt;
      switch (egg.effectiveStatus) {
        case EggStatus.laid:
          if (settings.candling) {
            yield at(ReminderKind.candling, egg.laidAt, settings.candlingDay);
          }
          if (settings.hatch && incubationDays != null) {
            yield at(ReminderKind.hatch, egg.laidAt, incubationDays);
          }
        case EggStatus.fertilized:
          if (settings.hatch && incubationDays != null) {
            yield at(ReminderKind.hatch, egg.laidAt, incubationDays);
          }
        case EggStatus.hatched when hatchedAt != null:
          if (settings.ringing && (egg.ringnumber?.trim() ?? '').isEmpty) {
            yield at(ReminderKind.ringing, hatchedAt, settings.ringingDay);
          }
          if (settings.fledge && fledgeDays != null) {
            yield at(ReminderKind.fledge, hatchedAt, fledgeDays);
          }
        case EggStatus.hatched ||
              EggStatus.unfertilized ||
              EggStatus.fledged ||
              EggStatus.inStock ||
              EggStatus.dead ||
              EggStatus.unknown:
          break;
      }
    }
  }
}
