import 'dart:math';

import 'package:birdbreeder/core/extensions/egg_extension.dart';
import 'package:birdbreeder/features/home/domain/breeding_calendar.dart';
import 'package:birdbreeder/features/reminders/domain/breeding_reminders.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';

/// An egg that is still being incubated, with its expected hatch date.
/// `clutchSize` counts every egg of its brood, for "egg 1 of 4".
/// `clutchSize` counts every egg of its brood, so a card can say "egg 1 of 4".
typedef ExpectedHatch = ({
  Egg egg,
  BreedingPair? pair,
  DateTime date,
  int clutchSize,
});

/// Where a running brood stands.
enum BroodPhase {
  /// Eggs are incubating and not yet due, or none are laid so far.
  incubating,

  /// Eggs are still incubating although the incubation period has passed.
  hatchOverdue,

  /// Every egg is settled and chicks are in the nest.
  rearing,

  /// Every egg is settled and no chick is left in the nest, so the brood
  /// could be ended.
  finished,
}

/// A brood that is currently running.
typedef RunningBrood = ({
  Brood brood,
  BreedingPair? pair,
  BroodPhase phase,
  int day,
  int incubatingEggs,
  int chicks,
  int? incubationDays,
  int hatchOverdueDays,
  int? rearingDay,
  int? fledgeDays,
});

/// One open nest task: what to do for which eggs of a pair.
///
/// All eggs of a pair waiting for the same task are grouped, so a clutch
/// reads as one line; `date` is the day the earliest of them was due.
typedef HomeTask = ({
  ReminderKind kind,
  DateTime date,
  BreedingPair? pair,
  List<Egg> eggs,
});

/// What the "Today" page shows, computed from the raw resources.
///
/// Kept free of widgets and service lookups so it can be unit tested with
/// plain data.
class HomeSummary {
  const HomeSummary({
    required this.birdsInStock,
    required this.birdsForSale,
    required this.activePairs,
    required this.eggsIncubating,
    required this.monthNet,
    required this.expectedHatches,
    required this.hatchesThisWeek,
    required this.runningBroods,
    required this.tasks,
  });

  /// Builds the summary for [now].
  ///
  /// Birds count as the user's when [appUserId] owns them or no owner is set,
  /// matching the default filter of the bird list. [reminderSettings] supply
  /// the candling and ringing days; the page lists every kind of task
  /// whether or not its notification is switched on.
  factory HomeSummary.from(
    BirdBreederResources resources, {
    required String? appUserId,
    required DateTime now,
    ReminderSettings reminderSettings = const ReminderSettings(),
  }) {
    final today = BreedingCalendar.dateOnly(now);
    final lookup = _Lookup(resources);

    final ownBirds = resources.birds.where(
      (b) =>
          b.diedAt == null &&
          !b.isExternal &&
          b.saleStatus != SaleStatus.sold &&
          (b.ownerId == null || b.ownerId == appUserId),
    );

    final incubating = resources.eggs.where(_isIncubating).toList();

    final hatches = <ExpectedHatch>[
      for (final egg in incubating)
        if (lookup.speciesOf(egg)?.incubationDays case final days?)
          (
            egg: egg,
            pair: lookup.pairOf(egg),
            date:
                BreedingCalendar.dateOnly(egg.laidAt).add(Duration(days: days)),
            clutchSize: lookup.eggsByBrood[egg.broodId]?.length ?? 1,
          ),
    ]..sort((a, b) => a.date.compareTo(b.date));

    final running = <RunningBrood>[
      for (final brood in resources.broods)
        if (_isRunning(brood, today)) _runningBrood(brood, lookup, today),
    ]..sort((a, b) => b.brood.start!.compareTo(a.brood.start!));

    return HomeSummary(
      birdsInStock: ownBirds.length,
      birdsForSale:
          ownBirds.where((b) => b.saleStatus == SaleStatus.listed).length,
      activePairs: resources.breedingPairs
          .where((p) => p.status == BreedingPairStatus.active)
          .length,
      eggsIncubating: incubating.length,
      monthNet: _monthNet(resources, now),
      expectedHatches: hatches.where((h) => h.date.isAfter(today)).toList(),
      hatchesThisWeek: hatches.where((h) {
        final days = h.date.difference(today).inDays;
        return days >= 0 && days < 7;
      }).length,
      runningBroods: running,
      tasks: _tasks(resources, reminderSettings, today),
    );
  }

  /// How long a task stays on the page after its day; older ones were most
  /// likely just not recorded, like in the breeding calendar.
  static const overdueDays = 14;

  final int birdsInStock;
  final int birdsForSale;
  final int activePairs;
  final int eggsIncubating;

  /// Income minus expenses booked in the calendar month of `now`.
  final double monthNet;

  /// Incubating eggs expected to hatch after today, soonest first.
  ///
  /// Hatches due today or overdue are [tasks] instead.
  final List<ExpectedHatch> expectedHatches;

  /// Eggs expected to hatch today or within the next six days.
  final int hatchesThisWeek;

  /// Broods that have started and not ended, newest first.
  final List<RunningBrood> runningBroods;

  /// Nest tasks due today or overdue by at most [overdueDays], the most
  /// overdue first.
  final List<HomeTask> tasks;

