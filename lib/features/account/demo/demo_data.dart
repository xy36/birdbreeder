import 'dart:math';

import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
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

/// A complete, believable breeding stock for trying the app out.
///
/// Three generations of canaries with a pedigree to explore, a zebra finch
/// and a budgie group, three running broods whose hatch and fledge dates
/// fall into the coming two weeks, cages in three rooms, contacts and a few
/// months of bookings. All dates are relative to `now`, so the data looks
/// current whenever it is loaded.
///
/// Every id is fixed up front from an `idPrefix`, so the records can point
/// at each other before anything is stored, and loading the set twice does
/// not collide.
class DemoData {
  DemoData._(this._prefix, this._now, this._ownerId);

  /// Builds the data set for [now], owned by the contact [ownerId] (the app
  /// user, if one exists).
  factory DemoData.build({
    required DateTime now,
    required String? ownerId,
    required String idPrefix,
  }) =>
      DemoData._(idPrefix, now, ownerId).._fill();

  final String _prefix;
  final DateTime _now;
  final String? _ownerId;

  final contacts = <Contact>[];
  final species = <Species>[];
  final colors = <BirdColor>[];
  final cages = <Cage>[];
  final birds = <Bird>[];
  final pairs = <BreedingPair>[];
  final broods = <Brood>[];
  final eggs = <Egg>[];
  final financeCategories = <FinanceCategory>[];
  final finances = <Finance>[];
  final healthRecords = <HealthRecord>[];

  String _id(String key) => '$_prefix$key';

  /// The calendar day [days] before today (negative: after today).
  DateTime _ago(int days) =>
      DateTime(_now.year, _now.month, _now.day - days, 9);

  void _fill() {
    _addContacts();
    _addResources();
    _addBirds();
    _addBreeding();
    _addFinances();
    _addHealth();
  }

  void _addContacts() {
    Contact contact(
      String key, {
      required String firstName,
      required String lastName,
      required String city,
      String? number,
      String? email,
    }) =>
        Contact(
          id: _id(key),
          number: number,
          phone: null,
          cellPhoneNumber: null,
          firstName: firstName,
          lastName: lastName,
          email: email,
          address: null,
          city: city,
          postalCode: null,
          country: 'Deutschland',
          website: null,
        );
    contacts.addAll([
      contact(
        'kMeier',
        firstName: 'Karl',
        lastName: 'Meier',
        city: 'Kassel',
        number: 'AZ 4711',
        email: 'karl.meier@example.com',
      ),
      contact(
        'kSchulz',
        firstName: 'Anna',
        lastName: 'Schulz',
        city: 'Göttingen',
        email: 'anna.schulz@example.com',
      ),
      contact(
        'kZoo',
        firstName: 'Zoohandlung',
        lastName: 'Federleicht',
        city: 'Hannover',
      ),
    ]);
  }

  void _addResources() {
    species.addAll([
      Species(
        id: _id('sCan'),
        name: 'Kanarienvogel',
        latName: 'Serinus canaria forma domestica',
        incubationDays: 14,
        fledgeDays: 18,
      ),
      Species(
        id: _id('sZeb'),
        name: 'Zebrafink',
        latName: 'Taeniopygia guttata',
        incubationDays: 14,
        fledgeDays: 21,
      ),
      Species(
        id: _id('sWel'),
        name: 'Wellensittich',
        latName: 'Melopsittacus undulatus',
        incubationDays: 18,
        fledgeDays: 30,
      ),
    ]);
    colors.addAll([
      BirdColor(id: _id('fGelb'), name: 'Gelb', hex: '#F2C94C'),
      BirdColor(id: _id('fRot'), name: 'Rot intensiv', hex: '#D9603B'),
      BirdColor(id: _id('fGruen'), name: 'Grün', hex: '#6B8E3E'),
      BirdColor(id: _id('fGrau'), name: 'Grau', hex: '#9A9A9A'),
      BirdColor(id: _id('fWeiss'), name: 'Weiß', hex: '#F4F1EA'),
      BirdColor(id: _id('fBlau'), name: 'Himmelblau', hex: '#5B8FD9'),
    ]);
    Cage cage(
      String key,
      String name,
      CageType type,
      String location,
      int capacity,
    ) =>
        Cage(
          id: _id(key),
          name: name,
          description: null,
          width: type == CageType.aviary ? 200 : 60,
          height: type == CageType.aviary ? 180 : 40,
          depth: type == CageType.aviary ? 100 : 40,
          type: type,
          location: location,
          capacity: capacity,
        );
    cages.addAll([
      cage('cA1', 'Zuchtbox A1', CageType.breedingBox, 'Zuchtraum', 2),
      cage('cA2', 'Zuchtbox A2', CageType.breedingBox, 'Zuchtraum', 2),
      cage('cA3', 'Zuchtbox A3', CageType.breedingBox, 'Zuchtraum', 2),
      cage('cFlug', 'Flugvoliere', CageType.aviary, 'Vogelzimmer', 12),
      cage('cJung', 'Jungtiervoliere', CageType.aviary, 'Vogelzimmer', 8),
      cage('cQuar', 'Quarantäne', CageType.quarantine, 'Keller', 2),
    ]);
  }

