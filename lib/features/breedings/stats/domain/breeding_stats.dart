import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'breeding_stats.freezed.dart';

/// What came of a set of clutches, egg by egg, and the rates derived from it.
///
/// Each rate only counts eggs whose outcome at that step is known: an egg
/// still being incubated has not failed to hatch, and a chick still in the
/// nest has not failed to fledge. Counting them would make every running
/// season look worse than it is.
@freezed
abstract class BreedingTally with _$BreedingTally {
  /// Creates a tally from raw counts.
  const factory BreedingTally({
    /// Number of clutches (broods).
    @Default(0) int clutches,

    /// Eggs laid.
    @Default(0) int laid,

    /// Eggs known to be fertile: candled as fertile, hatched or died in the
    /// shell.
    @Default(0) int fertile,

    /// Eggs candled as infertile.
    @Default(0) int infertile,

    /// Chicks hatched.
    @Default(0) int hatched,

    /// Fertile eggs that died before hatching.
    @Default(0) int diedInShell,

    /// Young that left the nest.
    @Default(0) int fledged,

    /// Chicks that died before fledging.
    @Default(0) int diedInNest,
  }) = _BreedingTally;

  const BreedingTally._();

  /// Tallies the [eggs] of one clutch.
  factory BreedingTally.ofClutch(Iterable<Egg> eggs) {
    var tally = const BreedingTally(clutches: 1);
    for (final egg in eggs) {
      tally += BreedingTally._ofEgg(egg);
    }
    return tally;
  }

  /// Sorts one egg into the counts. The milestone dates are the source of
  /// truth, as in the rest of the app; a stocked bird has hatched and
  /// fledged even when those dates were never entered.
  factory BreedingTally._ofEgg(Egg egg) {
    final fledged = egg.fledgedAt != null || egg.birdId != null;
    final hatched = fledged || egg.hatchedAt != null;
    final died = egg.diedAt != null;
    final infertile = !hatched && egg.unfertilizedAt != null;
    final diedInShell = died && !hatched && !infertile;
    final fertile = hatched || egg.fertilizedAt != null || diedInShell;
    return BreedingTally(
      laid: 1,
      fertile: fertile ? 1 : 0,
      infertile: infertile ? 1 : 0,
      hatched: hatched ? 1 : 0,
      diedInShell: diedInShell ? 1 : 0,
      fledged: fledged ? 1 : 0,
      diedInNest: died && hatched && !fledged ? 1 : 0,
    );
  }

  /// Share of candled eggs that were fertile, or null before any candling.
  double? get fertilityRate => _rate(fertile, fertile + infertile);

  /// Share of fertile eggs that hatched, among those whose incubation is
  /// over.
  double? get hatchRate => _rate(hatched, hatched + diedInShell);

  /// Share of chicks that fledged, among those that have left the nest one
  /// way or another.
  double? get rearingRate => _rate(fledged, fledged + diedInNest);

  /// Young fledged per clutch, or null without clutches.
  double? get fledgedPerClutch => clutches == 0 ? null : fledged / clutches;

  /// Whether any egg was laid.
  bool get isEmpty => laid == 0;

  static double? _rate(int part, int whole) => whole == 0 ? null : part / whole;

  /// The counts of both tallies added up.
  BreedingTally operator +(BreedingTally other) => BreedingTally(
        clutches: clutches + other.clutches,
        laid: laid + other.laid,
        fertile: fertile + other.fertile,
        infertile: infertile + other.infertile,
        hatched: hatched + other.hatched,
        diedInShell: diedInShell + other.diedInShell,
        fledged: fledged + other.fledged,
        diedInNest: diedInNest + other.diedInNest,
      );
}

/// A pair's results in the season being looked at.
typedef PairResult = ({BreedingPair pair, BreedingTally tally});

/// A season's results of one pair.
typedef SeasonResult = ({int year, BreedingTally tally});

/// Breeding results of the whole stock, by pair and by season.
///
/// A clutch belongs to the season (calendar year) it was started in, or
/// when no start is recorded, the year its first egg was laid.
class BreedingStats {
  const BreedingStats._(this._clutches, this._pairs);

  /// Evaluates every clutch in [resources].
  factory BreedingStats.from(BirdBreederResources resources) {
    final eggsByBrood = <String, List<Egg>>{};
    for (final egg in resources.eggs) {
      (eggsByBrood[egg.broodId] ??= []).add(egg);
    }
    final clutches = <_Clutch>[];
    for (final brood in resources.broods) {
      final pairId = brood.breedingPair;
      final eggs = eggsByBrood[brood.id] ?? const [];
      final year = _seasonOf(brood, eggs);
      if (pairId == null || year == null) continue;
      clutches.add(
        (pairId: pairId, year: year, tally: BreedingTally.ofClutch(eggs)),
      );
    }
    return BreedingStats._(
      clutches,
      {for (final pair in resources.breedingPairs) pair.id: pair},
    );
  }

  final List<_Clutch> _clutches;
  final Map<String, BreedingPair> _pairs;

  static int? _seasonOf(Brood brood, List<Egg> eggs) {
    final start = brood.start;
    if (start != null) return start.toLocal().year;
    if (eggs.isEmpty) return null;
    return eggs
        .map((e) => e.laidAt)
        .reduce((a, b) => a.isBefore(b) ? a : b)
        .toLocal()
        .year;
  }

  /// Seasons with at least one clutch, latest first.
  List<int> get years =>
      (_clutches.map((c) => c.year).toSet().toList()..sort()).reversed.toList();

  /// Whether no clutch is recorded at all.
  bool get isEmpty => _clutches.isEmpty;

  /// All pairs together in [year], or in every season when null.
  BreedingTally total({int? year}) => _sum(
        _clutches.where((c) => year == null || c.year == year),
      );

  /// Every pair with a clutch in [year] (or ever, when null), the most
  /// fledged young first.
  List<PairResult> pairs({int? year}) {
    final byPair = <String, BreedingTally>{};
    for (final clutch in _clutches) {
      if (year != null && clutch.year != year) continue;
      byPair[clutch.pairId] =
          (byPair[clutch.pairId] ?? const BreedingTally()) + clutch.tally;
    }
    final results = [
      for (final MapEntry(key: id, value: tally) in byPair.entries)
        if (_pairs[id] case final pair?) (pair: pair, tally: tally),
    ]..sort(_byOutcome);
    return results;
  }

  /// The seasons of the pair with [pairId], latest first.
  List<SeasonResult> seasonsOf(String pairId) {
    final byYear = <int, BreedingTally>{};
    for (final clutch in _clutches.where((c) => c.pairId == pairId)) {
      byYear[clutch.year] =
          (byYear[clutch.year] ?? const BreedingTally()) + clutch.tally;
    }
    final years = byYear.keys.toList()..sort((a, b) => b.compareTo(a));
    return [for (final year in years) (year: year, tally: byYear[year]!)];
  }

  static BreedingTally _sum(Iterable<_Clutch> clutches) => clutches.fold(
        const BreedingTally(),
        (sum, clutch) => sum + clutch.tally,
      );

  /// More young first; among equals, the pair that needed fewer eggs.
  static int _byOutcome(PairResult a, PairResult b) {
    final byFledged = b.tally.fledged.compareTo(a.tally.fledged);
    if (byFledged != 0) return byFledged;
    return a.tally.laid.compareTo(b.tally.laid);
  }
}

typedef _Clutch = ({String pairId, int year, BreedingTally tally});
