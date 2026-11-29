import 'package:birdbreeder/features/home/domain/home_summary.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:flutter_test/flutter_test.dart';

import '../export/seeded_resources.dart';

final _now = DateTime(2026, 11, 29, 15);

final _canary = Species(
  id: 'canary',
  name: 'Kanarie',
  latName: 'Serinus canaria',
  incubationDays: 13,
);

final BreedingPair _pair =
    BreedingPair.create(fatherId: 'father', motherId: 'mother')
        .copyWith(id: 'pair');

final _brood = Brood(
  id: 'brood',
  start: DateTime(2026, 11, 20),
  end: null,
  notes: null,
  cage: null,
  breedingPair: 'pair',
);

Egg _egg(String id, DateTime laid, EggStatus status) => Egg(
      id: id,
      broodId: 'brood',
      number: int.parse(id),
      laidAt: laid,
      status: status,
    );

void main() {
  test('counts own living, unsold birds and those for sale', () {
    final summary = HomeSummary.from(
      exportTestResources(
        birds: const [
          Bird(id: 'mine', ownerId: 'me'),
          Bird(id: 'ownerless'),
          Bird(id: 'listed', ownerId: 'me', saleStatus: SaleStatus.listed),
          Bird(id: 'theirs', ownerId: 'other'),
          Bird(id: 'sold', ownerId: 'me', saleStatus: SaleStatus.sold),
        ],
      ),
      appUserId: 'me',
      now: _now,
    );

    expect(summary.birdsInStock, 3);
    expect(summary.birdsForSale, 1);
  });

  test('expects hatching from the lay date plus the incubation period', () {
    final summary = HomeSummary.from(
      exportTestResources(
        birds: const [Bird(id: 'mother', speciesId: 'canary')],
        species: [_canary],
        breedingPairs: [_pair],
        broods: [_brood],
        eggs: [
          _egg('2', DateTime(2026, 11, 22), EggStatus.fertilized),
          _egg('1', DateTime(2026, 11, 21), EggStatus.laid),
          _egg('3', DateTime(2026, 11, 21), EggStatus.hatched),
        ],
      ),
      appUserId: 'me',
      now: _now,
    );

    expect(summary.eggsIncubating, 2);
    expect(
      summary.expectedHatches.map((h) => (h.egg.id, h.date)),
      [('1', DateTime(2026, 12, 4)), ('2', DateTime(2026, 12, 5))],
    );
    expect(summary.expectedHatches.first.pair, _pair);
    expect(summary.hatchesThisWeek, 2);
  });

  test('a running brood carries the incubation period for progress', () {
    final summary = HomeSummary.from(
      exportTestResources(
        birds: const [Bird(id: 'mother', speciesId: 'canary')],
        species: [_canary],
        breedingPairs: [_pair],
        broods: [_brood],
      ),
      appUserId: 'me',
      now: _now,
    );

    expect(summary.runningBroods.single.incubationDays, 13);
  });

  test('reports running broods with their day count', () {
    final summary = HomeSummary.from(
      exportTestResources(
        breedingPairs: [_pair],
        broods: [
          _brood,
          _brood.copyWith(id: 'ended', end: DateTime(2026, 11, 25)),
          _brood.copyWith(id: 'future', start: DateTime(2026, 12, 2)),
        ],
        eggs: [_egg('1', DateTime(2026, 11, 21), EggStatus.laid)],
      ),
      appUserId: 'me',
      now: _now,
    );

    expect(summary.runningBroods.map((b) => b.brood.id), ['brood']);
    expect(summary.runningBroods.single.day, 10);
    expect(summary.runningBroods.single.eggCount, 1);
    expect(summary.activePairs, 1);
  });

  test('nets income against expenses of the current month only', () {
    final summary = HomeSummary.from(
      exportTestResources(
        financeCategories: const [
          FinanceCategory(
            id: 'in',
            name: 'Verkauf',
            color: 'ff00ff00',
            kind: FinanceCategoryKind.income,
          ),
          FinanceCategory(
            id: 'out',
            name: 'Futter',
            color: 'ffff0000',
            kind: FinanceCategoryKind.expense,
          ),
        ],
        finances: [
          Finance(
            id: 'a',
            categoryId: 'in',
            amount: 50,
            title: 'Hahn',
            date: DateTime(2026, 11, 3),
          ),
          Finance(
            id: 'b',
            categoryId: 'out',
            amount: 12.5,
            title: 'Hirse',
            date: DateTime(2026, 11, 10),
          ),
          Finance(
            id: 'c',
            categoryId: 'in',
            amount: 99,
            title: 'Letzter Monat',
            date: DateTime(2026, 10, 30),
          ),
        ],
      ),
      appUserId: 'me',
      now: _now,
    );

    expect(summary.monthNet, 37.5);
  });

  test('a paused pair is not active', () {
    final summary = HomeSummary.from(
      exportTestResources(
        breedingPairs: [
          _pair.copyWith(status: BreedingPairStatus.paused),
        ],
      ),
      appUserId: 'me',
      now: _now,
    );

    expect(summary.activePairs, 0);
  });
}