  Bird _bird(
    String key, {
    required String ring,
    required String speciesKey,
    required String colorKey,
    required Sex sex,
    required int bornDaysAgo,
    required String cageKey,
    String? father,
    String? mother,
    String? brood,
  }) =>
      Bird(
        id: _id(key),
        ringNumber: ring,
        speciesId: _id(speciesKey),
        colorId: _id(colorKey),
        ownerId: _ownerId,
        breederId: father == null ? _id('kMeier') : _ownerId,
        sex: sex,
        fatherId: father == null ? null : _id(father),
        motherId: mother == null ? null : _id(mother),
        cageId: cageKey.isEmpty ? null : _id(cageKey),
        broodId: brood == null ? null : _id(brood),
        bornAt: _ago(bornDaysAgo),
        hatchedAt: _ago(bornDaysAgo),
      );

  /// A bird bought from another breeder.
  Bird _bought(Bird bird, int daysAgo, double price, String fromKey) =>
      bird.copyWith(
        boughtAt: _ago(daysAgo),
        boughtPrice: price,
        boughtFromId: _id(fromKey),
      );

  void _addBirds() {
    const m = Sex.male;
    const f = Sex.female;
    birds.addAll([
      // Founders, bought in 2023.
      _bought(
        _bird(
          'b1',
          ring: 'AZ-4711-22-014',
          speciesKey: 'sCan',
          colorKey: 'fGelb',
          sex: m,
          bornDaysAgo: 1460,
          cageKey: 'cFlug',
        ),
        1000,
        35,
        'kMeier',
      ),
      _bought(
        _bird(
          'b2',
          ring: 'AZ-4711-22-031',
          speciesKey: 'sCan',
          colorKey: 'fGruen',
          sex: f,
          bornDaysAgo: 1440,
          cageKey: 'cFlug',
        ),
        1000,
        30,
        'kMeier',
      ),
      _bought(
        _bird(
          'b3',
          ring: 'AZ-4711-22-047',
          speciesKey: 'sCan',
          colorKey: 'fRot',
          sex: m,
          bornDaysAgo: 1420,
          cageKey: 'cFlug',
        ),
        1000,
        40,
        'kMeier',
      ),
      _bought(
        _bird(
          'b4',
          ring: 'AZ-4711-22-052',
          speciesKey: 'sCan',
          colorKey: 'fGelb',
          sex: f,
          bornDaysAgo: 1410,
          cageKey: 'cFlug',
        ),
        1000,
        30,
        'kMeier',
      ),
      // Own offspring of 2024, the parents of this season's broods.
      _bird(
        'b5',
        ring: 'DE-T123-24-003',
        speciesKey: 'sCan',
        colorKey: 'fGelb',
        sex: m,
        bornDaysAgo: 700,
        cageKey: 'cA1',
        father: 'b1',
        mother: 'b2',
      ),
      _bird(
        'b6',
        ring: 'DE-T123-24-007',
        speciesKey: 'sCan',
        colorKey: 'fRot',
        sex: f,
        bornDaysAgo: 690,
        cageKey: 'cA1',
        father: 'b3',
        mother: 'b4',
      ),
      _bird(
        'b7',
        ring: 'DE-T123-24-004',
        speciesKey: 'sCan',
        colorKey: 'fGruen',
        sex: f,
        bornDaysAgo: 700,
        cageKey: 'cA2',
        father: 'b1',
        mother: 'b2',
      ),
      _bird(
        'b8',
        ring: 'DE-T123-24-011',
        speciesKey: 'sCan',
        colorKey: 'fRot',
        sex: m,
        bornDaysAgo: 685,
        cageKey: 'cA2',
        father: 'b3',
        mother: 'b4',
      ),
      // Last season's young from brood r0 of pair b5 × b6.
      _bird(
        'b9',
        ring: 'DE-T123-25-002',
        speciesKey: 'sCan',
        colorKey: 'fRot',
        sex: m,
        bornDaysAgo: 300,
        cageKey: 'cJung',
        father: 'b5',
        mother: 'b6',
        brood: 'r0',
      ).copyWith(
        saleStatus: SaleStatus.listed,
        listedAt: _ago(40),
        askingPrice: 45,
      ),
      _bird(
        'b10',
        ring: 'DE-T123-25-005',
        speciesKey: 'sCan',
        colorKey: 'fGelb',
        sex: f,
        bornDaysAgo: 300,
        cageKey: 'cJung',
        father: 'b5',
        mother: 'b6',
        brood: 'r0',
      ),
      _bird(
        'b11',
        ring: 'DE-T123-25-006',
        speciesKey: 'sCan',
        colorKey: 'fRot',
        sex: f,
        bornDaysAgo: 299,
        cageKey: '',
        father: 'b5',
        mother: 'b6',
        brood: 'r0',
      ).copyWith(
        saleStatus: SaleStatus.sold,
        soldAt: _ago(60),
        finalPrice: 40,
        soldToId: _id('kSchulz'),
      ),
      _bird(
        'b12',
        ring: 'DE-T123-25-008',
        speciesKey: 'sCan',
        colorKey: 'fGelb',
        sex: m,
        bornDaysAgo: 298,
        cageKey: 'cJung',
        father: 'b5',
        mother: 'b6',
        brood: 'r0',
      ).copyWith(
        diedAt: _ago(150),
        deathCause: 'Atemwegsinfektion',
        notes: 'Nach kurzer Krankheit verstorben.',
      ),
      // Zebra finch pair.
      _bird(
        'z1',
        ring: 'DE-T123-24-101',
        speciesKey: 'sZeb',
        colorKey: 'fGrau',
        sex: m,
        bornDaysAgo: 500,
        cageKey: 'cA3',
      ),
      _bird(
        'z2',
        ring: 'DE-T123-24-102',
        speciesKey: 'sZeb',
        colorKey: 'fWeiss',
        sex: f,
        bornDaysAgo: 480,
        cageKey: 'cA3',
      ),
      // Budgie group, one newly bought bird still in quarantine.
      _bird(
        'w1',
        ring: 'DE-T123-23-201',
        speciesKey: 'sWel',
        colorKey: 'fBlau',
        sex: m,
        bornDaysAgo: 900,
        cageKey: 'cFlug',
      ),
      _bird(
        'w2',
        ring: 'DE-T123-23-202',
        speciesKey: 'sWel',
        colorKey: 'fGruen',
        sex: f,
        bornDaysAgo: 880,
        cageKey: 'cFlug',
      ),
      _bird(
        'w3',
        ring: 'DE-T123-24-203',
        speciesKey: 'sWel',
        colorKey: 'fGruen',
        sex: m,
        bornDaysAgo: 400,
        cageKey: 'cFlug',
        father: 'w1',
        mother: 'w2',
      ).copyWith(
        saleStatus: SaleStatus.listed,
        listedAt: _ago(12),
        askingPrice: 25,
      ),
      _bought(
        _bird(
          'w4',
          ring: 'ZF-25-210',
          speciesKey: 'sWel',
          colorKey: 'fBlau',
          sex: f,
          bornDaysAgo: 200,
          cageKey: 'cQuar',
        ),
        5,
        22,
        'kZoo',
      ),
    ]);
  }

