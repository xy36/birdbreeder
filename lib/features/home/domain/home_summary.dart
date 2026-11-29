import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';

/// An egg that is still being incubated, with its expected hatch date.
typedef ExpectedHatch = ({Egg egg, BreedingPair? pair, DateTime date});

/// A brood that is currently running.
typedef RunningBrood = ({
  Brood brood,
  BreedingPair? pair,
  int day,
  int eggCount,
  int? incubationDays,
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
  });

  /// Builds the summary for [now].
  ///
  /// Birds count as the user's when [appUserId] owns them or no owner is set,
  /// matching the default filter of the bird list.
  factory HomeSummary.from(
    BirdBreederResources resources, {
    required String? appUserId,
    required DateTime now,
  }) {
    final today = DateTime(now.year, now.month, now.day);
    final pairsById = {for (final p in resources.breedingPairs) p.id: p};
    final broodsById = {for (final b in resources.broods) b.id: b};
    final birdsById = {for (final b in resources.birds) b.id: b};
    final incubationBySpecies = {
      for (final s in resources.species)
        if (s.incubationDays != null) s.id: s.incubationDays!,
    };

    final ownBirds = resources.birds.where(
      (b) =>
          b.diedAt == null &&
          b.saleStatus != SaleStatus.sold &&
          (b.ownerId == null || b.ownerId == appUserId),
    );

    final incubating = resources.eggs.where(_isIncubating).toList();

    BreedingPair? pairOf(Egg egg) =>
        pairsById[broodsById[egg.broodId]?.breedingPair];

    String? speciesOf(Egg egg) =>
        egg.speciesId ?? birdsById[pairOf(egg)?.motherId]?.speciesId;

    int? incubationOf(BreedingPair? pair) =>
        incubationBySpecies[birdsById[pair?.motherId]?.speciesId];

    final hatches = <ExpectedHatch>[
      for (final egg in incubating)
        if (incubationBySpecies[speciesOf(egg)] case final days?)
          (
            egg: egg,
            pair: pairOf(egg),
            date: _dateOnly(egg.laidAt).add(Duration(days: days)),
          ),
    ]..sort((a, b) => a.date.compareTo(b.date));

    final running = <RunningBrood>[
      for (final brood in resources.broods)
        if (_isRunning(brood, today))
          (
            brood: brood,
            pair: pairsById[brood.breedingPair],
            day: today.difference(_dateOnly(brood.start!)).inDays + 1,
            eggCount: resources.eggs.where((e) => e.broodId == brood.id).length,
            incubationDays: incubationOf(pairsById[brood.breedingPair]),
          ),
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
      expectedHatches: hatches,
      hatchesThisWeek:
          hatches.where((h) => h.date.difference(today).inDays < 7).length,
      runningBroods: running,
    );
  }

  final int birdsInStock;
  final int birdsForSale;
  final int activePairs;
  final int eggsIncubating;

  /// Income minus expenses booked in the calendar month of `now`.
  final double monthNet;

  /// Incubating eggs whose species has an incubation period, soonest first.
  final List<ExpectedHatch> expectedHatches;

  /// Expected hatches due within the next seven days, overdue ones included.
  final int hatchesThisWeek;

  /// Broods that have started and not ended, newest first.
  ///
  /// `incubationDays` is the incubation period of the mother's species, so
  /// the day count can be shown as progress; null when it is unknown.
  final List<RunningBrood> runningBroods;

  static bool _isIncubating(Egg egg) =>
      egg.status == EggStatus.laid || egg.status == EggStatus.fertilized;

  static bool _isRunning(Brood brood, DateTime today) {
    final start = brood.start;
    if (start == null || _dateOnly(start).isAfter(today)) return false;
    final end = brood.end;
    return end == null || !_dateOnly(end).isBefore(today);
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

  static DateTime _dateOnly(DateTime d) {
    final local = d.toLocal();
    return DateTime(local.year, local.month, local.day);
  }
}
