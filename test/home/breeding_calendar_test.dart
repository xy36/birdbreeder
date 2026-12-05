import 'package:birdbreeder/features/home/domain/breeding_calendar.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:flutter_test/flutter_test.dart';

import '../export/seeded_resources.dart';

final DateTime _now = DateTime(2026, 11, 29, 15);

final Species _canary = Species(
  id: 'canary',
  name: 'Kanarie',
  latName: 'Serinus canaria',
  incubationDays: 13,
  fledgeDays: 18,
);

final BreedingPair _pair =
    BreedingPair.create(fatherId: 'father', motherId: 'mother')
        .copyWith(id: 'pair');

final Brood _brood = Brood(
  id: 'brood',
  start: DateTime(2026, 11),
  end: null,
  notes: null,
  cage: null,
  breedingPair: 'pair',
);

BreedingCalendar _calendar(List<Egg> eggs, {List<Species>? species}) =>
    BreedingCalendar.from(
      exportTestResources(
        birds: const [Bird(id: 'mother', speciesId: 'canary')],
        species: species ?? [_canary],
        breedingPairs: [_pair],
        broods: [_brood],
        eggs: eggs,
      ),
      now: _now,
    );

void main() {
  test('an incubating egg is due to hatch after the incubation period', () {
    final calendar = _calendar([
      Egg(
        id: 'e1',
        broodId: 'brood',
        number: 1,
        laidAt: DateTime(2026, 11, 20),
        status: EggStatus.fertilized,
      ),
    ]);

    final event = calendar.events.single;
    expect(event.kind, BreedingEventKind.hatch);
    expect(event.date, DateTime(2026, 12, 3));
    expect(event.pair, _pair);
  });

  test('a hatched egg is due to fledge after the fledge period', () {
    final calendar = _calendar([
      Egg(
        id: 'e1',
        broodId: 'brood',
        number: 1,
        laidAt: DateTime(2026, 11),
        hatchedAt: DateTime(2026, 11, 14),
        status: EggStatus.hatched,
      ),
    ]);

    expect(calendar.events.single.kind, BreedingEventKind.fledge);
    expect(calendar.events.single.date, DateTime(2026, 12, 2));
  });

  test('sorts by date and drops long-overdue and finished eggs', () {
    final calendar = _calendar([
      Egg(
        id: 'late',
        broodId: 'brood',
        number: 1,
        laidAt: DateTime(2026, 10),
      ),
      Egg(
        id: 'b',
        broodId: 'brood',
        number: 2,
        laidAt: DateTime(2026, 11, 25),
      ),
      Egg(
        id: 'a',
        broodId: 'brood',
        number: 3,
        laidAt: DateTime(2026, 11, 22),
      ),
      Egg(
        id: 'done',
        broodId: 'brood',
        number: 4,
        laidAt: DateTime(2026, 11, 22),
        hatchedAt: DateTime(2026, 12, 5),
        fledgedAt: DateTime(2026, 12, 23),
        status: EggStatus.fledged,
      ),
    ]);

    expect(calendar.events.map((e) => e.egg.id), ['a', 'b']);
    expect(calendar.on(DateTime(2026, 12, 5, 9)).single.egg.id, 'a');
  });

  test('without species periods no date can be derived', () {
    final calendar = _calendar(
      [
        Egg(
          id: 'e1',
          broodId: 'brood',
          number: 1,
          laidAt: DateTime(2026, 11, 20),
        ),
      ],
      species: [
        Species(id: 'canary', name: 'Kanarie', latName: null),
      ],
    );

    expect(calendar.events, isEmpty);
  });
}
