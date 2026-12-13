import 'dart:math';
import 'dart:typed_data';

import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:crypto/crypto.dart';
import 'package:image/image.dart' as img;

/// A large, consistent breeding operation for tests: hundreds of birds over
/// several generations, with pairs, broods, eggs, bookings, health records
/// and photos.
///
/// The same `seed` always yields the same data, so a failing test can be
/// replayed. Every reference points at a record of the set, and every bird
/// is younger than its parents.
///
/// ```dart
/// final flock = LargeFlock.build(birds: 500, images: 1000);
/// await TestRepositories(database).seed(flock.resources);
/// ```
class LargeFlock {
  LargeFlock._(this.resources, this.images, this.ownContactId);

  /// Builds a flock of [birds] birds with [images] photos spread over the
  /// user's own birds. Dates count back from [now].
  factory LargeFlock.build({
    int birds = 500,
    int images = 1000,
    int seed = 1,
    DateTime? now,
  }) =>
      _Builder(Random(seed), now ?? DateTime.utc(2026, 12))
          .build(birds: birds, images: images);

  /// All records.
  final BirdBreederResources resources;

  /// The photo bytes by content hash, as `ImageStore` would hold them.
  final Map<String, Uint8List> images;

  /// The user's own contact (`isAppUser`), owner of most birds.
  final String ownContactId;
}

class _Builder {
  _Builder(this._random, this._now);

  final Random _random;
  final DateTime _now;

  static const _own = 'lfcontact000own';
  static const _speciesNames = ['Kanarienvogel', 'Zebrafink', 'Wellensittich'];
  static const _colorNames = [
    'Gelb',
    'Rot intensiv',
    'Grün',
    'Grau',
    'Weiß',
    'Himmelblau',
    'Achat',
    'Isabell',
  ];

  final _contacts = <Contact>[];
  final _species = <Species>[];
  final _colors = <BirdColor>[];
  final _cages = <Cage>[];
  final _birds = <Bird>[];
  final _pairs = <BreedingPair>[];
  final _broods = <Brood>[];
  final _eggs = <Egg>[];
  final _categories = <FinanceCategory>[];
  final _finances = <Finance>[];
  final _health = <HealthRecord>[];
  final _imageRecords = <BirdImage>[];
  final _images = <String, Uint8List>{};
  final _pairByParents = <String, BreedingPair>{};

  String _id(String kind, int n) =>
      'lf$kind${n.toString().padLeft(15 - 2 - kind.length, '0')}';

  T _pick<T>(List<T> items) => items[_random.nextInt(items.length)];

  DateTime _daysAgo(int days) => _now.subtract(Duration(days: days));

  LargeFlock build({required int birds, required int images}) {
    _addResources();
    final founders = max(8, birds ~/ 10);
    for (var i = 0; i < founders && _birds.length < birds; i++) {
      _addFounder(i);
    }
    while (_birds.length < birds) {
      _addBrood(birds);
    }
    _addLifeEvents();
    _addBookings();
    _addHealth();
    _addImages(images);
    return LargeFlock._(
      BirdBreederResources(
        birds: _birds,
        birdImages: _imageRecords,
        breedingPairs: _pairs,
        broods: _broods,
        eggs: _eggs,
        cages: _cages,
        colors: _colors,
        contacts: _contacts,
        species: _species,
        financesCategories: _categories,
        finances: _finances,
        healthRecords: _health,
      ),
      _images,
      _own,
    );
  }

