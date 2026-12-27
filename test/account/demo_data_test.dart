import 'package:birdbreeder/features/account/demo/demo_data.dart';
import 'package:birdbreeder/features/home/domain/home_summary.dart';
import 'package:birdbreeder/features/reminders/domain/breeding_reminders.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:flutter_test/flutter_test.dart';

import '../export/seeded_resources.dart';

/// The non-null values of [ids].
Set<String> _present(List<String?> ids) => ids.whereType<String>().toSet();

void main() {
  final now = DateTime(2026, 11, 29, 15);
  final data = DemoData.build(now: now, ownerId: 'me', idPrefix: 'x', texts: t);

  test('every reference points at a record of the set', () {
    final birdIds = data.birds.map((b) => b.id).toSet();
    final cageIds = data.cages.map((c) => c.id).toSet();
    final speciesIds = data.species.map((s) => s.id).toSet();
    final colorIds = data.colors.map((c) => c.id).toSet();
    final contactIds = data.contacts.map((c) => c.id).toSet()..add('me');
    final pairIds = data.pairs.map((p) => p.id).toSet();
    final broodIds = data.broods.map((b) => b.id).toSet();
    final categoryIds = data.financeCategories.map((c) => c.id).toSet();

    for (final bird in data.birds) {
      expect(birdIds, containsAll(_present([bird.fatherId, bird.motherId])));
      expect(cageIds, containsAll(_present([bird.cageId])));
      expect(speciesIds, contains(bird.speciesId));
      expect(colorIds, contains(bird.colorId));
      expect(broodIds, containsAll(_present([bird.broodId])));
      expect(
        contactIds,
        containsAll(
          _present([bird.boughtFromId, bird.soldToId, bird.breederId]),
        ),
      );
    }
    for (final pair in data.pairs) {
      expect(birdIds, containsAll([pair.fatherId, pair.motherId]));
    }
    for (final brood in data.broods) {
      expect(pairIds, contains(brood.breedingPair));
      expect(cageIds, contains(brood.cage));
    }
    for (final egg in data.eggs) {
      expect(broodIds, contains(egg.broodId));
      expect(birdIds, containsAll(_present([egg.birdId])));
    }
    for (final finance in data.finances) {
      expect(categoryIds, contains(finance.categoryId));
      expect(birdIds, containsAll(_present([finance.birdId])));
    }
    for (final record in data.healthRecords) {
      expect(birdIds, contains(record.birdId));
    }
  });

  test('speaks the language of the app', () async {
    for (final locale in AppLocale.values) {
      final example = DemoData.build(
        now: now,
        ownerId: 'me',
        idPrefix: 'x',
        texts: await locale.build(),
      );
      final texts = [
        ...example.species.map((e) => e.name),
        ...example.cages.map((e) => e.name),
        ...example.finances.map((e) => e.title),
      ];
      final german = locale == AppLocale.de;
      expect(texts.contains('Kanarienvogel'), german, reason: locale.name);
      expect(texts.contains('Flugvoliere'), german, reason: locale.name);
      expect(texts.contains('Bestandsuntersuchung'), german);
      expect(
        example.cages.first.name,
        allOf(contains('A1'), isNot(contains('{'))),
      );
    }
  });

  test('ids are unique and carry the prefix', () {
    final ids = [
      ...data.contacts.map((e) => e.id),
      ...data.species.map((e) => e.id),
      ...data.colors.map((e) => e.id),
      ...data.cages.map((e) => e.id),
      ...data.birds.map((e) => e.id),
      ...data.pairs.map((e) => e.id),
      ...data.broods.map((e) => e.id),
      ...data.eggs.map((e) => e.id),
      ...data.financeCategories.map((e) => e.id),
      ...data.finances.map((e) => e.id),
      ...data.healthRecords.map((e) => e.id),
    ];
    expect(ids.toSet(), hasLength(ids.length));
    expect(ids.every((id) => id.startsWith('x')), isTrue);
  });

  test('the start page has hatches, broods and bookings to show', () {
    final summary = HomeSummary.from(
      exportTestResources(
        birds: data.birds,
        breedingPairs: data.pairs,
        broods: data.broods,
        eggs: data.eggs,
        species: data.species,
        finances: data.finances,
        financeCategories: data.financeCategories,
      ),
      appUserId: 'me',
      now: now,
    );

    expect(summary.expectedHatches, hasLength(5));
    expect(summary.expectedHatches.first.date, DateTime(2026, 12, 2));
    expect(summary.runningBroods, hasLength(3));
    expect(
      summary.tasks.map((t) => (t.kind, t.date)),
      [(ReminderKind.ringing, DateTime(2026, 11, 29))],
    );
    expect(summary.activePairs, 3);
    expect(summary.birdsForSale, 2);
  });
}
