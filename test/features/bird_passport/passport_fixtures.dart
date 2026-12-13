import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';

/// A contact with only the fields a passport looks at.
Contact contact(String id, String first, String last, {String? number}) =>
    Contact(
      id: id,
      number: number,
      phone: null,
      cellPhoneNumber: null,
      firstName: first,
      lastName: last,
      email: null,
      address: null,
      city: null,
      postalCode: null,
      country: null,
      website: null,
    );

/// Empty records to build on.
BirdBreederResources emptyResources() => const BirdBreederResources(
      birds: [],
      birdImages: [],
      breedingPairs: [],
      broods: [],
      eggs: [],
      cages: [],
      colors: [],
      contacts: [],
      species: [],
      financesCategories: [],
      finances: [],
    );

/// The seller's records: a bird with three full generations of ancestors,
/// two photos, two health records and a private note.
///
/// Ids encode the pedigree: `b` is the bird, `b-f` its father, `b-fm` the
/// father's mother, and so on.
BirdBreederResources sellerResources() {
  final seller = contact('c-me', 'Erika', 'Muster', number: 'Z-42')
      .copyWith(isAppUser: true);
  final other = contact('c-other', 'Hans', 'Alt');

  Bird bird(String id, Sex sex, {String? breeder}) => Bird(
        id: id,
        ringNumber: 'R-$id',
        speciesId: 'sp-canary',
        colorId: 'col-red',
        sex: sex,
        breederId: breeder ?? 'c-other',
        hatchedAt: DateTime.utc(2020, 4, 2),
      );

  final ids = ['b', 'bf', 'bm', 'bff', 'bfm', 'bmf', 'bmm'];
  final great = [
    'bfff',
    'bffm',
    'bfmf',
    'bfmm',
    'bmff',
    'bmfm',
    'bmmf',
    'bmmm',
  ];
  final birds = [
    for (final id in [...ids, ...great])
      bird(id, id.endsWith('m') ? Sex.female : Sex.male).copyWith(
        fatherId: great.contains(id) ? null : '${id}f',
        motherId: great.contains(id) ? null : '${id}m',
      ),
  ];
  final main = birds.first.copyWith(
    breederId: seller.id,
    ownerId: seller.id,
    notes: 'private',
    laidAt: DateTime.utc(2020, 3, 18),
    fledgedAt: DateTime.utc(2020, 5),
  );

  return emptyResources().copyWith(
    birds: [main, ...birds.skip(1)],
    contacts: [seller, other],
    species: [Species(id: 'sp-canary', name: 'Kanarie', latName: null)],
    colors: [BirdColor(id: 'col-red', name: 'Rot')],
    birdImages: const [
      BirdImage(id: 'i2', birdId: 'b', hash: 'h2', position: 1),
      BirdImage(id: 'i1', birdId: 'b', hash: 'h1'),
      BirdImage(id: 'i3', birdId: 'bf', hash: 'h3'),
    ],
    healthRecords: [
      HealthRecord(
        id: 'hr2',
        birdId: 'b',
        kind: HealthRecordKind.vaccination,
        date: DateTime.utc(2021),
        name: 'Pocken',
      ),
      HealthRecord(
        id: 'hr1',
        birdId: 'b',
        kind: HealthRecordKind.weight,
        date: DateTime.utc(2020, 6),
        weightGrams: 22,
      ),
    ],
  );
}