  void _addResources() {
    _contacts.add(_contact(_own, 'Erika', 'Muster', 'DE-T123', isMe: true));
    for (var i = 1; i <= 20; i++) {
      _contacts.add(
        _contact(_id('contact', i), 'Vorname$i', 'Züchter$i', 'ZN-$i'),
      );
    }
    for (final (i, name) in _speciesNames.indexed) {
      _species.add(
        Species(
          id: _id('species', i),
          name: name,
          latName: null,
          incubationDays: 14 + i * 2,
          fledgeDays: 18 + i * 6,
        ),
      );
    }
    for (final (i, name) in _colorNames.indexed) {
      _colors.add(BirdColor(id: _id('color', i), name: name));
    }
    for (var i = 0; i < 15; i++) {
      final type = i < 10
          ? CageType.breedingBox
          : i < 14
              ? CageType.aviary
              : CageType.quarantine;
      _cages.add(
        Cage(
          id: _id('cage', i),
          name: '${type.name} $i',
          description: null,
          width: 60,
          height: 40,
          depth: 40,
          type: type,
          capacity: type == CageType.aviary ? 40 : 2,
        ),
      );
    }
    _categories.addAll([
      FinanceCategory(
        id: _id('cat', 0),
        name: 'Futter',
        color: 'FF6B8E3E',
        kind: FinanceCategoryKind.expense,
      ),
      FinanceCategory(
        id: _id('cat', 1),
        name: 'Tierarzt',
        color: 'FFC0504D',
        kind: FinanceCategoryKind.expense,
      ),
      FinanceCategory(
        id: _id('cat', 2),
        name: 'Vogelverkauf',
        color: 'FF3F6B4E',
        kind: FinanceCategoryKind.income,
      ),
    ]);
  }

  Contact _contact(
    String id,
    String first,
    String last,
    String number, {
    bool isMe = false,
  }) =>
      Contact(
        id: id,
        number: number,
        phone: null,
        cellPhoneNumber: null,
        firstName: first,
        lastName: last,
        email: '${first.toLowerCase()}@example.com',
        address: null,
        city: 'Musterstadt',
        postalCode: null,
        country: 'Deutschland',
        website: null,
        isAppUser: isMe,
      );

  void _addFounder(int i) {
    final hatched = _daysAgo(1500 + _random.nextInt(400));
    final seller = _pick(_contacts.skip(1).toList()).id;
    _birds.add(
      Bird(
        id: _id('bird', _birds.length),
        ringNumber: 'F-${hatched.year % 100}-${i.toString().padLeft(4, '0')}',
        speciesId: _species[i % _species.length].id,
        colorId: _pick(_colors).id,
        sex: i.isEven ? Sex.male : Sex.female,
        ownerId: _own,
        breederId: seller,
        boughtFromId: seller,
        boughtAt: hatched.add(const Duration(days: 120)),
        boughtPrice: 20 + _random.nextInt(60).toDouble(),
        cageId: _cages[10 + _random.nextInt(4)].id,
        hatchedAt: hatched,
        bornAt: hatched,
      ),
    );
  }

  /// Pairs two adults of one species and hatches part of their clutch.
  void _addBrood(int limit) {
    final father = _pick(
      _birds.where((b) => b.sex == Sex.male && b.diedAt == null).toList(),
    );
    final mothers = _birds
        .where((b) => b.sex == Sex.female && b.speciesId == father.speciesId)
        .toList();
    final mother = _pick(mothers);
    final parentsHatched = [father.hatchedAt!, mother.hatchedAt!]
      ..sort((a, b) => b.compareTo(a));
    final youngestParentAge = _now.difference(parentsHatched.first).inDays;
    if (youngestParentAge < 300) return;
    final start = _daysAgo(
      30 + _random.nextInt(max(1, youngestParentAge - 300)),
    );

    final pair = _pairByParents.putIfAbsent(
      '${father.id}/${mother.id}',
      () {
        final created = BreedingPair(
          id: _id('pair', _pairs.length),
          start: start,
          end: null,
          fatherId: father.id,
          motherId: mother.id,
          cageId: _cages[_random.nextInt(10)].id,
          status: BreedingPairStatus.active,
          notes: null,
        );
        _pairs.add(created);
        return created;
      },
    );
    final brood = Brood(
      id: _id('brood', _broods.length),
      start: start,
      end: start.add(const Duration(days: 60)),
      notes: null,
      cage: pair.cageId,
      breedingPair: pair.id,
    );
    _broods.add(brood);

    final clutch = 3 + _random.nextInt(4);
    for (var n = 1; n <= clutch; n++) {
      final laid = start.add(Duration(days: n));
      final hatchedAt = laid.add(const Duration(days: 14));
      final hatches = _random.nextDouble() < 0.7 && _birds.length < limit;
      String? birdId;
      if (hatches) {
        birdId = _id('bird', _birds.length);
        _birds.add(
          Bird(
            id: birdId,
            ringNumber: 'DE-T123-${hatchedAt.year % 100}-'
                '${_birds.length.toString().padLeft(4, '0')}',
            speciesId: father.speciesId,
            colorId: _pick([father.colorId, mother.colorId, _pick(_colors).id]),
            sex: _random.nextBool() ? Sex.male : Sex.female,
            ownerId: _own,
            breederId: _own,
            fatherId: father.id,
            motherId: mother.id,
            broodId: brood.id,
            cageId: _cages[10 + _random.nextInt(4)].id,
            laidAt: laid,
            hatchedAt: hatchedAt,
            bornAt: hatchedAt,
            fledgedAt: hatchedAt.add(const Duration(days: 20)),
          ),
        );
      }
      _eggs.add(
        Egg(
          id: _id('egg', _eggs.length),
          broodId: brood.id,
          number: n,
          laidAt: laid,
          status: hatches ? EggStatus.inStock : EggStatus.unfertilized,
          hatchedAt: hatches ? hatchedAt : null,
          unfertilizedAt: hatches ? null : laid.add(const Duration(days: 7)),
          birdId: birdId,
        ),
      );
    }
  }

