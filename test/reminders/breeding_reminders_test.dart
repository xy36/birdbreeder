import 'package:birdbreeder/features/reminders/domain/breeding_reminders.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_message.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_schedule.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:flutter_test/flutter_test.dart';

import '../export/seeded_resources.dart';

final DateTime _now = DateTime(2026, 12, 1, 6);

const ReminderSettings _on = ReminderSettings(enabled: true);

final BreedingPair _pair =
    BreedingPair.create(fatherId: 'father', motherId: 'mother')
        .copyWith(id: 'pair');

BirdBreederResources _resources(List<Egg> eggs) => exportTestResources(
      birds: const [
        Bird(id: 'father', ringNumber: 'A-1'),
        Bird(id: 'mother', ringNumber: 'B-2', speciesId: 'canary'),
      ],
      species: [
        Species(
          id: 'canary',
          name: 'Kanarie',
          latName: 'Serinus canaria',
          incubationDays: 13,
          fledgeDays: 18,
        ),
      ],
      breedingPairs: [_pair],
      broods: [
        Brood(
          id: 'brood',
          start: DateTime(2026, 11),
          end: null,
          notes: null,
          cage: null,
          breedingPair: 'pair',
        ),
      ],
      eggs: eggs,
    );

Egg _egg(int number, {required DateTime laidAt, DateTime? hatchedAt}) => Egg(
      id: 'e$number',
      broodId: 'brood',
      number: number,
      laidAt: laidAt,
      hatchedAt: hatchedAt,
    );

List<(ReminderKind, DateTime)> _plan(
  List<Egg> eggs, {
  ReminderSettings settings = _on,
}) =>
    [
      for (final digest in BreedingReminderPlanner.plan(
        _resources(eggs),
        settings,
        now: _now,
      ))
        for (final reminder in digest.reminders) (reminder.kind, digest.date),
    ];

void main() {
  test('a fresh egg is due for candling and then for hatching', () {
    expect(_plan([_egg(1, laidAt: DateTime(2026, 11, 26))]), [
      (ReminderKind.candling, DateTime(2026, 12, 3)),
      (ReminderKind.hatch, DateTime(2026, 12, 9)),
    ]);
  });

  test('a chick without a ring is due for ringing, then fledging', () {
    final egg = _egg(
      1,
      laidAt: DateTime(2026, 11, 15),
      hatchedAt: DateTime(2026, 11, 25),
    );

    expect(_plan([egg]), [
      (ReminderKind.ringing, DateTime(2026, 12)),
      (ReminderKind.fledge, DateTime(2026, 12, 13)),
    ]);
    expect(
      _plan([egg.copyWith(ringnumber: 'R-7')]),
      [(ReminderKind.fledge, DateTime(2026, 12, 13))],
    );
  });

  test('a candled egg no longer asks for candling', () {
    final egg = _egg(1, laidAt: DateTime(2026, 11, 26))
        .copyWith(fertilizedAt: DateTime(2026, 11, 30));

    expect(_plan([egg]), [(ReminderKind.hatch, DateTime(2026, 12, 9))]);
  });

  test('respects the switches, the day offsets and the master switch', () {
    final eggs = [_egg(1, laidAt: DateTime(2026, 11, 26))];

    expect(
      _plan(eggs, settings: _on.copyWith(hatch: false, candlingDay: 5)),
      [(ReminderKind.candling, DateTime(2026, 12))],
    );
    expect(_plan(eggs, settings: const ReminderSettings()), isEmpty);
  });

  test('leaves out past days and days beyond the window', () {
    expect(_plan([_egg(1, laidAt: DateTime(2026, 11))]), isEmpty);
    expect(_plan([_egg(1, laidAt: DateTime(2026, 12, 20))]), isEmpty);
  });

  test('one notification per day, at the chosen time, after now', () async {
    final tr = await AppLocale.de.build();
    final resources = _resources([
      _egg(1, laidAt: DateTime(2026, 11, 24)),
      _egg(2, laidAt: DateTime(2026, 11, 24)),
      _egg(3, laidAt: DateTime(2026, 11, 26)),
    ]);

    final planned = ReminderSchedule.build(
      resources,
      _on.copyWith(hour: 7, minute: 30),
      tr,
      now: _now,
    );

    expect(planned.map((n) => n.at), [
      DateTime(2026, 12, 1, 7, 30),
      DateTime(2026, 12, 3, 7, 30),
      DateTime(2026, 12, 7, 7, 30),
      DateTime(2026, 12, 9, 7, 30),
    ]);
    expect(planned.first.id, 20261201);
    expect(
      ReminderSchedule.build(resources, _on, tr, now: DateTime(2026, 12, 1, 9))
          .map((n) => n.at.day),
      isNot(contains(1)),
    );
  });

  test('groups the eggs of a pair into one line per task', () async {
    final tr = await AppLocale.de.build();
    final resources = _resources([
      _egg(2, laidAt: DateTime(2026, 11, 24)),
      _egg(1, laidAt: DateTime(2026, 11, 24)),
    ]);
    final digest = BreedingReminderPlanner.plan(
      resources,
      _on,
      now: _now,
    ).first;

    final message = ReminderMessages.of(digest, tr, resources);

    expect(message.title, 'Heute stehen 2 Aufgaben am Nest an');
    expect(
      message.body,
      'Schieren: ${Sex.male.symbol} A-1 × ${Sex.female.symbol} B-2 · Eier 1, 2',
    );
  });

  test('a day with tasks of several Bestände names each one (B-93)', () async {
    final tr = await AppLocale.de.build();
    final own = _resources([_egg(1, laidAt: DateTime(2026, 11, 24))]);
    final shared = _resources([
      _egg(1, laidAt: DateTime(2026, 11, 24)),
      _egg(2, laidAt: DateTime(2026, 11, 26)),
    ]);

    final planned = ReminderSchedule.build(
      own,
      _on,
      tr,
      now: _now,
      shownLabel: 'Mein Bestand',
      others: [(label: 'Bestand von Anna', resources: shared)],
    );

    final line =
        'Schieren: ${Sex.male.symbol} A-1 × ${Sex.female.symbol} B-2 · Ei';
    final both = planned.firstWhere((n) => n.at.day == 1);
    expect(both.title, 'Heute stehen 2 Aufgaben am Nest an');
    expect(
      both.body,
      'Mein Bestand:\n$line 1\nBestand von Anna:\n$line 1',
    );
    final onlyShared = planned.firstWhere((n) => n.at.day == 3);
    expect(onlyShared.body, 'Bestand von Anna:\n$line 2');
    expect(
      planned.map((n) => n.id).toSet(),
      hasLength(planned.length),
      reason: 'one notification per day',
    );
  });

  test('without other Bestände the text stays as it was', () async {
    final tr = await AppLocale.de.build();
    final own = _resources([_egg(1, laidAt: DateTime(2026, 11, 24))]);

    final planned = ReminderSchedule.build(own, _on, tr, now: _now);

    expect(planned.first.body, isNot(contains(':\n')));
  });
}