  BreedingPair _pair(
    String key,
    String father,
    String mother,
    String cageKey,
    int startedDaysAgo, {
    BreedingPairStatus status = BreedingPairStatus.active,
  }) =>
      BreedingPair(
        id: _id(key),
        start: _ago(startedDaysAgo),
        end: null,
        fatherId: _id(father),
        motherId: _id(mother),
        cageId: _id(cageKey),
        status: status,
        notes: null,
      );

  Brood _brood(
    String key,
    String pairKey,
    String cageKey,
    int startedDaysAgo, {
    int? endedDaysAgo,
  }) =>
      Brood(
        id: _id(key),
        start: _ago(startedDaysAgo),
        end: endedDaysAgo == null ? null : _ago(endedDaysAgo),
        notes: null,
        cage: _id(cageKey),
        breedingPair: _id(pairKey),
      );

  /// An egg in [status], with the milestone dates that status stands for:
  /// the app derives an egg's state from its dates, so a status alone would
  /// show as merely laid. Candling and death are put a week after laying.
  Egg _egg(
    String broodKey,
    int number,
    int laidDaysAgo,
    EggStatus status, {
    int? hatchedDaysAgo,
    String? birdKey,
  }) {
    final candled = _ago(max(laidDaysAgo - 7, 0));
    return Egg(
      id: _id('$broodKey$number'),
      broodId: _id(broodKey),
      number: number,
      laidAt: _ago(laidDaysAgo),
      status: status,
      fertilizedAt: status == EggStatus.fertilized ? candled : null,
      unfertilizedAt: status == EggStatus.unfertilized ? candled : null,
      diedAt: status == EggStatus.dead ? candled : null,
      hatchedAt: hatchedDaysAgo == null ? null : _ago(hatchedDaysAgo),
      birdId: birdKey == null ? null : _id(birdKey),
    );
  }