  /// Sells some birds, lists some for sale and lets some die.
  void _addLifeEvents() {
    for (var i = 0; i < _birds.length; i++) {
      final bird = _birds[i];
      final roll = _random.nextDouble();
      final age = _now.difference(bird.hatchedAt!).inDays;
      if (roll < 0.10 && age > 90) {
        _birds[i] = bird.copyWith(
          saleStatus: SaleStatus.sold,
          soldToId: _pick(_contacts.skip(1).toList()).id,
          soldAt: _daysAgo(_random.nextInt(age - 60)),
          finalPrice: 25 + _random.nextInt(50).toDouble(),
          cageId: null,
        );
      } else if (roll < 0.15) {
        _birds[i] = bird.copyWith(
          saleStatus: SaleStatus.listed,
          askingPrice: 30 + _random.nextInt(40).toDouble(),
        );
      } else if (roll < 0.20 && age > 60) {
        _birds[i] = bird.copyWith(
          diedAt: _daysAgo(_random.nextInt(age - 30)),
          cageId: null,
        );
      }
    }
  }

  void _addBookings() {
    for (var i = 0; i < _birds.length ~/ 5; i++) {
      _finances.add(
        Finance(
          id: _id('fin', i),
          categoryId: _categories[i % 2].id,
          amount: 5 + _random.nextInt(80).toDouble(),
          title: 'Buchung $i',
          date: _daysAgo(_random.nextInt(700)),
        ),
      );
    }
    for (final bird in _birds.where((b) => b.saleStatus == SaleStatus.sold)) {
      _finances.add(
        Finance(
          id: _id('fin', _finances.length),
          categoryId: _categories[2].id,
          amount: bird.finalPrice ?? 30,
          title: 'Verkauf ${bird.ringNumber}',
          date: bird.soldAt,
          birdId: bird.id,
        ),
      );
    }
  }

  void _addHealth() {
    for (var i = 0; i < _birds.length ~/ 3; i++) {
      final bird = _pick(_birds);
      final kind = _pick(HealthRecordKind.values);
      _health.add(
        HealthRecord(
          id: _id('health', i),
          birdId: bird.id,
          kind: kind,
          date: _daysAgo(_random.nextInt(600)),
          name: kind == HealthRecordKind.weight ? null : 'Eintrag $i',
          weightGrams: kind == HealthRecordKind.weight
              ? 15 + _random.nextDouble() * 20
              : null,
        ),
      );
    }
  }

  /// Small, distinct images: lists and backups need real image files, not
  /// their size. PNG keeps every colour exact, so no two files collide.
  void _addImages(int count) {
    final own = _birds.where((b) => b.ownerId == _own).toList();
    if (own.isEmpty) return;
    final positions = <String, int>{};
    for (var i = 0; i < count; i++) {
      final bird = own[i % own.length];
      final picture = img.Image(width: 8, height: 8)
        ..clear(img.ColorRgb8(i % 256, (i ~/ 256) % 256, 128));
      final bytes = Uint8List.fromList(img.encodePng(picture));
      final hash = sha256.convert(bytes).toString();
      _images[hash] = bytes;
      final position =
          positions.update(bird.id, (p) => p + 1, ifAbsent: () => 0);
      _imageRecords.add(
        BirdImage(
          id: _id('image', i),
          birdId: bird.id,
          hash: hash,
          position: position,
        ),
      );
    }
  }
}
