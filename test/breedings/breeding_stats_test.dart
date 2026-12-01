import 'package:birdbreeder/features/breedings/stats/domain/breeding_stats.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:flutter_test/flutter_test.dart';

import '../export/seeded_resources.dart';

BreedingPair _pair(String id) =>
    BreedingPair.create(fatherId: 'f$id', motherId: 'm$id').copyWith(id: id);

Brood _brood(String id, String pairId, {DateTime? start}) => Brood(
      id: id,
      start: start,
      end: null,
      notes: null,
      cage: null,
      breedingPair: pairId,
    );

int _eggNumber = 0;

Egg _egg(
  String broodId, {
  DateTime? laidAt,
  DateTime? fertilizedAt,
  DateTime? unfertilizedAt,
  DateTime? hatchedAt,
  DateTime? fledgedAt,
  DateTime? diedAt,
  String? birdId,
}) =>
    Egg(
      id: 'e${++_eggNumber}',
      broodId: broodId,
      number: _eggNumber,
      laidAt: laidAt ?? DateTime(2026, 4),
      fertilizedAt: fertilizedAt,
      unfertilizedAt: unfertilizedAt,
      hatchedAt: hatchedAt,
      fledgedAt: fledgedAt,
      diedAt: diedAt,
      birdId: birdId,
    );

final DateTime _d = DateTime(2026, 4, 10);

void main() {
  test('sorts each egg into the step it reached', () {
    final tally = BreedingTally.ofClutch([
      _egg('b', unfertilizedAt: _d),
      _egg('b', fertilizedAt: _d),
      _egg('b', fertilizedAt: _d, diedAt: _d),
      _egg('b', hatchedAt: _d, diedAt: _d),
      _egg('b', hatchedAt: _d, fledgedAt: _d),
      _egg('b', birdId: 'bird'),
      _egg('b'),
    ]);

    expect(
      tally,
      const BreedingTally(
        clutches: 1,
        laid: 7,
        fertile: 5,
        infertile: 1,
        hatched: 3,
        diedInShell: 1,
        fledged: 2,
        diedInNest: 1,
      ),
    );
  });

  test('rates leave out eggs whose outcome is still open', () {
    final tally = BreedingTally.ofClutch([
      _egg('b', unfertilizedAt: _d),
      _egg('b', fertilizedAt: _d),
      _egg('b', fertilizedAt: _d),
      _egg('b', hatchedAt: _d),
      _egg('b', hatchedAt: _d, fledgedAt: _d),
    ]);

    expect(tally.fertilityRate, 4 / 5);
    expect(tally.hatchRate, 1);
    expect(tally.rearingRate, 1);
    expect(tally.fledgedPerClutch, 1);
    expect(const BreedingTally().fertilityRate, isNull);
  });

  test('groups clutches by season and ranks pairs by fledged young', () {
    final stats = BreedingStats.from(
      exportTestResources(
        breedingPairs: [_pair('p1'), _pair('p2')],
        broods: [
          _brood('b1', 'p1', start: DateTime(2025, 3)),
          _brood('b2', 'p1', start: DateTime(2026, 3)),
          _brood('b3', 'p2'),
          _brood('b4', 'p2'),
        ],
        eggs: [
          _egg('b1', fledgedAt: _d),
          _egg('b2', unfertilizedAt: _d),
          _egg('b3', laidAt: DateTime(2026, 5), fledgedAt: _d),
          _egg('b3', laidAt: DateTime(2026, 5), fledgedAt: _d),
        ],
      ),
    );

    expect(stats.years, [2026, 2025]);
    expect(
      stats.pairs(year: 2026).map((r) => (r.pair.id, r.tally.fledged)),
      [('p2', 2), ('p1', 0)],
    );
    expect(stats.total().clutches, 3);
    expect(
      stats.seasonsOf('p1').map((s) => (s.year, s.tally.laid)),
      [(2026, 1), (2025, 1)],
    );
  });
}
