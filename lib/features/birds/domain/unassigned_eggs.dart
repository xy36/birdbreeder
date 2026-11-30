import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';

/// Hatched eggs of one brood that no bird has been created from yet.
typedef EggGroup = ({Brood brood, BreedingPair? pair, List<Egg> eggs});

/// The eggs a new home-bred bird can come from.
///
/// Only hatched or fledged eggs without a linked bird are offered: an egg
/// still incubating has no chick yet, and one with a bird is already taken.
/// Groups are ordered by the newest hatch first, as the youngest chicks are
/// the ones that still need to be ringed and recorded.
class UnassignedEggs {
  const UnassignedEggs(this.groups);

  factory UnassignedEggs.from(BirdBreederResources resources) {
    final pairsById = {for (final p in resources.breedingPairs) p.id: p};
    final eggsByBrood = <String, List<Egg>>{};
    for (final egg in resources.eggs.where(_isFree)) {
      eggsByBrood.putIfAbsent(egg.broodId, () => []).add(egg);
    }
    final groups = [
      for (final brood in resources.broods)
        if (eggsByBrood[brood.id] case final eggs?)
          (
            brood: brood,
            pair: pairsById[brood.breedingPair],
            eggs: eggs..sort((a, b) => a.number.compareTo(b.number)),
          ),
    ]..sort((a, b) => _latest(b.eggs).compareTo(_latest(a.eggs)));
    return UnassignedEggs(groups);
  }

  final List<EggGroup> groups;

  int get count => groups.fold(0, (sum, g) => sum + g.eggs.length);

  /// The groups whose pair or cage matches [query] by any of [labels].
  ///
  /// [labels] turns a group into the texts a breeder would search for, such
  /// as the parents' ring numbers or the cage name.
  List<EggGroup> search(
    String query,
    Iterable<String> Function(EggGroup group) labels,
  ) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return groups;
    return groups
        .where((g) => labels(g).any((label) => label.toLowerCase().contains(q)))
        .toList();
  }

  static bool _isFree(Egg egg) =>
      egg.birdId == null &&
      (egg.status == EggStatus.hatched || egg.status == EggStatus.fledged);

  static DateTime _latest(List<Egg> eggs) => eggs
      .map((e) => e.hatchedAt ?? e.laidAt)
      .reduce((a, b) => a.isAfter(b) ? a : b);
}