  static RunningBrood _runningBrood(
    Brood brood,
    _Lookup lookup,
    DateTime today,
  ) {
    final pair = lookup.pairsById[brood.breedingPair];
    final eggs = lookup.eggsByBrood[brood.id] ?? const <Egg>[];
    final species = eggs.isEmpty
        ? lookup.speciesOfMother(pair)
        : lookup.speciesOf(eggs.first);
    final incubationDays = species?.incubationDays;
    final day =
        today.difference(BreedingCalendar.dateOnly(brood.start!)).inDays + 1;
    final incubating = eggs.where(_isIncubating).toList();
    // Measured per egg from its lay date, like the hatch task, rather than
    // from the brood start, which can be days before the first egg.
    final hatchOverdueDays = incubating.fold(0, (latest, egg) {
      final days = lookup.speciesOf(egg)?.incubationDays;
      if (days == null) return latest;
      final due =
          BreedingCalendar.dateOnly(egg.laidAt).add(Duration(days: days));
      return max(latest, today.difference(due).inDays);
    });
    final chicks =
        eggs.where((e) => e.effectiveStatus == EggStatus.hatched).toList();
    final firstHatch = chicks
        .map((e) => e.hatchedAt)
        .nonNulls
        .map(BreedingCalendar.dateOnly)
        .fold<DateTime?>(
          null,
          (first, date) => first == null || date.isBefore(first) ? date : first,
        );

    final phase = switch ((incubating.length, chicks.length)) {
      (> 0, _) when hatchOverdueDays > 0 => BroodPhase.hatchOverdue,
      (> 0, _) => BroodPhase.incubating,
      (_, > 0) => BroodPhase.rearing,
      _ when eggs.isEmpty => BroodPhase.incubating,
      _ => BroodPhase.finished,
    };

    return (
      brood: brood,
      pair: pair,
      phase: phase,
      day: day,
      incubatingEggs: incubating.length,
      chicks: chicks.length,
      incubationDays: incubationDays,
      hatchOverdueDays: hatchOverdueDays,
      rearingDay:
          firstHatch == null ? null : today.difference(firstHatch).inDays + 1,
      fledgeDays: species?.fledgeDays,
    );
  }

  static List<HomeTask> _tasks(
    BirdBreederResources resources,
    ReminderSettings settings,
    DateTime today,
  ) {
    final everyKind = settings.copyWith(
      candling: true,
      hatch: true,
      ringing: true,
      fledge: true,
    );
    final groups = <(ReminderKind, String?), List<BreedingReminder>>{};
    for (final reminder in BreedingReminderPlanner.all(resources, everyKind)) {
      final overdue = today.difference(reminder.date).inDays;
      if (overdue < 0 || overdue > overdueDays) continue;
      (groups[(reminder.kind, reminder.pair?.id)] ??= []).add(reminder);
    }
    final tasks = [
      for (final reminders in groups.values)
        (
          kind: reminders.first.kind,
          date: reminders
              .map((r) => r.date)
              .reduce((a, b) => a.isBefore(b) ? a : b),
          pair: reminders.first.pair,
          eggs: reminders.map((r) => r.egg).toList()
            ..sort((a, b) => a.number.compareTo(b.number)),
        ),
    ];
    return tasks
      ..sort((a, b) {
        final byDate = a.date.compareTo(b.date);
        return byDate != 0 ? byDate : a.kind.index.compareTo(b.kind.index);
      });
  }

  static bool _isIncubating(Egg egg) => switch (egg.effectiveStatus) {
        EggStatus.laid || EggStatus.fertilized => true,
        _ => false,
      };

  static bool _isRunning(Brood brood, DateTime today) {
    final start = brood.start;
    if (start == null || BreedingCalendar.dateOnly(start).isAfter(today)) {
      return false;
    }
    final end = brood.end;
    return end == null || !BreedingCalendar.dateOnly(end).isBefore(today);
  }

  static double _monthNet(BirdBreederResources resources, DateTime now) {
    final kinds = {
      for (final c in resources.financesCategories) c.id: c.kind,
    };
    var net = 0.0;
    for (final finance in resources.finances) {
      final date = finance.date;
      if (date == null || date.year != now.year || date.month != now.month) {
        continue;
      }
      net += switch (kinds[finance.categoryId]) {
        FinanceCategoryKind.income => finance.amount,
        FinanceCategoryKind.expense => -finance.amount,
        null => 0,
      };
    }
    return net;
  }
}

/// Indexes of the resources the summary looks things up in.
class _Lookup {
  _Lookup(BirdBreederResources resources)
      : pairsById = {for (final p in resources.breedingPairs) p.id: p},
        broodsById = {for (final b in resources.broods) b.id: b},
        birdsById = {for (final b in resources.birds) b.id: b},
        speciesById = {for (final s in resources.species) s.id: s},
        eggsByBrood = _groupByBrood(resources.eggs);

  final Map<String, BreedingPair> pairsById;
  final Map<String, Brood> broodsById;
  final Map<String, Bird> birdsById;
  final Map<String, Species> speciesById;
  final Map<String?, List<Egg>> eggsByBrood;

  BreedingPair? pairOf(Egg egg) =>
      pairsById[broodsById[egg.broodId]?.breedingPair];

  /// The egg's own species, falling back to the mother's, as the breeding
  /// calendar and the reminders do.
  Species? speciesOf(Egg egg) =>
      speciesById[egg.speciesId] ?? speciesOfMother(pairOf(egg));

  Species? speciesOfMother(BreedingPair? pair) =>
      speciesById[birdsById[pair?.motherId]?.speciesId];

  static Map<String?, List<Egg>> _groupByBrood(List<Egg> eggs) {
    final byBrood = <String?, List<Egg>>{};
    for (final egg in eggs) {
      (byBrood[egg.broodId] ??= []).add(egg);
    }
    return byBrood;
  }
}
