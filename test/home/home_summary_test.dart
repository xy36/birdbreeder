import 'package:birdbreeder/features/home/domain/home_summary.dart';
import 'package:birdbreeder/features/reminders/domain/breeding_reminders.dart';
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

/// An egg whose state comes from its milestone dates, as in the app; the
/// stored status is left at its default on purpose.
Egg _egg(
  String id,
  DateTime laid, {
  DateTime? fertilized,
  DateTime? hatched,
  DateTime? unfertilized,
}) =>
    Egg(
      id: id,
      broodId: 'brood',
      number: int.parse(id),
      laidAt: laid,
      fertilizedAt: fertilized,
      hatchedAt: hatched,
      unfertilizedAt: unfertilized,
    );

HomeSummary _summary({
  List<Egg> eggs = const [],
  List<Brood>? broods,
  Species? species,
}) =>
    HomeSummary.from(
      exportTestResources(
        birds: const [Bird(id: 'mother', speciesId: 'canary')],
        species: [species ?? _canary],
        breedingPairs: [_pair],
        broods: broods ?? [_brood],
        eggs: eggs,
      ),
      appUserId: 'me',
      now: _now,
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
    final summary = _summary(
      eggs: [
        _egg(
          '2',
          DateTime(2026, 11, 22),
          fertilized: DateTime(2026, 11, 27),
        ),
        _egg('1', DateTime(2026, 11, 21)),
        _egg('3', DateTime(2026, 11, 21), hatched: DateTime(2026, 11, 28)),
      ],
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
        eggs: [_egg('1', DateTime(2026, 11, 21))],
      ),
      appUserId: 'me',
      now: _now,
    );

    expect(summary.runningBroods.map((b) => b.brood.id), ['brood']);
    expect(summary.runningBroods.single.day, 10);
    expect(summary.runningBroods.single.incubatingEggs, 1);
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

  test('the milestone dates win over a stale stored status', () {
    final summary = _summary(
      eggs: [
        _egg('1', DateTime(2026, 11, 21), hatched: DateTime(2026, 11, 28)),
        _egg('2', DateTime(2026, 11, 21)).copyWith(status: EggStatus.hatched),
      ],
    );

    expect(summary.eggsIncubating, 1);
    expect(summary.expectedHatches.single.egg.id, '2');
  });

  test('an overdue hatch is a task, not a chick of this week', () {
    final summary = _summary(
      eggs: [
        _egg('1', DateTime(2026, 11, 14)),
        _egg('2', DateTime(2026, 11, 25)),
      ],
    );

    expect(summary.expectedHatches.map((h) => h.egg.id), ['2']);
    expect(summary.hatchesThisWeek, 0);
    expect(
      summary.tasks.map((t) => (t.kind, t.date, t.eggs.single.id)),
      [
        (ReminderKind.candling, DateTime(2026, 11, 21), '1'),
        (ReminderKind.hatch, DateTime(2026, 11, 27), '1'),
      ],
    );
  });

  test('a hatch due today counts for this week and is a task', () {
    final summary = _summary(eggs: [_egg('1', DateTime(2026, 11, 16))]);

    expect(summary.hatchesThisWeek, 1);
    expect(summary.expectedHatches, isEmpty);
    expect(summary.tasks.last.kind, ReminderKind.hatch);
  });

  test('tasks of one pair and day are grouped, stale ones dropped', () {
    final summary = _summary(
      eggs: [
        _egg('2', DateTime(2026, 11, 22)),
        _egg('1', DateTime(2026, 11, 22)),
        _egg('3', DateTime(2026, 10, 2)),
      ],
    );

    expect(summary.tasks, hasLength(1));
    expect(summary.tasks.single.kind, ReminderKind.candling);
    expect(summary.tasks.single.eggs.map((e) => e.id), ['1', '2']);
  });

  group('brood phase', () {
    final early = _brood.copyWith(start: DateTime(2026, 11, 10));

    RunningBrood broodWith(Egg egg) => _summary(
          broods: [early],
          eggs: [egg],
          species: _canary.copyWith(fledgeDays: 21),
        ).runningBroods.single;

    test('is overdue while eggs incubate past the period', () {
      final brood = broodWith(_egg('1', DateTime(2026, 11, 10)));

      expect(brood.phase, BroodPhase.hatchOverdue);
      expect(brood.day, 20);
      expect(brood.incubationDays, 13);
      expect(brood.hatchOverdueDays, 6);
    });

    test('counts the overdue days from the lay date, not the start', () {
      final brood = broodWith(_egg('1', DateTime(2026, 11, 14)));

      expect(brood.phase, BroodPhase.hatchOverdue);
      expect(brood.hatchOverdueDays, 2);
    });

    test('is not overdue before the egg is due, however old the brood', () {
      final brood = broodWith(_egg('1', DateTime(2026, 11, 20)));

      expect(brood.phase, BroodPhase.incubating);
      expect(brood.hatchOverdueDays, 0);
    });

    test('is rearing once chicks are in the nest', () {
      final brood = broodWith(
        _egg('1', DateTime(2026, 11, 10), hatched: DateTime(2026, 11, 23)),
      );

      expect(brood.phase, BroodPhase.rearing);
      expect(brood.chicks, 1);
      expect(brood.incubatingEggs, 0);
      expect(brood.rearingDay, 7);
      expect(brood.fledgeDays, 21);
    });

    test('is finished when every egg is settled', () {
      final brood = broodWith(
        _egg(
          '1',
          DateTime(2026, 11, 10),
          unfertilized: DateTime(2026, 11, 17),
        ),
      );

      expect(brood.phase, BroodPhase.finished);
    });

    test('is incubating while no egg is laid yet', () {
      final brood = _summary().runningBroods.single;

      expect(brood.phase, BroodPhase.incubating);
    });
  });
}
