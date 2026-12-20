import 'dart:convert';
import 'dart:io';

import 'package:birdbreeder/features/bird_documents/data/cage_cards_pdf.dart';
import 'package:birdbreeder/features/bird_documents/domain/cage_card.dart';
import 'package:birdbreeder/features/export/data/pdf_fonts.dart';
import 'package:birdbreeder/features/export/domain/columns/bird_export_columns.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:flutter_test/flutter_test.dart';

Cage _cage(String id, String name, {int? capacity}) => Cage(
      id: id,
      name: name,
      description: null,
      width: null,
      height: null,
      depth: null,
      type: CageType.breedingBox,
      location: 'Vogelzimmer',
      capacity: capacity,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final t = AppLocale.de.buildSync();

  final resources = BirdBreederResources(
    birds: [
      Bird(
        id: 'm',
        ringNumber: 'DE-1',
        sex: Sex.male,
        speciesId: 's',
        cageId: 'c1',
        hatchedAt: DateTime(2024, 5),
      ),
      const Bird(id: 'f', ringNumber: 'DE-2', sex: Sex.female, cageId: 'c1'),
      Bird(
        id: 'dead',
        ringNumber: 'DE-3',
        cageId: 'c1',
        diedAt: DateTime(2025),
      ),
      const Bird(
        id: 'sold',
        ringNumber: 'DE-4',
        cageId: 'c1',
        saleStatus: SaleStatus.sold,
      ),
    ],
    birdImages: const [],
    breedingPairs: [
      BreedingPair(
        id: 'p',
        start: null,
        end: null,
        fatherId: 'm',
        motherId: 'f',
        cageId: 'c1',
        status: BreedingPairStatus.active,
        notes: null,
      ),
    ],
    broods: [
      Brood(
        id: 'b',
        start: DateTime(2026, 4, 3),
        end: null,
        notes: null,
        cage: 'c1',
        breedingPair: 'p',
      ),
    ],
    eggs: [
      for (var i = 1; i <= 3; i++)
        Egg(id: 'e$i', broodId: 'b', number: i, laidAt: DateTime(2026, 4, 5)),
    ],
    cages: const [],
    colors: const [],
    contacts: const [],
    species: [Species.create().copyWith(id: 's', name: 'Wellensittich')],
    financesCategories: const [],
    finances: const [],
  );
  final cages = [_cage('c1', 'Box 1', capacity: 4), _cage('c2', 'Box 2')];

  test('a card lists the kept birds, the pair and the running brood', () {
    final cards = cageCards(cages: cages, resources: resources, t: t);

    final box = cards.first;
    expect(box.name, 'Box 1');
    expect(box.subtitle, 'Zuchtbox · Vogelzimmer');
    expect(box.occupancy, '2 von 4 Plätzen');
    expect(box.pair, 'DE-1 × DE-2');
    expect(box.brood, 'Brut seit 03.04.2026 · 3 Eier');
    expect(box.birds, [
      (ring: 'DE-1', sex: 'Hahn', details: 'Wellensittich · 2024'),
      (ring: 'DE-2', sex: 'Henne', details: ''),
    ]);

    final empty = cards.last;
    expect(empty.birds, isEmpty);
    expect(empty.pair, isNull);
    expect(empty.occupancy, isNull);
  });

  test('prints four cards to a page', () async {
    final bytes = await CageCardsPdf.build(
      cards: cageCards(
        cages: [
          for (var i = 0; i < 5; i++) ...cages,
        ],
        resources: resources,
        t: t,
      ),
      t: t,
      fonts: await PdfFonts.load(),
      printedOn: '20.12.2026',
      footer: 'Max Mustermann · DE-T123',
    );

    expect(latin1.decode(bytes.take(4).toList()), '%PDF');
    final pages = RegExp(r'/Type\s*/Page\b').allMatches(latin1.decode(bytes));
    expect(pages.length, 3);
    final out = Platform.environment['CAGE_CARDS_PDF'];
    if (out != null) File(out).writeAsBytesSync(bytes);
  });

  test('a full cage lists what fits and counts the rest', () async {
    final crowded = resources.copyWith(
      birds: [
        ...resources.birds,
        for (var i = 10; i < 40; i++)
          Bird(
            id: 'x$i',
            ringNumber: 'DE-2026-$i',
            sex: Sex.female,
            speciesId: 's',
            cageId: i.isEven ? 'c1' : 'c2',
            hatchedAt: DateTime(2026, 5),
          ),
      ],
    );
    final cards = cageCards(cages: cages, resources: crowded, t: t);
    expect(cards.first.birds, hasLength(17));
    expect(cards.last.birds, hasLength(15));

    final bytes = await CageCardsPdf.build(
      cards: cards,
      t: t,
      fonts: await PdfFonts.load(),
      printedOn: '20.12.2026',
    );
    expect(latin1.decode(bytes.take(4).toList()), '%PDF');
    final out = Platform.environment['CAGE_CARDS_FULL_PDF'];
    if (out != null) File(out).writeAsBytesSync(bytes);
  });

  test('the sale list keeps only birds on offer', () {
    const birds = [
      Bird(id: 'a', saleStatus: SaleStatus.listed),
      Bird(id: 'b', saleStatus: SaleStatus.reserved),
      Bird(id: 'c'),
      Bird(id: 'd', saleStatus: SaleStatus.sold),
    ];

    expect(
      BirdExportPresets.sale.rowsOf(birds).map((b) => b.id),
      ['a', 'b'],
    );
    expect(BirdExportPresets.overview.rowsOf(birds), birds);
  });
}
