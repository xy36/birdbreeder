import 'package:birdbreeder/features/export/domain/export_value_format.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';

/// One bird as a cage card lists it.
typedef CageCardBird = ({String ring, String? sex, String details});

/// Everything printed on one cage card, already formatted.
typedef CageCard = ({
  String name,
  String? subtitle,
  String? occupancy,
  String? pair,
  String? brood,
  List<CageCardBird> birds,
});

/// Reads the cards for [cages] out of [resources].
///
/// A card lists the user's own living birds in the cage, its active pair and
/// the running brood. Everything is formatted here so the PDF renderer only
/// lays out text.
List<CageCard> cageCards({
  required List<Cage> cages,
  required BirdBreederResources resources,
  required Translations t,
}) {
  final appUserId =
      resources.contacts.where((c) => c.isAppUser).map((c) => c.id).firstOrNull;
  final birdsById = {for (final bird in resources.birds) bird.id: bird};
  final species = {for (final s in resources.species) s.id: s.name};
  final colors = {for (final c in resources.colors) c.id: c.name};

  String ring(String? id) {
    final ring = birdsById[id]?.ringNumber?.trim();
    return ring == null || ring.isEmpty ? '–' : ring;
  }

  CageCardBird line(Bird bird) => (
        ring: ring(bird.id),
        sex: switch (bird.sex) {
          Sex.male => t.common.sex.male,
          Sex.female => t.common.sex.female,
          Sex.unknown => null,
        },
        details: [
          species[bird.speciesId],
          colors[bird.colorId],
          if ((bird.hatchedAt ?? bird.bornAt)?.toLocal().year case final y?)
            '$y',
        ].whereType<String>().where((s) => s.trim().isNotEmpty).join(' · '),
      );

  return [
    for (final cage in cages)
      _card(
        cage,
        birds: [
          for (final bird in resources.birds)
            if (bird.cageId == cage.id && _isKept(bird, appUserId)) bird,
        ]..sort((a, b) => (a.ringNumber ?? '').compareTo(b.ringNumber ?? '')),
        resources: resources,
        t: t,
        ring: ring,
        line: line,
      ),
  ];
}

CageCard _card(
  Cage cage, {
  required List<Bird> birds,
  required BirdBreederResources resources,
  required Translations t,
  required String Function(String?) ring,
  required CageCardBird Function(Bird) line,
}) {
  final tr = t.documents.cage_cards;
  final pair = resources.breedingPairs
      .where(
        (p) => p.cageId == cage.id && p.status == BreedingPairStatus.active,
      )
      .firstOrNull;
  final broods = resources.broods
      .where((b) => b.cage == cage.id && b.end == null && b.start != null)
      .toList()
    ..sort((a, b) => b.start!.compareTo(a.start!));
  final brood = broods.firstOrNull;
  final eggs = brood == null
      ? 0
      : resources.eggs.where((e) => e.broodId == brood.id).length;
  final capacity = cage.capacity;
  final name = cage.name?.trim();
  return (
    name: name == null || name.isEmpty ? t.cages.detail_title : name,
    subtitle: [
      switch (cage.type) {
        CageType.aviary => t.cages.types.aviary,
        CageType.breedingBox => t.cages.types.breeding_box,
        CageType.quarantine => t.cages.types.quarantine,
        null => null,
      },
      cage.location,
    ].whereType<String>().where((s) => s.trim().isNotEmpty).join(' · '),
    occupancy: capacity == null || capacity == 0
        ? null
        : tr.places(Occupied: birds.length, Capacity: capacity),
    pair:
        pair == null ? null : '${ring(pair.fatherId)} × ${ring(pair.motherId)}',
    brood: brood == null
        ? null
        : '${tr.brood_since(Date: ExportValueFormat.date(brood.start)!)}'
            ' · ${tr.eggs(count: eggs, Count: eggs)}',
    birds: [for (final bird in birds) line(bird)],
  );
}

/// The user's own living birds, as in the cage overview.
bool _isKept(Bird bird, String? appUserId) =>
    !bird.isExternal &&
    bird.diedAt == null &&
    bird.saleStatus != SaleStatus.sold &&
    (bird.ownerId == null || bird.ownerId == appUserId);