  void _addBreeding() {
    pairs.addAll([
      _pair('p1', 'b5', 'b6', 'cA1', 330),
      _pair('p2', 'b8', 'b7', 'cA2', 25),
      _pair('p3', 'z1', 'z2', 'cA3', 10),
      _pair(
        'p4',
        'b1',
        'b2',
        'cFlug',
        800,
        status: BreedingPairStatus.paused,
      ),
    ]);
    broods.addAll([
      // Last season: produced b9 to b12.
      _brood('r0', 'p1', 'cA1', 320, endedDaysAgo: 270),
      // Eggs about to hatch.
      _brood('r1', 'p1', 'cA1', 12),
      // Chicks in the nest, fledging in about two weeks.
      _brood('r2', 'p2', 'cA2', 21),
      // Freshly laid clutch.
      _brood('r3', 'p3', 'cA3', 3),
    ]);
    eggs.addAll([
      _egg('r0', 1, 316, EggStatus.inStock, hatchedDaysAgo: 302, birdKey: 'b9'),
      _egg(
        'r0',
        2,
        315,
        EggStatus.inStock,
        hatchedDaysAgo: 301,
        birdKey: 'b10',
      ),
      _egg(
        'r0',
        3,
        314,
        EggStatus.inStock,
        hatchedDaysAgo: 300,
        birdKey: 'b11',
      ),
      _egg(
        'r0',
        4,
        313,
        EggStatus.inStock,
        hatchedDaysAgo: 299,
        birdKey: 'b12',
      ),
      _egg('r1', 1, 11, EggStatus.fertilized),
      _egg('r1', 2, 10, EggStatus.fertilized),
      _egg('r1', 3, 9, EggStatus.fertilized),
      _egg('r1', 4, 8, EggStatus.unfertilized),
      // Six days ago is the default ringing day, so the start page shows a
      // task to do today.
      _egg('r2', 1, 19, EggStatus.hatched, hatchedDaysAgo: 6),
      _egg('r2', 2, 18, EggStatus.hatched, hatchedDaysAgo: 4),
      _egg('r2', 3, 17, EggStatus.dead),
      _egg('r3', 1, 2, EggStatus.laid),
      _egg('r3', 2, 1, EggStatus.laid),
    ]);
  }

