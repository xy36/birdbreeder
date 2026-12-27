import 'package:birdbreeder/features/account/demo/demo_data.dart';
import 'package:birdbreeder/features/birds/domain/bird_profile_facts.dart';
import 'package:birdbreeder/features/birds/domain/unassigned_eggs.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:flutter_test/flutter_test.dart';

import '../export/seeded_resources.dart';

void main() {
  final now = DateTime(2026, 11, 29, 15);
  final data = DemoData.build(now: now, ownerId: 'me', idPrefix: 'x', texts: t);
  final resources = exportTestResources(
    birds: data.birds,
    breedingPairs: data.pairs,
    broods: data.broods,
    eggs: data.eggs,
    contacts: data.contacts,
    finances: data.finances,
    financeCategories: data.financeCategories,
  );
  Bird bird(String key) => data.birds.firstWhere((b) => b.id == 'x$key');

  group('BirdProfileFacts', () {
    test('collects lineage, offspring and the running brood', () {
      final facts = BirdProfileFacts.of(bird('b5'), resources, now: now);

      expect(facts.father?.id, 'xb1');
      expect(facts.mother?.id, 'xb2');
      expect(facts.knownGrandparents, 0);
      expect(facts.children, hasLength(4));
      expect(facts.broodCount, 2);
      expect(facts.runningBroodDay, 13);
      expect(facts.partner?.ringNumber, 'DE-T123-24-007');
    });

    test('counts known grandparents', () {
      final facts = BirdProfileFacts.of(bird('b9'), resources, now: now);

      expect(facts.knownGrandparents, 4);
      expect(facts.runningBroodDay, isNull);
    });

    test('builds the life history newest first with contact names', () {
      final facts = BirdProfileFacts.of(bird('b11'), resources, now: now);

      expect(
        facts.timeline.map((e) => (e.kind, e.other)),
        [
          (BirdEventKind.sold, 'Anna Schulz'),
          (BirdEventKind.hatched, null),
        ],
      );
      expect(facts.bookings.single.title, 'Verkauf Kanarienhenne');
    });
  });

  group('UnassignedEggs', () {
    final eggs = UnassignedEggs.from(resources);

    test('offers only hatched eggs without a bird', () {
      expect(eggs.count, 2);
      expect(eggs.groups.single.brood.id, 'xr2');
      expect(eggs.groups.single.eggs.map((e) => e.number), [1, 2]);
    });

    test('searches by the labels of a group', () {
      Iterable<String> labels(EggGroup group) => ['DE-T123-24-007', 'A2'];

      expect(eggs.search('24-007', labels), hasLength(1));
      expect(eggs.search('nothing', labels), isEmpty);
      expect(eggs.search('  ', labels), hasLength(1));
    });
  });
}