  void _addFinances() {
    FinanceCategory category(
      String key,
      String name,
      String color,
      FinanceCategoryKind kind,
    ) =>
        FinanceCategory(id: _id(key), name: name, color: color, kind: kind);
    financeCategories.addAll([
      category(
        'gFut',
        'Futter & Zubehör',
        'FF6B8E3E',
        FinanceCategoryKind.expense,
      ),
      category('gArzt', 'Tierarzt', 'FFC0504D', FinanceCategoryKind.expense),
      category('gKauf', 'Vogelkauf', 'FF8A4B1E', FinanceCategoryKind.expense),
      category('gVerk', 'Vogelverkauf', 'FF3F6B4E', FinanceCategoryKind.income),
    ]);
    Finance booking(
      String key,
      String categoryKey,
      double amount,
      String title,
      int daysAgo, {
      String? birdKey,
    }) =>
        Finance(
          id: _id(key),
          categoryId: _id(categoryKey),
          amount: amount,
          title: title,
          date: _ago(daysAgo),
          birdId: birdKey == null ? null : _id(birdKey),
        );
    finances.addAll([
      booking('e1', 'gFut', 24.90, 'Kanarienfutter 5 kg', 3),
      booking('e2', 'gFut', 12.50, 'Eifutter und Keimfutter', 9),
      booking('e3', 'gFut', 18, 'Nistmaterial und Nestschalen', 26),
      booking('e4', 'gArzt', 45, 'Bestandsuntersuchung', 33),
      booking('e5', 'gFut', 24.90, 'Kanarienfutter 5 kg', 41),
      booking('e6', 'gKauf', 22, 'Wellensittich-Henne', 5, birdKey: 'w4'),
      booking('i1', 'gVerk', 40, 'Verkauf Kanarienhenne', 60, birdKey: 'b11'),
      booking('i2', 'gVerk', 55, 'Zebrafinken-Paar', 20),
      booking('i3', 'gVerk', 30, 'Wellensittich-Hahn', 2),
    ]);
  }

  /// Weighings of the breeding cock, a deworming course running right now,
  /// vaccinations, a cold and routine care.
  void _addHealth() {
    HealthRecord entry(
      String key,
      String birdKey,
      HealthRecordKind kind,
      int daysAgo, {
      String? name,
      String? dose,
      double? grams,
      int? endsInDays,
      String? notes,
    }) =>
        HealthRecord(
          id: _id(key),
          birdId: _id(birdKey),
          kind: kind,
          date: _ago(daysAgo),
          name: name,
          dose: dose,
          weightGrams: grams,
          endsAt: endsInDays == null ? null : _ago(-endsInDays),
          notes: notes,
        );
    const weight = HealthRecordKind.weight;
    healthRecords.addAll([
      entry('h1', 'b5', weight, 120, grams: 23.4),
      entry('h2', 'b5', weight, 90, grams: 24.1),
      entry('h3', 'b5', weight, 60, grams: 24.8),
      entry('h4', 'b5', weight, 30, grams: 24.2),
      entry('h5', 'b5', weight, 2, grams: 25),
      entry(
        'h6',
        'b6',
        HealthRecordKind.medication,
        2,
        name: 'Entwurmung',
        dose: '1 Tropfen in den Nacken',
        endsInDays: 3,
      ),
      entry('h7', 'b6', weight, 2, grams: 22.6),
      entry(
        'h8',
        'b1',
        HealthRecordKind.vaccination,
        200,
        name: 'Pockenimpfung',
      ),
      entry(
        'h9',
        'b7',
        HealthRecordKind.illness,
        45,
        name: 'Leichte Erkältung',
        notes: 'Nach drei Tagen Rotlicht wieder fit.',
      ),
      entry('h10', 'b2', HealthRecordKind.care, 14, name: 'Krallen gekürzt'),
    ]);
  }
}
