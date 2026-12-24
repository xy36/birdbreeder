// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $BirdsTable extends Birds with TableInfo<$BirdsTable, Bird> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BirdsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ringnumberMeta =
      const VerificationMeta('ringnumber');
  @override
  late final GeneratedColumn<String> ringnumber = GeneratedColumn<String>(
      'ringnumber', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _speciesMeta =
      const VerificationMeta('species');
  @override
  late final GeneratedColumn<String> species = GeneratedColumn<String>(
      'species', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
      'color', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
      'sex', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('unknown'));
  static const VerificationMeta _fatherMeta = const VerificationMeta('father');
  @override
  late final GeneratedColumn<String> father = GeneratedColumn<String>(
      'father', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _motherMeta = const VerificationMeta('mother');
  @override
  late final GeneratedColumn<String> mother = GeneratedColumn<String>(
      'mother', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cageMeta = const VerificationMeta('cage');
  @override
  late final GeneratedColumn<String> cage = GeneratedColumn<String>(
      'cage', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _broodMeta = const VerificationMeta('brood');
  @override
  late final GeneratedColumn<String> brood = GeneratedColumn<String>(
      'brood', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _laidAtMeta = const VerificationMeta('laidAt');
  @override
  late final GeneratedColumn<DateTime> laidAt = GeneratedColumn<DateTime>(
      'laid_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _hatchedAtMeta =
      const VerificationMeta('hatchedAt');
  @override
  late final GeneratedColumn<DateTime> hatchedAt = GeneratedColumn<DateTime>(
      'hatched_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _fledgedAtMeta =
      const VerificationMeta('fledgedAt');
  @override
  late final GeneratedColumn<DateTime> fledgedAt = GeneratedColumn<DateTime>(
      'fledged_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _bornAtMeta = const VerificationMeta('bornAt');
  @override
  late final GeneratedColumn<DateTime> bornAt = GeneratedColumn<DateTime>(
      'born_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _diedAtMeta = const VerificationMeta('diedAt');
  @override
  late final GeneratedColumn<DateTime> diedAt = GeneratedColumn<DateTime>(
      'died_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _deathCauseMeta =
      const VerificationMeta('deathCause');
  @override
  late final GeneratedColumn<String> deathCause = GeneratedColumn<String>(
      'death_cause', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _saleStatusMeta =
      const VerificationMeta('saleStatus');
  @override
  late final GeneratedColumn<String> saleStatus = GeneratedColumn<String>(
      'sale_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('notForSale'));
  static const VerificationMeta _listedAtMeta =
      const VerificationMeta('listedAt');
  @override
  late final GeneratedColumn<DateTime> listedAt = GeneratedColumn<DateTime>(
      'listed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _soldAtMeta = const VerificationMeta('soldAt');
  @override
  late final GeneratedColumn<DateTime> soldAt = GeneratedColumn<DateTime>(
      'sold_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _askingPriceMeta =
      const VerificationMeta('askingPrice');
  @override
  late final GeneratedColumn<double> askingPrice = GeneratedColumn<double>(
      'asking_price', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _finalPriceMeta =
      const VerificationMeta('finalPrice');
  @override
  late final GeneratedColumn<double> finalPrice = GeneratedColumn<double>(
      'final_price', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _boughtAtMeta =
      const VerificationMeta('boughtAt');
  @override
  late final GeneratedColumn<DateTime> boughtAt = GeneratedColumn<DateTime>(
      'bought_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _boughtPriceMeta =
      const VerificationMeta('boughtPrice');
  @override
  late final GeneratedColumn<double> boughtPrice = GeneratedColumn<double>(
      'bought_price', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _boughtFromMeta =
      const VerificationMeta('boughtFrom');
  @override
  late final GeneratedColumn<String> boughtFrom = GeneratedColumn<String>(
      'bought_from', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _soldToMeta = const VerificationMeta('soldTo');
  @override
  late final GeneratedColumn<String> soldTo = GeneratedColumn<String>(
      'sold_to', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ownerMeta = const VerificationMeta('owner');
  @override
  late final GeneratedColumn<String> owner = GeneratedColumn<String>(
      'owner', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _breederMeta =
      const VerificationMeta('breeder');
  @override
  late final GeneratedColumn<String> breeder = GeneratedColumn<String>(
      'breeder', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _unknownLifecycleMeta =
      const VerificationMeta('unknownLifecycle');
  @override
  late final GeneratedColumn<bool> unknownLifecycle = GeneratedColumn<bool>(
      'unknown_lifecycle', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("unknown_lifecycle" IN (0, 1))'));
  static const VerificationMeta _originBirdIdMeta =
      const VerificationMeta('originBirdId');
  @override
  late final GeneratedColumn<String> originBirdId = GeneratedColumn<String>(
      'origin_bird_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _originWorkspaceIdMeta =
      const VerificationMeta('originWorkspaceId');
  @override
  late final GeneratedColumn<String> originWorkspaceId =
      GeneratedColumn<String>('origin_workspace_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _originBreederMeta =
      const VerificationMeta('originBreeder');
  @override
  late final GeneratedColumn<String> originBreeder = GeneratedColumn<String>(
      'origin_breeder', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isExternalMeta =
      const VerificationMeta('isExternal');
  @override
  late final GeneratedColumn<bool> isExternal = GeneratedColumn<bool>(
      'is_external', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_external" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _userMeta = const VerificationMeta('user');
  @override
  late final GeneratedColumn<String> user = GeneratedColumn<String>(
      'user', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        ringnumber,
        species,
        color,
        sex,
        father,
        mother,
        cage,
        brood,
        laidAt,
        hatchedAt,
        fledgedAt,
        bornAt,
        diedAt,
        deathCause,
        saleStatus,
        listedAt,
        soldAt,
        askingPrice,
        finalPrice,
        boughtAt,
        boughtPrice,
        notes,
        boughtFrom,
        soldTo,
        owner,
        breeder,
        unknownLifecycle,
        originBirdId,
        originWorkspaceId,
        originBreeder,
        isExternal,
        user,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'birds';
  @override
  VerificationContext validateIntegrity(Insertable<Bird> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ringnumber')) {
      context.handle(
          _ringnumberMeta,
          ringnumber.isAcceptableOrUnknown(
              data['ringnumber']!, _ringnumberMeta));
    }
    if (data.containsKey('species')) {
      context.handle(_speciesMeta,
          species.isAcceptableOrUnknown(data['species']!, _speciesMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('sex')) {
      context.handle(
          _sexMeta, sex.isAcceptableOrUnknown(data['sex']!, _sexMeta));
    }
    if (data.containsKey('father')) {
      context.handle(_fatherMeta,
          father.isAcceptableOrUnknown(data['father']!, _fatherMeta));
    }
    if (data.containsKey('mother')) {
      context.handle(_motherMeta,
          mother.isAcceptableOrUnknown(data['mother']!, _motherMeta));
    }
    if (data.containsKey('cage')) {
      context.handle(
          _cageMeta, cage.isAcceptableOrUnknown(data['cage']!, _cageMeta));
    }
    if (data.containsKey('brood')) {
      context.handle(
          _broodMeta, brood.isAcceptableOrUnknown(data['brood']!, _broodMeta));
    }
    if (data.containsKey('laid_at')) {
      context.handle(_laidAtMeta,
          laidAt.isAcceptableOrUnknown(data['laid_at']!, _laidAtMeta));
    }
    if (data.containsKey('hatched_at')) {
      context.handle(_hatchedAtMeta,
          hatchedAt.isAcceptableOrUnknown(data['hatched_at']!, _hatchedAtMeta));
    }
    if (data.containsKey('fledged_at')) {
      context.handle(_fledgedAtMeta,
          fledgedAt.isAcceptableOrUnknown(data['fledged_at']!, _fledgedAtMeta));
    }
    if (data.containsKey('born_at')) {
      context.handle(_bornAtMeta,
          bornAt.isAcceptableOrUnknown(data['born_at']!, _bornAtMeta));
    }
    if (data.containsKey('died_at')) {
      context.handle(_diedAtMeta,
          diedAt.isAcceptableOrUnknown(data['died_at']!, _diedAtMeta));
    }
    if (data.containsKey('death_cause')) {
      context.handle(
          _deathCauseMeta,
          deathCause.isAcceptableOrUnknown(
              data['death_cause']!, _deathCauseMeta));
    }
    if (data.containsKey('sale_status')) {
      context.handle(
          _saleStatusMeta,
          saleStatus.isAcceptableOrUnknown(
              data['sale_status']!, _saleStatusMeta));
    }
    if (data.containsKey('listed_at')) {
      context.handle(_listedAtMeta,
          listedAt.isAcceptableOrUnknown(data['listed_at']!, _listedAtMeta));
    }
    if (data.containsKey('sold_at')) {
      context.handle(_soldAtMeta,
          soldAt.isAcceptableOrUnknown(data['sold_at']!, _soldAtMeta));
    }
    if (data.containsKey('asking_price')) {
      context.handle(
          _askingPriceMeta,
          askingPrice.isAcceptableOrUnknown(
              data['asking_price']!, _askingPriceMeta));
    }
    if (data.containsKey('final_price')) {
      context.handle(
          _finalPriceMeta,
          finalPrice.isAcceptableOrUnknown(
              data['final_price']!, _finalPriceMeta));
    }
    if (data.containsKey('bought_at')) {
      context.handle(_boughtAtMeta,
          boughtAt.isAcceptableOrUnknown(data['bought_at']!, _boughtAtMeta));
    }
    if (data.containsKey('bought_price')) {
      context.handle(
          _boughtPriceMeta,
          boughtPrice.isAcceptableOrUnknown(
              data['bought_price']!, _boughtPriceMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('bought_from')) {
      context.handle(
          _boughtFromMeta,
          boughtFrom.isAcceptableOrUnknown(
              data['bought_from']!, _boughtFromMeta));
    }
    if (data.containsKey('sold_to')) {
      context.handle(_soldToMeta,
          soldTo.isAcceptableOrUnknown(data['sold_to']!, _soldToMeta));
    }
    if (data.containsKey('owner')) {
      context.handle(
          _ownerMeta, owner.isAcceptableOrUnknown(data['owner']!, _ownerMeta));
    }
    if (data.containsKey('breeder')) {
      context.handle(_breederMeta,
          breeder.isAcceptableOrUnknown(data['breeder']!, _breederMeta));
    }
    if (data.containsKey('unknown_lifecycle')) {
      context.handle(
          _unknownLifecycleMeta,
          unknownLifecycle.isAcceptableOrUnknown(
              data['unknown_lifecycle']!, _unknownLifecycleMeta));
    }
    if (data.containsKey('origin_bird_id')) {
      context.handle(
          _originBirdIdMeta,
          originBirdId.isAcceptableOrUnknown(
              data['origin_bird_id']!, _originBirdIdMeta));
    }
    if (data.containsKey('origin_workspace_id')) {
      context.handle(
          _originWorkspaceIdMeta,
          originWorkspaceId.isAcceptableOrUnknown(
              data['origin_workspace_id']!, _originWorkspaceIdMeta));
    }
    if (data.containsKey('origin_breeder')) {
      context.handle(
          _originBreederMeta,
          originBreeder.isAcceptableOrUnknown(
              data['origin_breeder']!, _originBreederMeta));
    }
    if (data.containsKey('is_external')) {
      context.handle(
          _isExternalMeta,
          isExternal.isAcceptableOrUnknown(
              data['is_external']!, _isExternalMeta));
    }
    if (data.containsKey('user')) {
      context.handle(
          _userMeta, user.isAcceptableOrUnknown(data['user']!, _userMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bird map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bird(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      ringnumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ringnumber']),
      species: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}species']),
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color']),
      sex: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sex'])!,
      father: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}father']),
      mother: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mother']),
      cage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cage']),
      brood: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}brood']),
      laidAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}laid_at']),
      hatchedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}hatched_at']),
      fledgedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}fledged_at']),
      bornAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}born_at']),
      diedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}died_at']),
      deathCause: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}death_cause']),
      saleStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sale_status'])!,
      listedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}listed_at']),
      soldAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}sold_at']),
      askingPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}asking_price']),
      finalPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}final_price']),
      boughtAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}bought_at']),
      boughtPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}bought_price']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      boughtFrom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bought_from']),
      soldTo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sold_to']),
      owner: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}owner']),
      breeder: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}breeder']),
      unknownLifecycle: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}unknown_lifecycle']),
      originBirdId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}origin_bird_id']),
      originWorkspaceId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}origin_workspace_id']),
      originBreeder: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}origin_breeder']),
      isExternal: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_external'])!,
      user: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $BirdsTable createAlias(String alias) {
    return $BirdsTable(attachedDatabase, alias);
  }
}

class Bird extends DataClass implements Insertable<Bird> {
  final String id;
  final String? ringnumber;
  final String? species;
  final String? color;
  final String sex;
  final String? father;
  final String? mother;
  final String? cage;
  final String? brood;
  final DateTime? laidAt;
  final DateTime? hatchedAt;
  final DateTime? fledgedAt;
  final DateTime? bornAt;
  final DateTime? diedAt;
  final String? deathCause;
  final String saleStatus;
  final DateTime? listedAt;
  final DateTime? soldAt;
  final double? askingPrice;
  final double? finalPrice;
  final DateTime? boughtAt;
  final double? boughtPrice;
  final String? notes;
  final String? boughtFrom;
  final String? soldTo;
  final String? owner;
  final String? breeder;
  final bool? unknownLifecycle;
  final String? originBirdId;
  final String? originWorkspaceId;
  final String? originBreeder;
  final bool isExternal;
  final String? user;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const Bird(
      {required this.id,
      this.ringnumber,
      this.species,
      this.color,
      required this.sex,
      this.father,
      this.mother,
      this.cage,
      this.brood,
      this.laidAt,
      this.hatchedAt,
      this.fledgedAt,
      this.bornAt,
      this.diedAt,
      this.deathCause,
      required this.saleStatus,
      this.listedAt,
      this.soldAt,
      this.askingPrice,
      this.finalPrice,
      this.boughtAt,
      this.boughtPrice,
      this.notes,
      this.boughtFrom,
      this.soldTo,
      this.owner,
      this.breeder,
      this.unknownLifecycle,
      this.originBirdId,
      this.originWorkspaceId,
      this.originBreeder,
      required this.isExternal,
      this.user,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || ringnumber != null) {
      map['ringnumber'] = Variable<String>(ringnumber);
    }
    if (!nullToAbsent || species != null) {
      map['species'] = Variable<String>(species);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['sex'] = Variable<String>(sex);
    if (!nullToAbsent || father != null) {
      map['father'] = Variable<String>(father);
    }
    if (!nullToAbsent || mother != null) {
      map['mother'] = Variable<String>(mother);
    }
    if (!nullToAbsent || cage != null) {
      map['cage'] = Variable<String>(cage);
    }
    if (!nullToAbsent || brood != null) {
      map['brood'] = Variable<String>(brood);
    }
    if (!nullToAbsent || laidAt != null) {
      map['laid_at'] = Variable<DateTime>(laidAt);
    }
    if (!nullToAbsent || hatchedAt != null) {
      map['hatched_at'] = Variable<DateTime>(hatchedAt);
    }
    if (!nullToAbsent || fledgedAt != null) {
      map['fledged_at'] = Variable<DateTime>(fledgedAt);
    }
    if (!nullToAbsent || bornAt != null) {
      map['born_at'] = Variable<DateTime>(bornAt);
    }
    if (!nullToAbsent || diedAt != null) {
      map['died_at'] = Variable<DateTime>(diedAt);
    }
    if (!nullToAbsent || deathCause != null) {
      map['death_cause'] = Variable<String>(deathCause);
    }
    map['sale_status'] = Variable<String>(saleStatus);
    if (!nullToAbsent || listedAt != null) {
      map['listed_at'] = Variable<DateTime>(listedAt);
    }
    if (!nullToAbsent || soldAt != null) {
      map['sold_at'] = Variable<DateTime>(soldAt);
    }
    if (!nullToAbsent || askingPrice != null) {
      map['asking_price'] = Variable<double>(askingPrice);
    }
    if (!nullToAbsent || finalPrice != null) {
      map['final_price'] = Variable<double>(finalPrice);
    }
    if (!nullToAbsent || boughtAt != null) {
      map['bought_at'] = Variable<DateTime>(boughtAt);
    }
    if (!nullToAbsent || boughtPrice != null) {
      map['bought_price'] = Variable<double>(boughtPrice);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || boughtFrom != null) {
      map['bought_from'] = Variable<String>(boughtFrom);
    }
    if (!nullToAbsent || soldTo != null) {
      map['sold_to'] = Variable<String>(soldTo);
    }
    if (!nullToAbsent || owner != null) {
      map['owner'] = Variable<String>(owner);
    }
    if (!nullToAbsent || breeder != null) {
      map['breeder'] = Variable<String>(breeder);
    }
    if (!nullToAbsent || unknownLifecycle != null) {
      map['unknown_lifecycle'] = Variable<bool>(unknownLifecycle);
    }
    if (!nullToAbsent || originBirdId != null) {
      map['origin_bird_id'] = Variable<String>(originBirdId);
    }
    if (!nullToAbsent || originWorkspaceId != null) {
      map['origin_workspace_id'] = Variable<String>(originWorkspaceId);
    }
    if (!nullToAbsent || originBreeder != null) {
      map['origin_breeder'] = Variable<String>(originBreeder);
    }
    map['is_external'] = Variable<bool>(isExternal);
    if (!nullToAbsent || user != null) {
      map['user'] = Variable<String>(user);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  BirdsCompanion toCompanion(bool nullToAbsent) {
    return BirdsCompanion(
      id: Value(id),
      ringnumber: ringnumber == null && nullToAbsent
          ? const Value.absent()
          : Value(ringnumber),
      species: species == null && nullToAbsent
          ? const Value.absent()
          : Value(species),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      sex: Value(sex),
      father:
          father == null && nullToAbsent ? const Value.absent() : Value(father),
      mother:
          mother == null && nullToAbsent ? const Value.absent() : Value(mother),
      cage: cage == null && nullToAbsent ? const Value.absent() : Value(cage),
      brood:
          brood == null && nullToAbsent ? const Value.absent() : Value(brood),
      laidAt:
          laidAt == null && nullToAbsent ? const Value.absent() : Value(laidAt),
      hatchedAt: hatchedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(hatchedAt),
      fledgedAt: fledgedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fledgedAt),
      bornAt:
          bornAt == null && nullToAbsent ? const Value.absent() : Value(bornAt),
      diedAt:
          diedAt == null && nullToAbsent ? const Value.absent() : Value(diedAt),
      deathCause: deathCause == null && nullToAbsent
          ? const Value.absent()
          : Value(deathCause),
      saleStatus: Value(saleStatus),
      listedAt: listedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(listedAt),
      soldAt:
          soldAt == null && nullToAbsent ? const Value.absent() : Value(soldAt),
      askingPrice: askingPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(askingPrice),
      finalPrice: finalPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(finalPrice),
      boughtAt: boughtAt == null && nullToAbsent
          ? const Value.absent()
          : Value(boughtAt),
      boughtPrice: boughtPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(boughtPrice),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      boughtFrom: boughtFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(boughtFrom),
      soldTo:
          soldTo == null && nullToAbsent ? const Value.absent() : Value(soldTo),
      owner:
          owner == null && nullToAbsent ? const Value.absent() : Value(owner),
      breeder: breeder == null && nullToAbsent
          ? const Value.absent()
          : Value(breeder),
      unknownLifecycle: unknownLifecycle == null && nullToAbsent
          ? const Value.absent()
          : Value(unknownLifecycle),
      originBirdId: originBirdId == null && nullToAbsent
          ? const Value.absent()
          : Value(originBirdId),
      originWorkspaceId: originWorkspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(originWorkspaceId),
      originBreeder: originBreeder == null && nullToAbsent
          ? const Value.absent()
          : Value(originBreeder),
      isExternal: Value(isExternal),
      user: user == null && nullToAbsent ? const Value.absent() : Value(user),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory Bird.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bird(
      id: serializer.fromJson<String>(json['id']),
      ringnumber: serializer.fromJson<String?>(json['ringnumber']),
      species: serializer.fromJson<String?>(json['species']),
      color: serializer.fromJson<String?>(json['color']),
      sex: serializer.fromJson<String>(json['sex']),
      father: serializer.fromJson<String?>(json['father']),
      mother: serializer.fromJson<String?>(json['mother']),
      cage: serializer.fromJson<String?>(json['cage']),
      brood: serializer.fromJson<String?>(json['brood']),
      laidAt: serializer.fromJson<DateTime?>(json['laidAt']),
      hatchedAt: serializer.fromJson<DateTime?>(json['hatchedAt']),
      fledgedAt: serializer.fromJson<DateTime?>(json['fledgedAt']),
      bornAt: serializer.fromJson<DateTime?>(json['bornAt']),
      diedAt: serializer.fromJson<DateTime?>(json['diedAt']),
      deathCause: serializer.fromJson<String?>(json['deathCause']),
      saleStatus: serializer.fromJson<String>(json['saleStatus']),
      listedAt: serializer.fromJson<DateTime?>(json['listedAt']),
      soldAt: serializer.fromJson<DateTime?>(json['soldAt']),
      askingPrice: serializer.fromJson<double?>(json['askingPrice']),
      finalPrice: serializer.fromJson<double?>(json['finalPrice']),
      boughtAt: serializer.fromJson<DateTime?>(json['boughtAt']),
      boughtPrice: serializer.fromJson<double?>(json['boughtPrice']),
      notes: serializer.fromJson<String?>(json['notes']),
      boughtFrom: serializer.fromJson<String?>(json['boughtFrom']),
      soldTo: serializer.fromJson<String?>(json['soldTo']),
      owner: serializer.fromJson<String?>(json['owner']),
      breeder: serializer.fromJson<String?>(json['breeder']),
      unknownLifecycle: serializer.fromJson<bool?>(json['unknownLifecycle']),
      originBirdId: serializer.fromJson<String?>(json['originBirdId']),
      originWorkspaceId:
          serializer.fromJson<String?>(json['originWorkspaceId']),
      originBreeder: serializer.fromJson<String?>(json['originBreeder']),
      isExternal: serializer.fromJson<bool>(json['isExternal']),
      user: serializer.fromJson<String?>(json['user']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ringnumber': serializer.toJson<String?>(ringnumber),
      'species': serializer.toJson<String?>(species),
      'color': serializer.toJson<String?>(color),
      'sex': serializer.toJson<String>(sex),
      'father': serializer.toJson<String?>(father),
      'mother': serializer.toJson<String?>(mother),
      'cage': serializer.toJson<String?>(cage),
      'brood': serializer.toJson<String?>(brood),
      'laidAt': serializer.toJson<DateTime?>(laidAt),
      'hatchedAt': serializer.toJson<DateTime?>(hatchedAt),
      'fledgedAt': serializer.toJson<DateTime?>(fledgedAt),
      'bornAt': serializer.toJson<DateTime?>(bornAt),
      'diedAt': serializer.toJson<DateTime?>(diedAt),
      'deathCause': serializer.toJson<String?>(deathCause),
      'saleStatus': serializer.toJson<String>(saleStatus),
      'listedAt': serializer.toJson<DateTime?>(listedAt),
      'soldAt': serializer.toJson<DateTime?>(soldAt),
      'askingPrice': serializer.toJson<double?>(askingPrice),
      'finalPrice': serializer.toJson<double?>(finalPrice),
      'boughtAt': serializer.toJson<DateTime?>(boughtAt),
      'boughtPrice': serializer.toJson<double?>(boughtPrice),
      'notes': serializer.toJson<String?>(notes),
      'boughtFrom': serializer.toJson<String?>(boughtFrom),
      'soldTo': serializer.toJson<String?>(soldTo),
      'owner': serializer.toJson<String?>(owner),
      'breeder': serializer.toJson<String?>(breeder),
      'unknownLifecycle': serializer.toJson<bool?>(unknownLifecycle),
      'originBirdId': serializer.toJson<String?>(originBirdId),
      'originWorkspaceId': serializer.toJson<String?>(originWorkspaceId),
      'originBreeder': serializer.toJson<String?>(originBreeder),
      'isExternal': serializer.toJson<bool>(isExternal),
      'user': serializer.toJson<String?>(user),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  Bird copyWith(
          {String? id,
          Value<String?> ringnumber = const Value.absent(),
          Value<String?> species = const Value.absent(),
          Value<String?> color = const Value.absent(),
          String? sex,
          Value<String?> father = const Value.absent(),
          Value<String?> mother = const Value.absent(),
          Value<String?> cage = const Value.absent(),
          Value<String?> brood = const Value.absent(),
          Value<DateTime?> laidAt = const Value.absent(),
          Value<DateTime?> hatchedAt = const Value.absent(),
          Value<DateTime?> fledgedAt = const Value.absent(),
          Value<DateTime?> bornAt = const Value.absent(),
          Value<DateTime?> diedAt = const Value.absent(),
          Value<String?> deathCause = const Value.absent(),
          String? saleStatus,
          Value<DateTime?> listedAt = const Value.absent(),
          Value<DateTime?> soldAt = const Value.absent(),
          Value<double?> askingPrice = const Value.absent(),
          Value<double?> finalPrice = const Value.absent(),
          Value<DateTime?> boughtAt = const Value.absent(),
          Value<double?> boughtPrice = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> boughtFrom = const Value.absent(),
          Value<String?> soldTo = const Value.absent(),
          Value<String?> owner = const Value.absent(),
          Value<String?> breeder = const Value.absent(),
          Value<bool?> unknownLifecycle = const Value.absent(),
          Value<String?> originBirdId = const Value.absent(),
          Value<String?> originWorkspaceId = const Value.absent(),
          Value<String?> originBreeder = const Value.absent(),
          bool? isExternal,
          Value<String?> user = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      Bird(
        id: id ?? this.id,
        ringnumber: ringnumber.present ? ringnumber.value : this.ringnumber,
        species: species.present ? species.value : this.species,
        color: color.present ? color.value : this.color,
        sex: sex ?? this.sex,
        father: father.present ? father.value : this.father,
        mother: mother.present ? mother.value : this.mother,
        cage: cage.present ? cage.value : this.cage,
        brood: brood.present ? brood.value : this.brood,
        laidAt: laidAt.present ? laidAt.value : this.laidAt,
        hatchedAt: hatchedAt.present ? hatchedAt.value : this.hatchedAt,
        fledgedAt: fledgedAt.present ? fledgedAt.value : this.fledgedAt,
        bornAt: bornAt.present ? bornAt.value : this.bornAt,
        diedAt: diedAt.present ? diedAt.value : this.diedAt,
        deathCause: deathCause.present ? deathCause.value : this.deathCause,
        saleStatus: saleStatus ?? this.saleStatus,
        listedAt: listedAt.present ? listedAt.value : this.listedAt,
        soldAt: soldAt.present ? soldAt.value : this.soldAt,
        askingPrice: askingPrice.present ? askingPrice.value : this.askingPrice,
        finalPrice: finalPrice.present ? finalPrice.value : this.finalPrice,
        boughtAt: boughtAt.present ? boughtAt.value : this.boughtAt,
        boughtPrice: boughtPrice.present ? boughtPrice.value : this.boughtPrice,
        notes: notes.present ? notes.value : this.notes,
        boughtFrom: boughtFrom.present ? boughtFrom.value : this.boughtFrom,
        soldTo: soldTo.present ? soldTo.value : this.soldTo,
        owner: owner.present ? owner.value : this.owner,
        breeder: breeder.present ? breeder.value : this.breeder,
        unknownLifecycle: unknownLifecycle.present
            ? unknownLifecycle.value
            : this.unknownLifecycle,
        originBirdId:
            originBirdId.present ? originBirdId.value : this.originBirdId,
        originWorkspaceId: originWorkspaceId.present
            ? originWorkspaceId.value
            : this.originWorkspaceId,
        originBreeder:
            originBreeder.present ? originBreeder.value : this.originBreeder,
        isExternal: isExternal ?? this.isExternal,
        user: user.present ? user.value : this.user,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  Bird copyWithCompanion(BirdsCompanion data) {
    return Bird(
      id: data.id.present ? data.id.value : this.id,
      ringnumber:
          data.ringnumber.present ? data.ringnumber.value : this.ringnumber,
      species: data.species.present ? data.species.value : this.species,
      color: data.color.present ? data.color.value : this.color,
      sex: data.sex.present ? data.sex.value : this.sex,
      father: data.father.present ? data.father.value : this.father,
      mother: data.mother.present ? data.mother.value : this.mother,
      cage: data.cage.present ? data.cage.value : this.cage,
      brood: data.brood.present ? data.brood.value : this.brood,
      laidAt: data.laidAt.present ? data.laidAt.value : this.laidAt,
      hatchedAt: data.hatchedAt.present ? data.hatchedAt.value : this.hatchedAt,
      fledgedAt: data.fledgedAt.present ? data.fledgedAt.value : this.fledgedAt,
      bornAt: data.bornAt.present ? data.bornAt.value : this.bornAt,
      diedAt: data.diedAt.present ? data.diedAt.value : this.diedAt,
      deathCause:
          data.deathCause.present ? data.deathCause.value : this.deathCause,
      saleStatus:
          data.saleStatus.present ? data.saleStatus.value : this.saleStatus,
      listedAt: data.listedAt.present ? data.listedAt.value : this.listedAt,
      soldAt: data.soldAt.present ? data.soldAt.value : this.soldAt,
      askingPrice:
          data.askingPrice.present ? data.askingPrice.value : this.askingPrice,
      finalPrice:
          data.finalPrice.present ? data.finalPrice.value : this.finalPrice,
      boughtAt: data.boughtAt.present ? data.boughtAt.value : this.boughtAt,
      boughtPrice:
          data.boughtPrice.present ? data.boughtPrice.value : this.boughtPrice,
      notes: data.notes.present ? data.notes.value : this.notes,
      boughtFrom:
          data.boughtFrom.present ? data.boughtFrom.value : this.boughtFrom,
      soldTo: data.soldTo.present ? data.soldTo.value : this.soldTo,
      owner: data.owner.present ? data.owner.value : this.owner,
      breeder: data.breeder.present ? data.breeder.value : this.breeder,
      unknownLifecycle: data.unknownLifecycle.present
          ? data.unknownLifecycle.value
          : this.unknownLifecycle,
      originBirdId: data.originBirdId.present
          ? data.originBirdId.value
          : this.originBirdId,
      originWorkspaceId: data.originWorkspaceId.present
          ? data.originWorkspaceId.value
          : this.originWorkspaceId,
      originBreeder: data.originBreeder.present
          ? data.originBreeder.value
          : this.originBreeder,
      isExternal:
          data.isExternal.present ? data.isExternal.value : this.isExternal,
      user: data.user.present ? data.user.value : this.user,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bird(')
          ..write('id: $id, ')
          ..write('ringnumber: $ringnumber, ')
          ..write('species: $species, ')
          ..write('color: $color, ')
          ..write('sex: $sex, ')
          ..write('father: $father, ')
          ..write('mother: $mother, ')
          ..write('cage: $cage, ')
          ..write('brood: $brood, ')
          ..write('laidAt: $laidAt, ')
          ..write('hatchedAt: $hatchedAt, ')
          ..write('fledgedAt: $fledgedAt, ')
          ..write('bornAt: $bornAt, ')
          ..write('diedAt: $diedAt, ')
          ..write('deathCause: $deathCause, ')
          ..write('saleStatus: $saleStatus, ')
          ..write('listedAt: $listedAt, ')
          ..write('soldAt: $soldAt, ')
          ..write('askingPrice: $askingPrice, ')
          ..write('finalPrice: $finalPrice, ')
          ..write('boughtAt: $boughtAt, ')
          ..write('boughtPrice: $boughtPrice, ')
          ..write('notes: $notes, ')
          ..write('boughtFrom: $boughtFrom, ')
          ..write('soldTo: $soldTo, ')
          ..write('owner: $owner, ')
          ..write('breeder: $breeder, ')
          ..write('unknownLifecycle: $unknownLifecycle, ')
          ..write('originBirdId: $originBirdId, ')
          ..write('originWorkspaceId: $originWorkspaceId, ')
          ..write('originBreeder: $originBreeder, ')
          ..write('isExternal: $isExternal, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        ringnumber,
        species,
        color,
        sex,
        father,
        mother,
        cage,
        brood,
        laidAt,
        hatchedAt,
        fledgedAt,
        bornAt,
        diedAt,
        deathCause,
        saleStatus,
        listedAt,
        soldAt,
        askingPrice,
        finalPrice,
        boughtAt,
        boughtPrice,
        notes,
        boughtFrom,
        soldTo,
        owner,
        breeder,
        unknownLifecycle,
        originBirdId,
        originWorkspaceId,
        originBreeder,
        isExternal,
        user,
        created,
        updated,
        workspaceId,
        deleted
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bird &&
          other.id == this.id &&
          other.ringnumber == this.ringnumber &&
          other.species == this.species &&
          other.color == this.color &&
          other.sex == this.sex &&
          other.father == this.father &&
          other.mother == this.mother &&
          other.cage == this.cage &&
          other.brood == this.brood &&
          other.laidAt == this.laidAt &&
          other.hatchedAt == this.hatchedAt &&
          other.fledgedAt == this.fledgedAt &&
          other.bornAt == this.bornAt &&
          other.diedAt == this.diedAt &&
          other.deathCause == this.deathCause &&
          other.saleStatus == this.saleStatus &&
          other.listedAt == this.listedAt &&
          other.soldAt == this.soldAt &&
          other.askingPrice == this.askingPrice &&
          other.finalPrice == this.finalPrice &&
          other.boughtAt == this.boughtAt &&
          other.boughtPrice == this.boughtPrice &&
          other.notes == this.notes &&
          other.boughtFrom == this.boughtFrom &&
          other.soldTo == this.soldTo &&
          other.owner == this.owner &&
          other.breeder == this.breeder &&
          other.unknownLifecycle == this.unknownLifecycle &&
          other.originBirdId == this.originBirdId &&
          other.originWorkspaceId == this.originWorkspaceId &&
          other.originBreeder == this.originBreeder &&
          other.isExternal == this.isExternal &&
          other.user == this.user &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class BirdsCompanion extends UpdateCompanion<Bird> {
  final Value<String> id;
  final Value<String?> ringnumber;
  final Value<String?> species;
  final Value<String?> color;
  final Value<String> sex;
  final Value<String?> father;
  final Value<String?> mother;
  final Value<String?> cage;
  final Value<String?> brood;
  final Value<DateTime?> laidAt;
  final Value<DateTime?> hatchedAt;
  final Value<DateTime?> fledgedAt;
  final Value<DateTime?> bornAt;
  final Value<DateTime?> diedAt;
  final Value<String?> deathCause;
  final Value<String> saleStatus;
  final Value<DateTime?> listedAt;
  final Value<DateTime?> soldAt;
  final Value<double?> askingPrice;
  final Value<double?> finalPrice;
  final Value<DateTime?> boughtAt;
  final Value<double?> boughtPrice;
  final Value<String?> notes;
  final Value<String?> boughtFrom;
  final Value<String?> soldTo;
  final Value<String?> owner;
  final Value<String?> breeder;
  final Value<bool?> unknownLifecycle;
  final Value<String?> originBirdId;
  final Value<String?> originWorkspaceId;
  final Value<String?> originBreeder;
  final Value<bool> isExternal;
  final Value<String?> user;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const BirdsCompanion({
    this.id = const Value.absent(),
    this.ringnumber = const Value.absent(),
    this.species = const Value.absent(),
    this.color = const Value.absent(),
    this.sex = const Value.absent(),
    this.father = const Value.absent(),
    this.mother = const Value.absent(),
    this.cage = const Value.absent(),
    this.brood = const Value.absent(),
    this.laidAt = const Value.absent(),
    this.hatchedAt = const Value.absent(),
    this.fledgedAt = const Value.absent(),
    this.bornAt = const Value.absent(),
    this.diedAt = const Value.absent(),
    this.deathCause = const Value.absent(),
    this.saleStatus = const Value.absent(),
    this.listedAt = const Value.absent(),
    this.soldAt = const Value.absent(),
    this.askingPrice = const Value.absent(),
    this.finalPrice = const Value.absent(),
    this.boughtAt = const Value.absent(),
    this.boughtPrice = const Value.absent(),
    this.notes = const Value.absent(),
    this.boughtFrom = const Value.absent(),
    this.soldTo = const Value.absent(),
    this.owner = const Value.absent(),
    this.breeder = const Value.absent(),
    this.unknownLifecycle = const Value.absent(),
    this.originBirdId = const Value.absent(),
    this.originWorkspaceId = const Value.absent(),
    this.originBreeder = const Value.absent(),
    this.isExternal = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BirdsCompanion.insert({
    required String id,
    this.ringnumber = const Value.absent(),
    this.species = const Value.absent(),
    this.color = const Value.absent(),
    this.sex = const Value.absent(),
    this.father = const Value.absent(),
    this.mother = const Value.absent(),
    this.cage = const Value.absent(),
    this.brood = const Value.absent(),
    this.laidAt = const Value.absent(),
    this.hatchedAt = const Value.absent(),
    this.fledgedAt = const Value.absent(),
    this.bornAt = const Value.absent(),
    this.diedAt = const Value.absent(),
    this.deathCause = const Value.absent(),
    this.saleStatus = const Value.absent(),
    this.listedAt = const Value.absent(),
    this.soldAt = const Value.absent(),
    this.askingPrice = const Value.absent(),
    this.finalPrice = const Value.absent(),
    this.boughtAt = const Value.absent(),
    this.boughtPrice = const Value.absent(),
    this.notes = const Value.absent(),
    this.boughtFrom = const Value.absent(),
    this.soldTo = const Value.absent(),
    this.owner = const Value.absent(),
    this.breeder = const Value.absent(),
    this.unknownLifecycle = const Value.absent(),
    this.originBirdId = const Value.absent(),
    this.originWorkspaceId = const Value.absent(),
    this.originBreeder = const Value.absent(),
    this.isExternal = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Bird> custom({
    Expression<String>? id,
    Expression<String>? ringnumber,
    Expression<String>? species,
    Expression<String>? color,
    Expression<String>? sex,
    Expression<String>? father,
    Expression<String>? mother,
    Expression<String>? cage,
    Expression<String>? brood,
    Expression<DateTime>? laidAt,
    Expression<DateTime>? hatchedAt,
    Expression<DateTime>? fledgedAt,
    Expression<DateTime>? bornAt,
    Expression<DateTime>? diedAt,
    Expression<String>? deathCause,
    Expression<String>? saleStatus,
    Expression<DateTime>? listedAt,
    Expression<DateTime>? soldAt,
    Expression<double>? askingPrice,
    Expression<double>? finalPrice,
    Expression<DateTime>? boughtAt,
    Expression<double>? boughtPrice,
    Expression<String>? notes,
    Expression<String>? boughtFrom,
    Expression<String>? soldTo,
    Expression<String>? owner,
    Expression<String>? breeder,
    Expression<bool>? unknownLifecycle,
    Expression<String>? originBirdId,
    Expression<String>? originWorkspaceId,
    Expression<String>? originBreeder,
    Expression<bool>? isExternal,
    Expression<String>? user,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ringnumber != null) 'ringnumber': ringnumber,
      if (species != null) 'species': species,
      if (color != null) 'color': color,
      if (sex != null) 'sex': sex,
      if (father != null) 'father': father,
      if (mother != null) 'mother': mother,
      if (cage != null) 'cage': cage,
      if (brood != null) 'brood': brood,
      if (laidAt != null) 'laid_at': laidAt,
      if (hatchedAt != null) 'hatched_at': hatchedAt,
      if (fledgedAt != null) 'fledged_at': fledgedAt,
      if (bornAt != null) 'born_at': bornAt,
      if (diedAt != null) 'died_at': diedAt,
      if (deathCause != null) 'death_cause': deathCause,
      if (saleStatus != null) 'sale_status': saleStatus,
      if (listedAt != null) 'listed_at': listedAt,
      if (soldAt != null) 'sold_at': soldAt,
      if (askingPrice != null) 'asking_price': askingPrice,
      if (finalPrice != null) 'final_price': finalPrice,
      if (boughtAt != null) 'bought_at': boughtAt,
      if (boughtPrice != null) 'bought_price': boughtPrice,
      if (notes != null) 'notes': notes,
      if (boughtFrom != null) 'bought_from': boughtFrom,
      if (soldTo != null) 'sold_to': soldTo,
      if (owner != null) 'owner': owner,
      if (breeder != null) 'breeder': breeder,
      if (unknownLifecycle != null) 'unknown_lifecycle': unknownLifecycle,
      if (originBirdId != null) 'origin_bird_id': originBirdId,
      if (originWorkspaceId != null) 'origin_workspace_id': originWorkspaceId,
      if (originBreeder != null) 'origin_breeder': originBreeder,
      if (isExternal != null) 'is_external': isExternal,
      if (user != null) 'user': user,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BirdsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? ringnumber,
      Value<String?>? species,
      Value<String?>? color,
      Value<String>? sex,
      Value<String?>? father,
      Value<String?>? mother,
      Value<String?>? cage,
      Value<String?>? brood,
      Value<DateTime?>? laidAt,
      Value<DateTime?>? hatchedAt,
      Value<DateTime?>? fledgedAt,
      Value<DateTime?>? bornAt,
      Value<DateTime?>? diedAt,
      Value<String?>? deathCause,
      Value<String>? saleStatus,
      Value<DateTime?>? listedAt,
      Value<DateTime?>? soldAt,
      Value<double?>? askingPrice,
      Value<double?>? finalPrice,
      Value<DateTime?>? boughtAt,
      Value<double?>? boughtPrice,
      Value<String?>? notes,
      Value<String?>? boughtFrom,
      Value<String?>? soldTo,
      Value<String?>? owner,
      Value<String?>? breeder,
      Value<bool?>? unknownLifecycle,
      Value<String?>? originBirdId,
      Value<String?>? originWorkspaceId,
      Value<String?>? originBreeder,
      Value<bool>? isExternal,
      Value<String?>? user,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return BirdsCompanion(
      id: id ?? this.id,
      ringnumber: ringnumber ?? this.ringnumber,
      species: species ?? this.species,
      color: color ?? this.color,
      sex: sex ?? this.sex,
      father: father ?? this.father,
      mother: mother ?? this.mother,
      cage: cage ?? this.cage,
      brood: brood ?? this.brood,
      laidAt: laidAt ?? this.laidAt,
      hatchedAt: hatchedAt ?? this.hatchedAt,
      fledgedAt: fledgedAt ?? this.fledgedAt,
      bornAt: bornAt ?? this.bornAt,
      diedAt: diedAt ?? this.diedAt,
      deathCause: deathCause ?? this.deathCause,
      saleStatus: saleStatus ?? this.saleStatus,
      listedAt: listedAt ?? this.listedAt,
      soldAt: soldAt ?? this.soldAt,
      askingPrice: askingPrice ?? this.askingPrice,
      finalPrice: finalPrice ?? this.finalPrice,
      boughtAt: boughtAt ?? this.boughtAt,
      boughtPrice: boughtPrice ?? this.boughtPrice,
      notes: notes ?? this.notes,
      boughtFrom: boughtFrom ?? this.boughtFrom,
      soldTo: soldTo ?? this.soldTo,
      owner: owner ?? this.owner,
      breeder: breeder ?? this.breeder,
      unknownLifecycle: unknownLifecycle ?? this.unknownLifecycle,
      originBirdId: originBirdId ?? this.originBirdId,
      originWorkspaceId: originWorkspaceId ?? this.originWorkspaceId,
      originBreeder: originBreeder ?? this.originBreeder,
      isExternal: isExternal ?? this.isExternal,
      user: user ?? this.user,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ringnumber.present) {
      map['ringnumber'] = Variable<String>(ringnumber.value);
    }
    if (species.present) {
      map['species'] = Variable<String>(species.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (father.present) {
      map['father'] = Variable<String>(father.value);
    }
    if (mother.present) {
      map['mother'] = Variable<String>(mother.value);
    }
    if (cage.present) {
      map['cage'] = Variable<String>(cage.value);
    }
    if (brood.present) {
      map['brood'] = Variable<String>(brood.value);
    }
    if (laidAt.present) {
      map['laid_at'] = Variable<DateTime>(laidAt.value);
    }
    if (hatchedAt.present) {
      map['hatched_at'] = Variable<DateTime>(hatchedAt.value);
    }
    if (fledgedAt.present) {
      map['fledged_at'] = Variable<DateTime>(fledgedAt.value);
    }
    if (bornAt.present) {
      map['born_at'] = Variable<DateTime>(bornAt.value);
    }
    if (diedAt.present) {
      map['died_at'] = Variable<DateTime>(diedAt.value);
    }
    if (deathCause.present) {
      map['death_cause'] = Variable<String>(deathCause.value);
    }
    if (saleStatus.present) {
      map['sale_status'] = Variable<String>(saleStatus.value);
    }
    if (listedAt.present) {
      map['listed_at'] = Variable<DateTime>(listedAt.value);
    }
    if (soldAt.present) {
      map['sold_at'] = Variable<DateTime>(soldAt.value);
    }
    if (askingPrice.present) {
      map['asking_price'] = Variable<double>(askingPrice.value);
    }
    if (finalPrice.present) {
      map['final_price'] = Variable<double>(finalPrice.value);
    }
    if (boughtAt.present) {
      map['bought_at'] = Variable<DateTime>(boughtAt.value);
    }
    if (boughtPrice.present) {
      map['bought_price'] = Variable<double>(boughtPrice.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (boughtFrom.present) {
      map['bought_from'] = Variable<String>(boughtFrom.value);
    }
    if (soldTo.present) {
      map['sold_to'] = Variable<String>(soldTo.value);
    }
    if (owner.present) {
      map['owner'] = Variable<String>(owner.value);
    }
    if (breeder.present) {
      map['breeder'] = Variable<String>(breeder.value);
    }
    if (unknownLifecycle.present) {
      map['unknown_lifecycle'] = Variable<bool>(unknownLifecycle.value);
    }
    if (originBirdId.present) {
      map['origin_bird_id'] = Variable<String>(originBirdId.value);
    }
    if (originWorkspaceId.present) {
      map['origin_workspace_id'] = Variable<String>(originWorkspaceId.value);
    }
    if (originBreeder.present) {
      map['origin_breeder'] = Variable<String>(originBreeder.value);
    }
    if (isExternal.present) {
      map['is_external'] = Variable<bool>(isExternal.value);
    }
    if (user.present) {
      map['user'] = Variable<String>(user.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BirdsCompanion(')
          ..write('id: $id, ')
          ..write('ringnumber: $ringnumber, ')
          ..write('species: $species, ')
          ..write('color: $color, ')
          ..write('sex: $sex, ')
          ..write('father: $father, ')
          ..write('mother: $mother, ')
          ..write('cage: $cage, ')
          ..write('brood: $brood, ')
          ..write('laidAt: $laidAt, ')
          ..write('hatchedAt: $hatchedAt, ')
          ..write('fledgedAt: $fledgedAt, ')
          ..write('bornAt: $bornAt, ')
          ..write('diedAt: $diedAt, ')
          ..write('deathCause: $deathCause, ')
          ..write('saleStatus: $saleStatus, ')
          ..write('listedAt: $listedAt, ')
          ..write('soldAt: $soldAt, ')
          ..write('askingPrice: $askingPrice, ')
          ..write('finalPrice: $finalPrice, ')
          ..write('boughtAt: $boughtAt, ')
          ..write('boughtPrice: $boughtPrice, ')
          ..write('notes: $notes, ')
          ..write('boughtFrom: $boughtFrom, ')
          ..write('soldTo: $soldTo, ')
          ..write('owner: $owner, ')
          ..write('breeder: $breeder, ')
          ..write('unknownLifecycle: $unknownLifecycle, ')
          ..write('originBirdId: $originBirdId, ')
          ..write('originWorkspaceId: $originWorkspaceId, ')
          ..write('originBreeder: $originBreeder, ')
          ..write('isExternal: $isExternal, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BreedingPairsTable extends BreedingPairs
    with TableInfo<$BreedingPairsTable, BreedingPair> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BreedingPairsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fatherMeta = const VerificationMeta('father');
  @override
  late final GeneratedColumn<String> father = GeneratedColumn<String>(
      'father', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _motherMeta = const VerificationMeta('mother');
  @override
  late final GeneratedColumn<String> mother = GeneratedColumn<String>(
      'mother', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cageMeta = const VerificationMeta('cage');
  @override
  late final GeneratedColumn<String> cage = GeneratedColumn<String>(
      'cage', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
      'start', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<DateTime> end = GeneratedColumn<DateTime>(
      'end', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userMeta = const VerificationMeta('user');
  @override
  late final GeneratedColumn<String> user = GeneratedColumn<String>(
      'user', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        father,
        mother,
        status,
        cage,
        start,
        end,
        notes,
        user,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'breeding_pairs';
  @override
  VerificationContext validateIntegrity(Insertable<BreedingPair> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('father')) {
      context.handle(_fatherMeta,
          father.isAcceptableOrUnknown(data['father']!, _fatherMeta));
    } else if (isInserting) {
      context.missing(_fatherMeta);
    }
    if (data.containsKey('mother')) {
      context.handle(_motherMeta,
          mother.isAcceptableOrUnknown(data['mother']!, _motherMeta));
    } else if (isInserting) {
      context.missing(_motherMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('cage')) {
      context.handle(
          _cageMeta, cage.isAcceptableOrUnknown(data['cage']!, _cageMeta));
    }
    if (data.containsKey('start')) {
      context.handle(
          _startMeta, start.isAcceptableOrUnknown(data['start']!, _startMeta));
    }
    if (data.containsKey('end')) {
      context.handle(
          _endMeta, end.isAcceptableOrUnknown(data['end']!, _endMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('user')) {
      context.handle(
          _userMeta, user.isAcceptableOrUnknown(data['user']!, _userMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BreedingPair map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BreedingPair(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      father: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}father'])!,
      mother: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mother'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      cage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cage']),
      start: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start']),
      end: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      user: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $BreedingPairsTable createAlias(String alias) {
    return $BreedingPairsTable(attachedDatabase, alias);
  }
}

class BreedingPair extends DataClass implements Insertable<BreedingPair> {
  final String id;
  final String father;
  final String mother;
  final String status;
  final String? cage;
  final DateTime? start;
  final DateTime? end;
  final String? notes;
  final String? user;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const BreedingPair(
      {required this.id,
      required this.father,
      required this.mother,
      required this.status,
      this.cage,
      this.start,
      this.end,
      this.notes,
      this.user,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['father'] = Variable<String>(father);
    map['mother'] = Variable<String>(mother);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || cage != null) {
      map['cage'] = Variable<String>(cage);
    }
    if (!nullToAbsent || start != null) {
      map['start'] = Variable<DateTime>(start);
    }
    if (!nullToAbsent || end != null) {
      map['end'] = Variable<DateTime>(end);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || user != null) {
      map['user'] = Variable<String>(user);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  BreedingPairsCompanion toCompanion(bool nullToAbsent) {
    return BreedingPairsCompanion(
      id: Value(id),
      father: Value(father),
      mother: Value(mother),
      status: Value(status),
      cage: cage == null && nullToAbsent ? const Value.absent() : Value(cage),
      start:
          start == null && nullToAbsent ? const Value.absent() : Value(start),
      end: end == null && nullToAbsent ? const Value.absent() : Value(end),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      user: user == null && nullToAbsent ? const Value.absent() : Value(user),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory BreedingPair.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BreedingPair(
      id: serializer.fromJson<String>(json['id']),
      father: serializer.fromJson<String>(json['father']),
      mother: serializer.fromJson<String>(json['mother']),
      status: serializer.fromJson<String>(json['status']),
      cage: serializer.fromJson<String?>(json['cage']),
      start: serializer.fromJson<DateTime?>(json['start']),
      end: serializer.fromJson<DateTime?>(json['end']),
      notes: serializer.fromJson<String?>(json['notes']),
      user: serializer.fromJson<String?>(json['user']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'father': serializer.toJson<String>(father),
      'mother': serializer.toJson<String>(mother),
      'status': serializer.toJson<String>(status),
      'cage': serializer.toJson<String?>(cage),
      'start': serializer.toJson<DateTime?>(start),
      'end': serializer.toJson<DateTime?>(end),
      'notes': serializer.toJson<String?>(notes),
      'user': serializer.toJson<String?>(user),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  BreedingPair copyWith(
          {String? id,
          String? father,
          String? mother,
          String? status,
          Value<String?> cage = const Value.absent(),
          Value<DateTime?> start = const Value.absent(),
          Value<DateTime?> end = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> user = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      BreedingPair(
        id: id ?? this.id,
        father: father ?? this.father,
        mother: mother ?? this.mother,
        status: status ?? this.status,
        cage: cage.present ? cage.value : this.cage,
        start: start.present ? start.value : this.start,
        end: end.present ? end.value : this.end,
        notes: notes.present ? notes.value : this.notes,
        user: user.present ? user.value : this.user,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  BreedingPair copyWithCompanion(BreedingPairsCompanion data) {
    return BreedingPair(
      id: data.id.present ? data.id.value : this.id,
      father: data.father.present ? data.father.value : this.father,
      mother: data.mother.present ? data.mother.value : this.mother,
      status: data.status.present ? data.status.value : this.status,
      cage: data.cage.present ? data.cage.value : this.cage,
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      notes: data.notes.present ? data.notes.value : this.notes,
      user: data.user.present ? data.user.value : this.user,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BreedingPair(')
          ..write('id: $id, ')
          ..write('father: $father, ')
          ..write('mother: $mother, ')
          ..write('status: $status, ')
          ..write('cage: $cage, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, father, mother, status, cage, start, end,
      notes, user, created, updated, workspaceId, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BreedingPair &&
          other.id == this.id &&
          other.father == this.father &&
          other.mother == this.mother &&
          other.status == this.status &&
          other.cage == this.cage &&
          other.start == this.start &&
          other.end == this.end &&
          other.notes == this.notes &&
          other.user == this.user &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class BreedingPairsCompanion extends UpdateCompanion<BreedingPair> {
  final Value<String> id;
  final Value<String> father;
  final Value<String> mother;
  final Value<String> status;
  final Value<String?> cage;
  final Value<DateTime?> start;
  final Value<DateTime?> end;
  final Value<String?> notes;
  final Value<String?> user;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const BreedingPairsCompanion({
    this.id = const Value.absent(),
    this.father = const Value.absent(),
    this.mother = const Value.absent(),
    this.status = const Value.absent(),
    this.cage = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BreedingPairsCompanion.insert({
    required String id,
    required String father,
    required String mother,
    required String status,
    this.cage = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        father = Value(father),
        mother = Value(mother),
        status = Value(status);
  static Insertable<BreedingPair> custom({
    Expression<String>? id,
    Expression<String>? father,
    Expression<String>? mother,
    Expression<String>? status,
    Expression<String>? cage,
    Expression<DateTime>? start,
    Expression<DateTime>? end,
    Expression<String>? notes,
    Expression<String>? user,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (father != null) 'father': father,
      if (mother != null) 'mother': mother,
      if (status != null) 'status': status,
      if (cage != null) 'cage': cage,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (notes != null) 'notes': notes,
      if (user != null) 'user': user,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BreedingPairsCompanion copyWith(
      {Value<String>? id,
      Value<String>? father,
      Value<String>? mother,
      Value<String>? status,
      Value<String?>? cage,
      Value<DateTime?>? start,
      Value<DateTime?>? end,
      Value<String?>? notes,
      Value<String?>? user,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return BreedingPairsCompanion(
      id: id ?? this.id,
      father: father ?? this.father,
      mother: mother ?? this.mother,
      status: status ?? this.status,
      cage: cage ?? this.cage,
      start: start ?? this.start,
      end: end ?? this.end,
      notes: notes ?? this.notes,
      user: user ?? this.user,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (father.present) {
      map['father'] = Variable<String>(father.value);
    }
    if (mother.present) {
      map['mother'] = Variable<String>(mother.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (cage.present) {
      map['cage'] = Variable<String>(cage.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<DateTime>(end.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (user.present) {
      map['user'] = Variable<String>(user.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BreedingPairsCompanion(')
          ..write('id: $id, ')
          ..write('father: $father, ')
          ..write('mother: $mother, ')
          ..write('status: $status, ')
          ..write('cage: $cage, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BroodsTable extends Broods with TableInfo<$BroodsTable, Brood> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BroodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _breedingPairMeta =
      const VerificationMeta('breedingPair');
  @override
  late final GeneratedColumn<String> breedingPair = GeneratedColumn<String>(
      'breeding_pair', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cageMeta = const VerificationMeta('cage');
  @override
  late final GeneratedColumn<String> cage = GeneratedColumn<String>(
      'cage', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
      'start', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<DateTime> end = GeneratedColumn<DateTime>(
      'end', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userMeta = const VerificationMeta('user');
  @override
  late final GeneratedColumn<String> user = GeneratedColumn<String>(
      'user', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        breedingPair,
        cage,
        start,
        end,
        notes,
        user,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'broods';
  @override
  VerificationContext validateIntegrity(Insertable<Brood> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('breeding_pair')) {
      context.handle(
          _breedingPairMeta,
          breedingPair.isAcceptableOrUnknown(
              data['breeding_pair']!, _breedingPairMeta));
    }
    if (data.containsKey('cage')) {
      context.handle(
          _cageMeta, cage.isAcceptableOrUnknown(data['cage']!, _cageMeta));
    }
    if (data.containsKey('start')) {
      context.handle(
          _startMeta, start.isAcceptableOrUnknown(data['start']!, _startMeta));
    }
    if (data.containsKey('end')) {
      context.handle(
          _endMeta, end.isAcceptableOrUnknown(data['end']!, _endMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('user')) {
      context.handle(
          _userMeta, user.isAcceptableOrUnknown(data['user']!, _userMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Brood map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Brood(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      breedingPair: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}breeding_pair']),
      cage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cage']),
      start: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start']),
      end: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      user: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $BroodsTable createAlias(String alias) {
    return $BroodsTable(attachedDatabase, alias);
  }
}

class Brood extends DataClass implements Insertable<Brood> {
  final String id;
  final String? breedingPair;
  final String? cage;
  final DateTime? start;
  final DateTime? end;
  final String? notes;
  final String? user;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const Brood(
      {required this.id,
      this.breedingPair,
      this.cage,
      this.start,
      this.end,
      this.notes,
      this.user,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || breedingPair != null) {
      map['breeding_pair'] = Variable<String>(breedingPair);
    }
    if (!nullToAbsent || cage != null) {
      map['cage'] = Variable<String>(cage);
    }
    if (!nullToAbsent || start != null) {
      map['start'] = Variable<DateTime>(start);
    }
    if (!nullToAbsent || end != null) {
      map['end'] = Variable<DateTime>(end);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || user != null) {
      map['user'] = Variable<String>(user);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  BroodsCompanion toCompanion(bool nullToAbsent) {
    return BroodsCompanion(
      id: Value(id),
      breedingPair: breedingPair == null && nullToAbsent
          ? const Value.absent()
          : Value(breedingPair),
      cage: cage == null && nullToAbsent ? const Value.absent() : Value(cage),
      start:
          start == null && nullToAbsent ? const Value.absent() : Value(start),
      end: end == null && nullToAbsent ? const Value.absent() : Value(end),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      user: user == null && nullToAbsent ? const Value.absent() : Value(user),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory Brood.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Brood(
      id: serializer.fromJson<String>(json['id']),
      breedingPair: serializer.fromJson<String?>(json['breedingPair']),
      cage: serializer.fromJson<String?>(json['cage']),
      start: serializer.fromJson<DateTime?>(json['start']),
      end: serializer.fromJson<DateTime?>(json['end']),
      notes: serializer.fromJson<String?>(json['notes']),
      user: serializer.fromJson<String?>(json['user']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'breedingPair': serializer.toJson<String?>(breedingPair),
      'cage': serializer.toJson<String?>(cage),
      'start': serializer.toJson<DateTime?>(start),
      'end': serializer.toJson<DateTime?>(end),
      'notes': serializer.toJson<String?>(notes),
      'user': serializer.toJson<String?>(user),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  Brood copyWith(
          {String? id,
          Value<String?> breedingPair = const Value.absent(),
          Value<String?> cage = const Value.absent(),
          Value<DateTime?> start = const Value.absent(),
          Value<DateTime?> end = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> user = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      Brood(
        id: id ?? this.id,
        breedingPair:
            breedingPair.present ? breedingPair.value : this.breedingPair,
        cage: cage.present ? cage.value : this.cage,
        start: start.present ? start.value : this.start,
        end: end.present ? end.value : this.end,
        notes: notes.present ? notes.value : this.notes,
        user: user.present ? user.value : this.user,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  Brood copyWithCompanion(BroodsCompanion data) {
    return Brood(
      id: data.id.present ? data.id.value : this.id,
      breedingPair: data.breedingPair.present
          ? data.breedingPair.value
          : this.breedingPair,
      cage: data.cage.present ? data.cage.value : this.cage,
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      notes: data.notes.present ? data.notes.value : this.notes,
      user: data.user.present ? data.user.value : this.user,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Brood(')
          ..write('id: $id, ')
          ..write('breedingPair: $breedingPair, ')
          ..write('cage: $cage, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, breedingPair, cage, start, end, notes,
      user, created, updated, workspaceId, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Brood &&
          other.id == this.id &&
          other.breedingPair == this.breedingPair &&
          other.cage == this.cage &&
          other.start == this.start &&
          other.end == this.end &&
          other.notes == this.notes &&
          other.user == this.user &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class BroodsCompanion extends UpdateCompanion<Brood> {
  final Value<String> id;
  final Value<String?> breedingPair;
  final Value<String?> cage;
  final Value<DateTime?> start;
  final Value<DateTime?> end;
  final Value<String?> notes;
  final Value<String?> user;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const BroodsCompanion({
    this.id = const Value.absent(),
    this.breedingPair = const Value.absent(),
    this.cage = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BroodsCompanion.insert({
    required String id,
    this.breedingPair = const Value.absent(),
    this.cage = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Brood> custom({
    Expression<String>? id,
    Expression<String>? breedingPair,
    Expression<String>? cage,
    Expression<DateTime>? start,
    Expression<DateTime>? end,
    Expression<String>? notes,
    Expression<String>? user,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (breedingPair != null) 'breeding_pair': breedingPair,
      if (cage != null) 'cage': cage,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (notes != null) 'notes': notes,
      if (user != null) 'user': user,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BroodsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? breedingPair,
      Value<String?>? cage,
      Value<DateTime?>? start,
      Value<DateTime?>? end,
      Value<String?>? notes,
      Value<String?>? user,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return BroodsCompanion(
      id: id ?? this.id,
      breedingPair: breedingPair ?? this.breedingPair,
      cage: cage ?? this.cage,
      start: start ?? this.start,
      end: end ?? this.end,
      notes: notes ?? this.notes,
      user: user ?? this.user,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (breedingPair.present) {
      map['breeding_pair'] = Variable<String>(breedingPair.value);
    }
    if (cage.present) {
      map['cage'] = Variable<String>(cage.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<DateTime>(end.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (user.present) {
      map['user'] = Variable<String>(user.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BroodsCompanion(')
          ..write('id: $id, ')
          ..write('breedingPair: $breedingPair, ')
          ..write('cage: $cage, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EggsTable extends Eggs with TableInfo<$EggsTable, Egg> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EggsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _broodMeta = const VerificationMeta('brood');
  @override
  late final GeneratedColumn<String> brood = GeneratedColumn<String>(
      'brood', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
      'number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _laidAtMeta = const VerificationMeta('laidAt');
  @override
  late final GeneratedColumn<DateTime> laidAt = GeneratedColumn<DateTime>(
      'laid_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _hatchedAtMeta =
      const VerificationMeta('hatchedAt');
  @override
  late final GeneratedColumn<DateTime> hatchedAt = GeneratedColumn<DateTime>(
      'hatched_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _fertilizedAtMeta =
      const VerificationMeta('fertilizedAt');
  @override
  late final GeneratedColumn<DateTime> fertilizedAt = GeneratedColumn<DateTime>(
      'fertilized_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _unfertilizedAtMeta =
      const VerificationMeta('unfertilizedAt');
  @override
  late final GeneratedColumn<DateTime> unfertilizedAt =
      GeneratedColumn<DateTime>('unfertilized_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _fledgedAtMeta =
      const VerificationMeta('fledgedAt');
  @override
  late final GeneratedColumn<DateTime> fledgedAt = GeneratedColumn<DateTime>(
      'fledged_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _diedAtMeta = const VerificationMeta('diedAt');
  @override
  late final GeneratedColumn<DateTime> diedAt = GeneratedColumn<DateTime>(
      'died_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('laid'));
  static const VerificationMeta _ringnumberMeta =
      const VerificationMeta('ringnumber');
  @override
  late final GeneratedColumn<String> ringnumber = GeneratedColumn<String>(
      'ringnumber', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
      'color', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cageMeta = const VerificationMeta('cage');
  @override
  late final GeneratedColumn<String> cage = GeneratedColumn<String>(
      'cage', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _speciesMeta =
      const VerificationMeta('species');
  @override
  late final GeneratedColumn<String> species = GeneratedColumn<String>(
      'species', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _birdIdMeta = const VerificationMeta('birdId');
  @override
  late final GeneratedColumn<String> birdId = GeneratedColumn<String>(
      'bird_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        brood,
        number,
        laidAt,
        hatchedAt,
        fertilizedAt,
        unfertilizedAt,
        fledgedAt,
        diedAt,
        status,
        ringnumber,
        color,
        cage,
        species,
        birdId,
        notes,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'eggs';
  @override
  VerificationContext validateIntegrity(Insertable<Egg> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('brood')) {
      context.handle(
          _broodMeta, brood.isAcceptableOrUnknown(data['brood']!, _broodMeta));
    } else if (isInserting) {
      context.missing(_broodMeta);
    }
    if (data.containsKey('number')) {
      context.handle(_numberMeta,
          number.isAcceptableOrUnknown(data['number']!, _numberMeta));
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('laid_at')) {
      context.handle(_laidAtMeta,
          laidAt.isAcceptableOrUnknown(data['laid_at']!, _laidAtMeta));
    } else if (isInserting) {
      context.missing(_laidAtMeta);
    }
    if (data.containsKey('hatched_at')) {
      context.handle(_hatchedAtMeta,
          hatchedAt.isAcceptableOrUnknown(data['hatched_at']!, _hatchedAtMeta));
    }
    if (data.containsKey('fertilized_at')) {
      context.handle(
          _fertilizedAtMeta,
          fertilizedAt.isAcceptableOrUnknown(
              data['fertilized_at']!, _fertilizedAtMeta));
    }
    if (data.containsKey('unfertilized_at')) {
      context.handle(
          _unfertilizedAtMeta,
          unfertilizedAt.isAcceptableOrUnknown(
              data['unfertilized_at']!, _unfertilizedAtMeta));
    }
    if (data.containsKey('fledged_at')) {
      context.handle(_fledgedAtMeta,
          fledgedAt.isAcceptableOrUnknown(data['fledged_at']!, _fledgedAtMeta));
    }
    if (data.containsKey('died_at')) {
      context.handle(_diedAtMeta,
          diedAt.isAcceptableOrUnknown(data['died_at']!, _diedAtMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('ringnumber')) {
      context.handle(
          _ringnumberMeta,
          ringnumber.isAcceptableOrUnknown(
              data['ringnumber']!, _ringnumberMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('cage')) {
      context.handle(
          _cageMeta, cage.isAcceptableOrUnknown(data['cage']!, _cageMeta));
    }
    if (data.containsKey('species')) {
      context.handle(_speciesMeta,
          species.isAcceptableOrUnknown(data['species']!, _speciesMeta));
    }
    if (data.containsKey('bird_id')) {
      context.handle(_birdIdMeta,
          birdId.isAcceptableOrUnknown(data['bird_id']!, _birdIdMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Egg map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Egg(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      brood: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}brood'])!,
      number: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}number'])!,
      laidAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}laid_at'])!,
      hatchedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}hatched_at']),
      fertilizedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}fertilized_at']),
      unfertilizedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}unfertilized_at']),
      fledgedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}fledged_at']),
      diedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}died_at']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      ringnumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ringnumber']),
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color']),
      cage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cage']),
      species: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}species']),
      birdId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bird_id']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $EggsTable createAlias(String alias) {
    return $EggsTable(attachedDatabase, alias);
  }
}

class Egg extends DataClass implements Insertable<Egg> {
  final String id;
  final String brood;
  final int number;
  final DateTime laidAt;
  final DateTime? hatchedAt;
  final DateTime? fertilizedAt;
  final DateTime? unfertilizedAt;
  final DateTime? fledgedAt;
  final DateTime? diedAt;
  final String status;
  final String? ringnumber;
  final String? color;
  final String? cage;
  final String? species;
  final String? birdId;
  final String? notes;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const Egg(
      {required this.id,
      required this.brood,
      required this.number,
      required this.laidAt,
      this.hatchedAt,
      this.fertilizedAt,
      this.unfertilizedAt,
      this.fledgedAt,
      this.diedAt,
      required this.status,
      this.ringnumber,
      this.color,
      this.cage,
      this.species,
      this.birdId,
      this.notes,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['brood'] = Variable<String>(brood);
    map['number'] = Variable<int>(number);
    map['laid_at'] = Variable<DateTime>(laidAt);
    if (!nullToAbsent || hatchedAt != null) {
      map['hatched_at'] = Variable<DateTime>(hatchedAt);
    }
    if (!nullToAbsent || fertilizedAt != null) {
      map['fertilized_at'] = Variable<DateTime>(fertilizedAt);
    }
    if (!nullToAbsent || unfertilizedAt != null) {
      map['unfertilized_at'] = Variable<DateTime>(unfertilizedAt);
    }
    if (!nullToAbsent || fledgedAt != null) {
      map['fledged_at'] = Variable<DateTime>(fledgedAt);
    }
    if (!nullToAbsent || diedAt != null) {
      map['died_at'] = Variable<DateTime>(diedAt);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || ringnumber != null) {
      map['ringnumber'] = Variable<String>(ringnumber);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || cage != null) {
      map['cage'] = Variable<String>(cage);
    }
    if (!nullToAbsent || species != null) {
      map['species'] = Variable<String>(species);
    }
    if (!nullToAbsent || birdId != null) {
      map['bird_id'] = Variable<String>(birdId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  EggsCompanion toCompanion(bool nullToAbsent) {
    return EggsCompanion(
      id: Value(id),
      brood: Value(brood),
      number: Value(number),
      laidAt: Value(laidAt),
      hatchedAt: hatchedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(hatchedAt),
      fertilizedAt: fertilizedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fertilizedAt),
      unfertilizedAt: unfertilizedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(unfertilizedAt),
      fledgedAt: fledgedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fledgedAt),
      diedAt:
          diedAt == null && nullToAbsent ? const Value.absent() : Value(diedAt),
      status: Value(status),
      ringnumber: ringnumber == null && nullToAbsent
          ? const Value.absent()
          : Value(ringnumber),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      cage: cage == null && nullToAbsent ? const Value.absent() : Value(cage),
      species: species == null && nullToAbsent
          ? const Value.absent()
          : Value(species),
      birdId:
          birdId == null && nullToAbsent ? const Value.absent() : Value(birdId),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory Egg.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Egg(
      id: serializer.fromJson<String>(json['id']),
      brood: serializer.fromJson<String>(json['brood']),
      number: serializer.fromJson<int>(json['number']),
      laidAt: serializer.fromJson<DateTime>(json['laidAt']),
      hatchedAt: serializer.fromJson<DateTime?>(json['hatchedAt']),
      fertilizedAt: serializer.fromJson<DateTime?>(json['fertilizedAt']),
      unfertilizedAt: serializer.fromJson<DateTime?>(json['unfertilizedAt']),
      fledgedAt: serializer.fromJson<DateTime?>(json['fledgedAt']),
      diedAt: serializer.fromJson<DateTime?>(json['diedAt']),
      status: serializer.fromJson<String>(json['status']),
      ringnumber: serializer.fromJson<String?>(json['ringnumber']),
      color: serializer.fromJson<String?>(json['color']),
      cage: serializer.fromJson<String?>(json['cage']),
      species: serializer.fromJson<String?>(json['species']),
      birdId: serializer.fromJson<String?>(json['birdId']),
      notes: serializer.fromJson<String?>(json['notes']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'brood': serializer.toJson<String>(brood),
      'number': serializer.toJson<int>(number),
      'laidAt': serializer.toJson<DateTime>(laidAt),
      'hatchedAt': serializer.toJson<DateTime?>(hatchedAt),
      'fertilizedAt': serializer.toJson<DateTime?>(fertilizedAt),
      'unfertilizedAt': serializer.toJson<DateTime?>(unfertilizedAt),
      'fledgedAt': serializer.toJson<DateTime?>(fledgedAt),
      'diedAt': serializer.toJson<DateTime?>(diedAt),
      'status': serializer.toJson<String>(status),
      'ringnumber': serializer.toJson<String?>(ringnumber),
      'color': serializer.toJson<String?>(color),
      'cage': serializer.toJson<String?>(cage),
      'species': serializer.toJson<String?>(species),
      'birdId': serializer.toJson<String?>(birdId),
      'notes': serializer.toJson<String?>(notes),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  Egg copyWith(
          {String? id,
          String? brood,
          int? number,
          DateTime? laidAt,
          Value<DateTime?> hatchedAt = const Value.absent(),
          Value<DateTime?> fertilizedAt = const Value.absent(),
          Value<DateTime?> unfertilizedAt = const Value.absent(),
          Value<DateTime?> fledgedAt = const Value.absent(),
          Value<DateTime?> diedAt = const Value.absent(),
          String? status,
          Value<String?> ringnumber = const Value.absent(),
          Value<String?> color = const Value.absent(),
          Value<String?> cage = const Value.absent(),
          Value<String?> species = const Value.absent(),
          Value<String?> birdId = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      Egg(
        id: id ?? this.id,
        brood: brood ?? this.brood,
        number: number ?? this.number,
        laidAt: laidAt ?? this.laidAt,
        hatchedAt: hatchedAt.present ? hatchedAt.value : this.hatchedAt,
        fertilizedAt:
            fertilizedAt.present ? fertilizedAt.value : this.fertilizedAt,
        unfertilizedAt:
            unfertilizedAt.present ? unfertilizedAt.value : this.unfertilizedAt,
        fledgedAt: fledgedAt.present ? fledgedAt.value : this.fledgedAt,
        diedAt: diedAt.present ? diedAt.value : this.diedAt,
        status: status ?? this.status,
        ringnumber: ringnumber.present ? ringnumber.value : this.ringnumber,
        color: color.present ? color.value : this.color,
        cage: cage.present ? cage.value : this.cage,
        species: species.present ? species.value : this.species,
        birdId: birdId.present ? birdId.value : this.birdId,
        notes: notes.present ? notes.value : this.notes,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  Egg copyWithCompanion(EggsCompanion data) {
    return Egg(
      id: data.id.present ? data.id.value : this.id,
      brood: data.brood.present ? data.brood.value : this.brood,
      number: data.number.present ? data.number.value : this.number,
      laidAt: data.laidAt.present ? data.laidAt.value : this.laidAt,
      hatchedAt: data.hatchedAt.present ? data.hatchedAt.value : this.hatchedAt,
      fertilizedAt: data.fertilizedAt.present
          ? data.fertilizedAt.value
          : this.fertilizedAt,
      unfertilizedAt: data.unfertilizedAt.present
          ? data.unfertilizedAt.value
          : this.unfertilizedAt,
      fledgedAt: data.fledgedAt.present ? data.fledgedAt.value : this.fledgedAt,
      diedAt: data.diedAt.present ? data.diedAt.value : this.diedAt,
      status: data.status.present ? data.status.value : this.status,
      ringnumber:
          data.ringnumber.present ? data.ringnumber.value : this.ringnumber,
      color: data.color.present ? data.color.value : this.color,
      cage: data.cage.present ? data.cage.value : this.cage,
      species: data.species.present ? data.species.value : this.species,
      birdId: data.birdId.present ? data.birdId.value : this.birdId,
      notes: data.notes.present ? data.notes.value : this.notes,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Egg(')
          ..write('id: $id, ')
          ..write('brood: $brood, ')
          ..write('number: $number, ')
          ..write('laidAt: $laidAt, ')
          ..write('hatchedAt: $hatchedAt, ')
          ..write('fertilizedAt: $fertilizedAt, ')
          ..write('unfertilizedAt: $unfertilizedAt, ')
          ..write('fledgedAt: $fledgedAt, ')
          ..write('diedAt: $diedAt, ')
          ..write('status: $status, ')
          ..write('ringnumber: $ringnumber, ')
          ..write('color: $color, ')
          ..write('cage: $cage, ')
          ..write('species: $species, ')
          ..write('birdId: $birdId, ')
          ..write('notes: $notes, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      brood,
      number,
      laidAt,
      hatchedAt,
      fertilizedAt,
      unfertilizedAt,
      fledgedAt,
      diedAt,
      status,
      ringnumber,
      color,
      cage,
      species,
      birdId,
      notes,
      created,
      updated,
      workspaceId,
      deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Egg &&
          other.id == this.id &&
          other.brood == this.brood &&
          other.number == this.number &&
          other.laidAt == this.laidAt &&
          other.hatchedAt == this.hatchedAt &&
          other.fertilizedAt == this.fertilizedAt &&
          other.unfertilizedAt == this.unfertilizedAt &&
          other.fledgedAt == this.fledgedAt &&
          other.diedAt == this.diedAt &&
          other.status == this.status &&
          other.ringnumber == this.ringnumber &&
          other.color == this.color &&
          other.cage == this.cage &&
          other.species == this.species &&
          other.birdId == this.birdId &&
          other.notes == this.notes &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class EggsCompanion extends UpdateCompanion<Egg> {
  final Value<String> id;
  final Value<String> brood;
  final Value<int> number;
  final Value<DateTime> laidAt;
  final Value<DateTime?> hatchedAt;
  final Value<DateTime?> fertilizedAt;
  final Value<DateTime?> unfertilizedAt;
  final Value<DateTime?> fledgedAt;
  final Value<DateTime?> diedAt;
  final Value<String> status;
  final Value<String?> ringnumber;
  final Value<String?> color;
  final Value<String?> cage;
  final Value<String?> species;
  final Value<String?> birdId;
  final Value<String?> notes;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const EggsCompanion({
    this.id = const Value.absent(),
    this.brood = const Value.absent(),
    this.number = const Value.absent(),
    this.laidAt = const Value.absent(),
    this.hatchedAt = const Value.absent(),
    this.fertilizedAt = const Value.absent(),
    this.unfertilizedAt = const Value.absent(),
    this.fledgedAt = const Value.absent(),
    this.diedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.ringnumber = const Value.absent(),
    this.color = const Value.absent(),
    this.cage = const Value.absent(),
    this.species = const Value.absent(),
    this.birdId = const Value.absent(),
    this.notes = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EggsCompanion.insert({
    required String id,
    required String brood,
    required int number,
    required DateTime laidAt,
    this.hatchedAt = const Value.absent(),
    this.fertilizedAt = const Value.absent(),
    this.unfertilizedAt = const Value.absent(),
    this.fledgedAt = const Value.absent(),
    this.diedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.ringnumber = const Value.absent(),
    this.color = const Value.absent(),
    this.cage = const Value.absent(),
    this.species = const Value.absent(),
    this.birdId = const Value.absent(),
    this.notes = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        brood = Value(brood),
        number = Value(number),
        laidAt = Value(laidAt);
  static Insertable<Egg> custom({
    Expression<String>? id,
    Expression<String>? brood,
    Expression<int>? number,
    Expression<DateTime>? laidAt,
    Expression<DateTime>? hatchedAt,
    Expression<DateTime>? fertilizedAt,
    Expression<DateTime>? unfertilizedAt,
    Expression<DateTime>? fledgedAt,
    Expression<DateTime>? diedAt,
    Expression<String>? status,
    Expression<String>? ringnumber,
    Expression<String>? color,
    Expression<String>? cage,
    Expression<String>? species,
    Expression<String>? birdId,
    Expression<String>? notes,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brood != null) 'brood': brood,
      if (number != null) 'number': number,
      if (laidAt != null) 'laid_at': laidAt,
      if (hatchedAt != null) 'hatched_at': hatchedAt,
      if (fertilizedAt != null) 'fertilized_at': fertilizedAt,
      if (unfertilizedAt != null) 'unfertilized_at': unfertilizedAt,
      if (fledgedAt != null) 'fledged_at': fledgedAt,
      if (diedAt != null) 'died_at': diedAt,
      if (status != null) 'status': status,
      if (ringnumber != null) 'ringnumber': ringnumber,
      if (color != null) 'color': color,
      if (cage != null) 'cage': cage,
      if (species != null) 'species': species,
      if (birdId != null) 'bird_id': birdId,
      if (notes != null) 'notes': notes,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EggsCompanion copyWith(
      {Value<String>? id,
      Value<String>? brood,
      Value<int>? number,
      Value<DateTime>? laidAt,
      Value<DateTime?>? hatchedAt,
      Value<DateTime?>? fertilizedAt,
      Value<DateTime?>? unfertilizedAt,
      Value<DateTime?>? fledgedAt,
      Value<DateTime?>? diedAt,
      Value<String>? status,
      Value<String?>? ringnumber,
      Value<String?>? color,
      Value<String?>? cage,
      Value<String?>? species,
      Value<String?>? birdId,
      Value<String?>? notes,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return EggsCompanion(
      id: id ?? this.id,
      brood: brood ?? this.brood,
      number: number ?? this.number,
      laidAt: laidAt ?? this.laidAt,
      hatchedAt: hatchedAt ?? this.hatchedAt,
      fertilizedAt: fertilizedAt ?? this.fertilizedAt,
      unfertilizedAt: unfertilizedAt ?? this.unfertilizedAt,
      fledgedAt: fledgedAt ?? this.fledgedAt,
      diedAt: diedAt ?? this.diedAt,
      status: status ?? this.status,
      ringnumber: ringnumber ?? this.ringnumber,
      color: color ?? this.color,
      cage: cage ?? this.cage,
      species: species ?? this.species,
      birdId: birdId ?? this.birdId,
      notes: notes ?? this.notes,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (brood.present) {
      map['brood'] = Variable<String>(brood.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (laidAt.present) {
      map['laid_at'] = Variable<DateTime>(laidAt.value);
    }
    if (hatchedAt.present) {
      map['hatched_at'] = Variable<DateTime>(hatchedAt.value);
    }
    if (fertilizedAt.present) {
      map['fertilized_at'] = Variable<DateTime>(fertilizedAt.value);
    }
    if (unfertilizedAt.present) {
      map['unfertilized_at'] = Variable<DateTime>(unfertilizedAt.value);
    }
    if (fledgedAt.present) {
      map['fledged_at'] = Variable<DateTime>(fledgedAt.value);
    }
    if (diedAt.present) {
      map['died_at'] = Variable<DateTime>(diedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (ringnumber.present) {
      map['ringnumber'] = Variable<String>(ringnumber.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (cage.present) {
      map['cage'] = Variable<String>(cage.value);
    }
    if (species.present) {
      map['species'] = Variable<String>(species.value);
    }
    if (birdId.present) {
      map['bird_id'] = Variable<String>(birdId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EggsCompanion(')
          ..write('id: $id, ')
          ..write('brood: $brood, ')
          ..write('number: $number, ')
          ..write('laidAt: $laidAt, ')
          ..write('hatchedAt: $hatchedAt, ')
          ..write('fertilizedAt: $fertilizedAt, ')
          ..write('unfertilizedAt: $unfertilizedAt, ')
          ..write('fledgedAt: $fledgedAt, ')
          ..write('diedAt: $diedAt, ')
          ..write('status: $status, ')
          ..write('ringnumber: $ringnumber, ')
          ..write('color: $color, ')
          ..write('cage: $cage, ')
          ..write('species: $species, ')
          ..write('birdId: $birdId, ')
          ..write('notes: $notes, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BirdImagesTable extends BirdImages
    with TableInfo<$BirdImagesTable, BirdImage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BirdImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _birdMeta = const VerificationMeta('bird');
  @override
  late final GeneratedColumn<String> bird = GeneratedColumn<String>(
      'bird', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hashMeta = const VerificationMeta('hash');
  @override
  late final GeneratedColumn<String> hash = GeneratedColumn<String>(
      'hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _positionMeta =
      const VerificationMeta('position');
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
      'position', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, bird, hash, position, created, updated, workspaceId, deleted];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bird_images';
  @override
  VerificationContext validateIntegrity(Insertable<BirdImage> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('bird')) {
      context.handle(
          _birdMeta, bird.isAcceptableOrUnknown(data['bird']!, _birdMeta));
    } else if (isInserting) {
      context.missing(_birdMeta);
    }
    if (data.containsKey('hash')) {
      context.handle(
          _hashMeta, hash.isAcceptableOrUnknown(data['hash']!, _hashMeta));
    } else if (isInserting) {
      context.missing(_hashMeta);
    }
    if (data.containsKey('position')) {
      context.handle(_positionMeta,
          position.isAcceptableOrUnknown(data['position']!, _positionMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BirdImage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BirdImage(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      bird: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bird'])!,
      hash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hash'])!,
      position: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}position'])!,
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $BirdImagesTable createAlias(String alias) {
    return $BirdImagesTable(attachedDatabase, alias);
  }
}

class BirdImage extends DataClass implements Insertable<BirdImage> {
  final String id;
  final String bird;
  final String hash;
  final int position;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const BirdImage(
      {required this.id,
      required this.bird,
      required this.hash,
      required this.position,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['bird'] = Variable<String>(bird);
    map['hash'] = Variable<String>(hash);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  BirdImagesCompanion toCompanion(bool nullToAbsent) {
    return BirdImagesCompanion(
      id: Value(id),
      bird: Value(bird),
      hash: Value(hash),
      position: Value(position),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory BirdImage.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BirdImage(
      id: serializer.fromJson<String>(json['id']),
      bird: serializer.fromJson<String>(json['bird']),
      hash: serializer.fromJson<String>(json['hash']),
      position: serializer.fromJson<int>(json['position']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'bird': serializer.toJson<String>(bird),
      'hash': serializer.toJson<String>(hash),
      'position': serializer.toJson<int>(position),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  BirdImage copyWith(
          {String? id,
          String? bird,
          String? hash,
          int? position,
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      BirdImage(
        id: id ?? this.id,
        bird: bird ?? this.bird,
        hash: hash ?? this.hash,
        position: position ?? this.position,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  BirdImage copyWithCompanion(BirdImagesCompanion data) {
    return BirdImage(
      id: data.id.present ? data.id.value : this.id,
      bird: data.bird.present ? data.bird.value : this.bird,
      hash: data.hash.present ? data.hash.value : this.hash,
      position: data.position.present ? data.position.value : this.position,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BirdImage(')
          ..write('id: $id, ')
          ..write('bird: $bird, ')
          ..write('hash: $hash, ')
          ..write('position: $position, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, bird, hash, position, created, updated, workspaceId, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BirdImage &&
          other.id == this.id &&
          other.bird == this.bird &&
          other.hash == this.hash &&
          other.position == this.position &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class BirdImagesCompanion extends UpdateCompanion<BirdImage> {
  final Value<String> id;
  final Value<String> bird;
  final Value<String> hash;
  final Value<int> position;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const BirdImagesCompanion({
    this.id = const Value.absent(),
    this.bird = const Value.absent(),
    this.hash = const Value.absent(),
    this.position = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BirdImagesCompanion.insert({
    required String id,
    required String bird,
    required String hash,
    this.position = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        bird = Value(bird),
        hash = Value(hash);
  static Insertable<BirdImage> custom({
    Expression<String>? id,
    Expression<String>? bird,
    Expression<String>? hash,
    Expression<int>? position,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bird != null) 'bird': bird,
      if (hash != null) 'hash': hash,
      if (position != null) 'position': position,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BirdImagesCompanion copyWith(
      {Value<String>? id,
      Value<String>? bird,
      Value<String>? hash,
      Value<int>? position,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return BirdImagesCompanion(
      id: id ?? this.id,
      bird: bird ?? this.bird,
      hash: hash ?? this.hash,
      position: position ?? this.position,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (bird.present) {
      map['bird'] = Variable<String>(bird.value);
    }
    if (hash.present) {
      map['hash'] = Variable<String>(hash.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BirdImagesCompanion(')
          ..write('id: $id, ')
          ..write('bird: $bird, ')
          ..write('hash: $hash, ')
          ..write('position: $position, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContactsTable extends Contacts with TableInfo<$ContactsTable, Contact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
      'number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cellPhoneNumberMeta =
      const VerificationMeta('cellPhoneNumber');
  @override
  late final GeneratedColumn<String> cellPhoneNumber = GeneratedColumn<String>(
      'cell_phone_number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _firstNameMeta =
      const VerificationMeta('firstName');
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
      'first_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastNameMeta =
      const VerificationMeta('lastName');
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
      'last_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
      'city', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _countryMeta =
      const VerificationMeta('country');
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
      'country', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _postalCodeMeta =
      const VerificationMeta('postalCode');
  @override
  late final GeneratedColumn<String> postalCode = GeneratedColumn<String>(
      'postal_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _websiteMeta =
      const VerificationMeta('website');
  @override
  late final GeneratedColumn<String> website = GeneratedColumn<String>(
      'website', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isAppUserMeta =
      const VerificationMeta('isAppUser');
  @override
  late final GeneratedColumn<bool> isAppUser = GeneratedColumn<bool>(
      'is_app_user', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_app_user" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _userMeta = const VerificationMeta('user');
  @override
  late final GeneratedColumn<String> user = GeneratedColumn<String>(
      'user', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _photoHashMeta =
      const VerificationMeta('photoHash');
  @override
  late final GeneratedColumn<String> photoHash = GeneratedColumn<String>(
      'photo_hash', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        number,
        phone,
        cellPhoneNumber,
        title,
        firstName,
        lastName,
        email,
        address,
        city,
        country,
        postalCode,
        website,
        isAppUser,
        user,
        created,
        updated,
        workspaceId,
        deleted,
        photoHash
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts';
  @override
  VerificationContext validateIntegrity(Insertable<Contact> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('number')) {
      context.handle(_numberMeta,
          number.isAcceptableOrUnknown(data['number']!, _numberMeta));
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('cell_phone_number')) {
      context.handle(
          _cellPhoneNumberMeta,
          cellPhoneNumber.isAcceptableOrUnknown(
              data['cell_phone_number']!, _cellPhoneNumberMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('first_name')) {
      context.handle(_firstNameMeta,
          firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta));
    }
    if (data.containsKey('last_name')) {
      context.handle(_lastNameMeta,
          lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('city')) {
      context.handle(
          _cityMeta, city.isAcceptableOrUnknown(data['city']!, _cityMeta));
    }
    if (data.containsKey('country')) {
      context.handle(_countryMeta,
          country.isAcceptableOrUnknown(data['country']!, _countryMeta));
    }
    if (data.containsKey('postal_code')) {
      context.handle(
          _postalCodeMeta,
          postalCode.isAcceptableOrUnknown(
              data['postal_code']!, _postalCodeMeta));
    }
    if (data.containsKey('website')) {
      context.handle(_websiteMeta,
          website.isAcceptableOrUnknown(data['website']!, _websiteMeta));
    }
    if (data.containsKey('is_app_user')) {
      context.handle(
          _isAppUserMeta,
          isAppUser.isAcceptableOrUnknown(
              data['is_app_user']!, _isAppUserMeta));
    }
    if (data.containsKey('user')) {
      context.handle(
          _userMeta, user.isAcceptableOrUnknown(data['user']!, _userMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    if (data.containsKey('photo_hash')) {
      context.handle(_photoHashMeta,
          photoHash.isAcceptableOrUnknown(data['photo_hash']!, _photoHashMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Contact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Contact(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      number: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}number']),
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      cellPhoneNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}cell_phone_number']),
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      firstName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}first_name']),
      lastName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_name']),
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      city: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}city']),
      country: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country']),
      postalCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}postal_code']),
      website: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}website']),
      isAppUser: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_app_user'])!,
      user: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
      photoHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_hash']),
    );
  }

  @override
  $ContactsTable createAlias(String alias) {
    return $ContactsTable(attachedDatabase, alias);
  }
}

class Contact extends DataClass implements Insertable<Contact> {
  final String id;
  final String? number;
  final String? phone;
  final String? cellPhoneNumber;
  final String? title;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? address;
  final String? city;
  final String? country;
  final String? postalCode;
  final String? website;
  final bool isAppUser;
  final String? user;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;

  /// The contact's photo in the local ImageStore, like [BirdImages.hash].
  final String? photoHash;
  const Contact(
      {required this.id,
      this.number,
      this.phone,
      this.cellPhoneNumber,
      this.title,
      this.firstName,
      this.lastName,
      this.email,
      this.address,
      this.city,
      this.country,
      this.postalCode,
      this.website,
      required this.isAppUser,
      this.user,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted,
      this.photoHash});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || number != null) {
      map['number'] = Variable<String>(number);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || cellPhoneNumber != null) {
      map['cell_phone_number'] = Variable<String>(cellPhoneNumber);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || firstName != null) {
      map['first_name'] = Variable<String>(firstName);
    }
    if (!nullToAbsent || lastName != null) {
      map['last_name'] = Variable<String>(lastName);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    if (!nullToAbsent || country != null) {
      map['country'] = Variable<String>(country);
    }
    if (!nullToAbsent || postalCode != null) {
      map['postal_code'] = Variable<String>(postalCode);
    }
    if (!nullToAbsent || website != null) {
      map['website'] = Variable<String>(website);
    }
    map['is_app_user'] = Variable<bool>(isAppUser);
    if (!nullToAbsent || user != null) {
      map['user'] = Variable<String>(user);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    if (!nullToAbsent || photoHash != null) {
      map['photo_hash'] = Variable<String>(photoHash);
    }
    return map;
  }

  ContactsCompanion toCompanion(bool nullToAbsent) {
    return ContactsCompanion(
      id: Value(id),
      number:
          number == null && nullToAbsent ? const Value.absent() : Value(number),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      cellPhoneNumber: cellPhoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(cellPhoneNumber),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      firstName: firstName == null && nullToAbsent
          ? const Value.absent()
          : Value(firstName),
      lastName: lastName == null && nullToAbsent
          ? const Value.absent()
          : Value(lastName),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      country: country == null && nullToAbsent
          ? const Value.absent()
          : Value(country),
      postalCode: postalCode == null && nullToAbsent
          ? const Value.absent()
          : Value(postalCode),
      website: website == null && nullToAbsent
          ? const Value.absent()
          : Value(website),
      isAppUser: Value(isAppUser),
      user: user == null && nullToAbsent ? const Value.absent() : Value(user),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
      photoHash: photoHash == null && nullToAbsent
          ? const Value.absent()
          : Value(photoHash),
    );
  }

  factory Contact.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Contact(
      id: serializer.fromJson<String>(json['id']),
      number: serializer.fromJson<String?>(json['number']),
      phone: serializer.fromJson<String?>(json['phone']),
      cellPhoneNumber: serializer.fromJson<String?>(json['cellPhoneNumber']),
      title: serializer.fromJson<String?>(json['title']),
      firstName: serializer.fromJson<String?>(json['firstName']),
      lastName: serializer.fromJson<String?>(json['lastName']),
      email: serializer.fromJson<String?>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      city: serializer.fromJson<String?>(json['city']),
      country: serializer.fromJson<String?>(json['country']),
      postalCode: serializer.fromJson<String?>(json['postalCode']),
      website: serializer.fromJson<String?>(json['website']),
      isAppUser: serializer.fromJson<bool>(json['isAppUser']),
      user: serializer.fromJson<String?>(json['user']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
      photoHash: serializer.fromJson<String?>(json['photoHash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'number': serializer.toJson<String?>(number),
      'phone': serializer.toJson<String?>(phone),
      'cellPhoneNumber': serializer.toJson<String?>(cellPhoneNumber),
      'title': serializer.toJson<String?>(title),
      'firstName': serializer.toJson<String?>(firstName),
      'lastName': serializer.toJson<String?>(lastName),
      'email': serializer.toJson<String?>(email),
      'address': serializer.toJson<String?>(address),
      'city': serializer.toJson<String?>(city),
      'country': serializer.toJson<String?>(country),
      'postalCode': serializer.toJson<String?>(postalCode),
      'website': serializer.toJson<String?>(website),
      'isAppUser': serializer.toJson<bool>(isAppUser),
      'user': serializer.toJson<String?>(user),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
      'photoHash': serializer.toJson<String?>(photoHash),
    };
  }

  Contact copyWith(
          {String? id,
          Value<String?> number = const Value.absent(),
          Value<String?> phone = const Value.absent(),
          Value<String?> cellPhoneNumber = const Value.absent(),
          Value<String?> title = const Value.absent(),
          Value<String?> firstName = const Value.absent(),
          Value<String?> lastName = const Value.absent(),
          Value<String?> email = const Value.absent(),
          Value<String?> address = const Value.absent(),
          Value<String?> city = const Value.absent(),
          Value<String?> country = const Value.absent(),
          Value<String?> postalCode = const Value.absent(),
          Value<String?> website = const Value.absent(),
          bool? isAppUser,
          Value<String?> user = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent(),
          Value<String?> photoHash = const Value.absent()}) =>
      Contact(
        id: id ?? this.id,
        number: number.present ? number.value : this.number,
        phone: phone.present ? phone.value : this.phone,
        cellPhoneNumber: cellPhoneNumber.present
            ? cellPhoneNumber.value
            : this.cellPhoneNumber,
        title: title.present ? title.value : this.title,
        firstName: firstName.present ? firstName.value : this.firstName,
        lastName: lastName.present ? lastName.value : this.lastName,
        email: email.present ? email.value : this.email,
        address: address.present ? address.value : this.address,
        city: city.present ? city.value : this.city,
        country: country.present ? country.value : this.country,
        postalCode: postalCode.present ? postalCode.value : this.postalCode,
        website: website.present ? website.value : this.website,
        isAppUser: isAppUser ?? this.isAppUser,
        user: user.present ? user.value : this.user,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
        photoHash: photoHash.present ? photoHash.value : this.photoHash,
      );
  Contact copyWithCompanion(ContactsCompanion data) {
    return Contact(
      id: data.id.present ? data.id.value : this.id,
      number: data.number.present ? data.number.value : this.number,
      phone: data.phone.present ? data.phone.value : this.phone,
      cellPhoneNumber: data.cellPhoneNumber.present
          ? data.cellPhoneNumber.value
          : this.cellPhoneNumber,
      title: data.title.present ? data.title.value : this.title,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      city: data.city.present ? data.city.value : this.city,
      country: data.country.present ? data.country.value : this.country,
      postalCode:
          data.postalCode.present ? data.postalCode.value : this.postalCode,
      website: data.website.present ? data.website.value : this.website,
      isAppUser: data.isAppUser.present ? data.isAppUser.value : this.isAppUser,
      user: data.user.present ? data.user.value : this.user,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      photoHash: data.photoHash.present ? data.photoHash.value : this.photoHash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Contact(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('phone: $phone, ')
          ..write('cellPhoneNumber: $cellPhoneNumber, ')
          ..write('title: $title, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('country: $country, ')
          ..write('postalCode: $postalCode, ')
          ..write('website: $website, ')
          ..write('isAppUser: $isAppUser, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('photoHash: $photoHash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      number,
      phone,
      cellPhoneNumber,
      title,
      firstName,
      lastName,
      email,
      address,
      city,
      country,
      postalCode,
      website,
      isAppUser,
      user,
      created,
      updated,
      workspaceId,
      deleted,
      photoHash);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Contact &&
          other.id == this.id &&
          other.number == this.number &&
          other.phone == this.phone &&
          other.cellPhoneNumber == this.cellPhoneNumber &&
          other.title == this.title &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.email == this.email &&
          other.address == this.address &&
          other.city == this.city &&
          other.country == this.country &&
          other.postalCode == this.postalCode &&
          other.website == this.website &&
          other.isAppUser == this.isAppUser &&
          other.user == this.user &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted &&
          other.photoHash == this.photoHash);
}

class ContactsCompanion extends UpdateCompanion<Contact> {
  final Value<String> id;
  final Value<String?> number;
  final Value<String?> phone;
  final Value<String?> cellPhoneNumber;
  final Value<String?> title;
  final Value<String?> firstName;
  final Value<String?> lastName;
  final Value<String?> email;
  final Value<String?> address;
  final Value<String?> city;
  final Value<String?> country;
  final Value<String?> postalCode;
  final Value<String?> website;
  final Value<bool> isAppUser;
  final Value<String?> user;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<String?> photoHash;
  final Value<int> rowid;
  const ContactsCompanion({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.phone = const Value.absent(),
    this.cellPhoneNumber = const Value.absent(),
    this.title = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.city = const Value.absent(),
    this.country = const Value.absent(),
    this.postalCode = const Value.absent(),
    this.website = const Value.absent(),
    this.isAppUser = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.photoHash = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContactsCompanion.insert({
    required String id,
    this.number = const Value.absent(),
    this.phone = const Value.absent(),
    this.cellPhoneNumber = const Value.absent(),
    this.title = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.city = const Value.absent(),
    this.country = const Value.absent(),
    this.postalCode = const Value.absent(),
    this.website = const Value.absent(),
    this.isAppUser = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.photoHash = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Contact> custom({
    Expression<String>? id,
    Expression<String>? number,
    Expression<String>? phone,
    Expression<String>? cellPhoneNumber,
    Expression<String>? title,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? city,
    Expression<String>? country,
    Expression<String>? postalCode,
    Expression<String>? website,
    Expression<bool>? isAppUser,
    Expression<String>? user,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<String>? photoHash,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (number != null) 'number': number,
      if (phone != null) 'phone': phone,
      if (cellPhoneNumber != null) 'cell_phone_number': cellPhoneNumber,
      if (title != null) 'title': title,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (city != null) 'city': city,
      if (country != null) 'country': country,
      if (postalCode != null) 'postal_code': postalCode,
      if (website != null) 'website': website,
      if (isAppUser != null) 'is_app_user': isAppUser,
      if (user != null) 'user': user,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (photoHash != null) 'photo_hash': photoHash,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContactsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? number,
      Value<String?>? phone,
      Value<String?>? cellPhoneNumber,
      Value<String?>? title,
      Value<String?>? firstName,
      Value<String?>? lastName,
      Value<String?>? email,
      Value<String?>? address,
      Value<String?>? city,
      Value<String?>? country,
      Value<String?>? postalCode,
      Value<String?>? website,
      Value<bool>? isAppUser,
      Value<String?>? user,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<String?>? photoHash,
      Value<int>? rowid}) {
    return ContactsCompanion(
      id: id ?? this.id,
      number: number ?? this.number,
      phone: phone ?? this.phone,
      cellPhoneNumber: cellPhoneNumber ?? this.cellPhoneNumber,
      title: title ?? this.title,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      website: website ?? this.website,
      isAppUser: isAppUser ?? this.isAppUser,
      user: user ?? this.user,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      photoHash: photoHash ?? this.photoHash,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (cellPhoneNumber.present) {
      map['cell_phone_number'] = Variable<String>(cellPhoneNumber.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (postalCode.present) {
      map['postal_code'] = Variable<String>(postalCode.value);
    }
    if (website.present) {
      map['website'] = Variable<String>(website.value);
    }
    if (isAppUser.present) {
      map['is_app_user'] = Variable<bool>(isAppUser.value);
    }
    if (user.present) {
      map['user'] = Variable<String>(user.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (photoHash.present) {
      map['photo_hash'] = Variable<String>(photoHash.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsCompanion(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('phone: $phone, ')
          ..write('cellPhoneNumber: $cellPhoneNumber, ')
          ..write('title: $title, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('country: $country, ')
          ..write('postalCode: $postalCode, ')
          ..write('website: $website, ')
          ..write('isAppUser: $isAppUser, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('photoHash: $photoHash, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinancesTable extends Finances with TableInfo<$FinancesTable, Finance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _birdMeta = const VerificationMeta('bird');
  @override
  late final GeneratedColumn<String> bird = GeneratedColumn<String>(
      'bird', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        category,
        title,
        amount,
        notes,
        bird,
        date,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finances';
  @override
  VerificationContext validateIntegrity(Insertable<Finance> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('bird')) {
      context.handle(
          _birdMeta, bird.isAcceptableOrUnknown(data['bird']!, _birdMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Finance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Finance(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      bird: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bird']),
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $FinancesTable createAlias(String alias) {
    return $FinancesTable(attachedDatabase, alias);
  }
}

class Finance extends DataClass implements Insertable<Finance> {
  final String id;
  final String category;
  final String title;
  final double amount;
  final String? notes;
  final String? bird;
  final DateTime? date;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const Finance(
      {required this.id,
      required this.category,
      required this.title,
      required this.amount,
      this.notes,
      this.bird,
      this.date,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['category'] = Variable<String>(category);
    map['title'] = Variable<String>(title);
    map['amount'] = Variable<double>(amount);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || bird != null) {
      map['bird'] = Variable<String>(bird);
    }
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<DateTime>(date);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  FinancesCompanion toCompanion(bool nullToAbsent) {
    return FinancesCompanion(
      id: Value(id),
      category: Value(category),
      title: Value(title),
      amount: Value(amount),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      bird: bird == null && nullToAbsent ? const Value.absent() : Value(bird),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory Finance.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Finance(
      id: serializer.fromJson<String>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      title: serializer.fromJson<String>(json['title']),
      amount: serializer.fromJson<double>(json['amount']),
      notes: serializer.fromJson<String?>(json['notes']),
      bird: serializer.fromJson<String?>(json['bird']),
      date: serializer.fromJson<DateTime?>(json['date']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'category': serializer.toJson<String>(category),
      'title': serializer.toJson<String>(title),
      'amount': serializer.toJson<double>(amount),
      'notes': serializer.toJson<String?>(notes),
      'bird': serializer.toJson<String?>(bird),
      'date': serializer.toJson<DateTime?>(date),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  Finance copyWith(
          {String? id,
          String? category,
          String? title,
          double? amount,
          Value<String?> notes = const Value.absent(),
          Value<String?> bird = const Value.absent(),
          Value<DateTime?> date = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      Finance(
        id: id ?? this.id,
        category: category ?? this.category,
        title: title ?? this.title,
        amount: amount ?? this.amount,
        notes: notes.present ? notes.value : this.notes,
        bird: bird.present ? bird.value : this.bird,
        date: date.present ? date.value : this.date,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  Finance copyWithCompanion(FinancesCompanion data) {
    return Finance(
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      title: data.title.present ? data.title.value : this.title,
      amount: data.amount.present ? data.amount.value : this.amount,
      notes: data.notes.present ? data.notes.value : this.notes,
      bird: data.bird.present ? data.bird.value : this.bird,
      date: data.date.present ? data.date.value : this.date,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Finance(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('title: $title, ')
          ..write('amount: $amount, ')
          ..write('notes: $notes, ')
          ..write('bird: $bird, ')
          ..write('date: $date, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, category, title, amount, notes, bird,
      date, created, updated, workspaceId, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Finance &&
          other.id == this.id &&
          other.category == this.category &&
          other.title == this.title &&
          other.amount == this.amount &&
          other.notes == this.notes &&
          other.bird == this.bird &&
          other.date == this.date &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class FinancesCompanion extends UpdateCompanion<Finance> {
  final Value<String> id;
  final Value<String> category;
  final Value<String> title;
  final Value<double> amount;
  final Value<String?> notes;
  final Value<String?> bird;
  final Value<DateTime?> date;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const FinancesCompanion({
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.title = const Value.absent(),
    this.amount = const Value.absent(),
    this.notes = const Value.absent(),
    this.bird = const Value.absent(),
    this.date = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinancesCompanion.insert({
    required String id,
    required String category,
    required String title,
    required double amount,
    this.notes = const Value.absent(),
    this.bird = const Value.absent(),
    this.date = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        category = Value(category),
        title = Value(title),
        amount = Value(amount);
  static Insertable<Finance> custom({
    Expression<String>? id,
    Expression<String>? category,
    Expression<String>? title,
    Expression<double>? amount,
    Expression<String>? notes,
    Expression<String>? bird,
    Expression<DateTime>? date,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (title != null) 'title': title,
      if (amount != null) 'amount': amount,
      if (notes != null) 'notes': notes,
      if (bird != null) 'bird': bird,
      if (date != null) 'date': date,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinancesCompanion copyWith(
      {Value<String>? id,
      Value<String>? category,
      Value<String>? title,
      Value<double>? amount,
      Value<String?>? notes,
      Value<String?>? bird,
      Value<DateTime?>? date,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return FinancesCompanion(
      id: id ?? this.id,
      category: category ?? this.category,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      notes: notes ?? this.notes,
      bird: bird ?? this.bird,
      date: date ?? this.date,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (bird.present) {
      map['bird'] = Variable<String>(bird.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinancesCompanion(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('title: $title, ')
          ..write('amount: $amount, ')
          ..write('notes: $notes, ')
          ..write('bird: $bird, ')
          ..write('date: $date, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FinanceCategoriesTable extends FinanceCategories
    with TableInfo<$FinanceCategoriesTable, FinanceCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinanceCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
      'color', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, color, kind, notes, created, updated, workspaceId, deleted];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'finance_categories';
  @override
  VerificationContext validateIntegrity(Insertable<FinanceCategory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceCategory(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $FinanceCategoriesTable createAlias(String alias) {
    return $FinanceCategoriesTable(attachedDatabase, alias);
  }
}

class FinanceCategory extends DataClass implements Insertable<FinanceCategory> {
  final String id;
  final String name;
  final String color;
  final String kind;
  final String? notes;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const FinanceCategory(
      {required this.id,
      required this.name,
      required this.color,
      required this.kind,
      this.notes,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<String>(color);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  FinanceCategoriesCompanion toCompanion(bool nullToAbsent) {
    return FinanceCategoriesCompanion(
      id: Value(id),
      name: Value(name),
      color: Value(color),
      kind: Value(kind),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory FinanceCategory.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceCategory(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<String>(json['color']),
      kind: serializer.fromJson<String>(json['kind']),
      notes: serializer.fromJson<String?>(json['notes']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<String>(color),
      'kind': serializer.toJson<String>(kind),
      'notes': serializer.toJson<String?>(notes),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  FinanceCategory copyWith(
          {String? id,
          String? name,
          String? color,
          String? kind,
          Value<String?> notes = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      FinanceCategory(
        id: id ?? this.id,
        name: name ?? this.name,
        color: color ?? this.color,
        kind: kind ?? this.kind,
        notes: notes.present ? notes.value : this.notes,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  FinanceCategory copyWithCompanion(FinanceCategoriesCompanion data) {
    return FinanceCategory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      kind: data.kind.present ? data.kind.value : this.kind,
      notes: data.notes.present ? data.notes.value : this.notes,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceCategory(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('kind: $kind, ')
          ..write('notes: $notes, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, name, color, kind, notes, created, updated, workspaceId, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceCategory &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.kind == this.kind &&
          other.notes == this.notes &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class FinanceCategoriesCompanion extends UpdateCompanion<FinanceCategory> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> color;
  final Value<String> kind;
  final Value<String?> notes;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const FinanceCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.kind = const Value.absent(),
    this.notes = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FinanceCategoriesCompanion.insert({
    required String id,
    required String name,
    required String color,
    required String kind,
    this.notes = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        color = Value(color),
        kind = Value(kind);
  static Insertable<FinanceCategory> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? color,
    Expression<String>? kind,
    Expression<String>? notes,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (kind != null) 'kind': kind,
      if (notes != null) 'notes': notes,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FinanceCategoriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? color,
      Value<String>? kind,
      Value<String?>? notes,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return FinanceCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      kind: kind ?? this.kind,
      notes: notes ?? this.notes,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinanceCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('kind: $kind, ')
          ..write('notes: $notes, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpeciesTableTable extends SpeciesTable
    with TableInfo<$SpeciesTableTable, SpeciesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeciesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _latNameMeta =
      const VerificationMeta('latName');
  @override
  late final GeneratedColumn<String> latName = GeneratedColumn<String>(
      'lat_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _imageUrlMeta =
      const VerificationMeta('imageUrl');
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
      'image_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _incubationDaysMeta =
      const VerificationMeta('incubationDays');
  @override
  late final GeneratedColumn<int> incubationDays = GeneratedColumn<int>(
      'incubation_days', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _fledgeDaysMeta =
      const VerificationMeta('fledgeDays');
  @override
  late final GeneratedColumn<int> fledgeDays = GeneratedColumn<int>(
      'fledge_days', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _endangeredMeta =
      const VerificationMeta('endangered');
  @override
  late final GeneratedColumn<bool> endangered = GeneratedColumn<bool>(
      'endangered', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("endangered" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _reportableMeta =
      const VerificationMeta('reportable');
  @override
  late final GeneratedColumn<bool> reportable = GeneratedColumn<bool>(
      'reportable', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("reportable" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userMeta = const VerificationMeta('user');
  @override
  late final GeneratedColumn<String> user = GeneratedColumn<String>(
      'user', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        latName,
        imageUrl,
        incubationDays,
        fledgeDays,
        endangered,
        reportable,
        notes,
        user,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'species';
  @override
  VerificationContext validateIntegrity(Insertable<SpeciesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('lat_name')) {
      context.handle(_latNameMeta,
          latName.isAcceptableOrUnknown(data['lat_name']!, _latNameMeta));
    }
    if (data.containsKey('image_url')) {
      context.handle(_imageUrlMeta,
          imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta));
    }
    if (data.containsKey('incubation_days')) {
      context.handle(
          _incubationDaysMeta,
          incubationDays.isAcceptableOrUnknown(
              data['incubation_days']!, _incubationDaysMeta));
    }
    if (data.containsKey('fledge_days')) {
      context.handle(
          _fledgeDaysMeta,
          fledgeDays.isAcceptableOrUnknown(
              data['fledge_days']!, _fledgeDaysMeta));
    }
    if (data.containsKey('endangered')) {
      context.handle(
          _endangeredMeta,
          endangered.isAcceptableOrUnknown(
              data['endangered']!, _endangeredMeta));
    }
    if (data.containsKey('reportable')) {
      context.handle(
          _reportableMeta,
          reportable.isAcceptableOrUnknown(
              data['reportable']!, _reportableMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('user')) {
      context.handle(
          _userMeta, user.isAcceptableOrUnknown(data['user']!, _userMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeciesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeciesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      latName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lat_name']),
      imageUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_url']),
      incubationDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}incubation_days']),
      fledgeDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fledge_days']),
      endangered: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}endangered'])!,
      reportable: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}reportable'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      user: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $SpeciesTableTable createAlias(String alias) {
    return $SpeciesTableTable(attachedDatabase, alias);
  }
}

class SpeciesTableData extends DataClass
    implements Insertable<SpeciesTableData> {
  final String id;
  final String? name;
  final String? latName;
  final String? imageUrl;
  final int? incubationDays;
  final int? fledgeDays;
  final bool endangered;
  final bool reportable;
  final String? notes;
  final String? user;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const SpeciesTableData(
      {required this.id,
      this.name,
      this.latName,
      this.imageUrl,
      this.incubationDays,
      this.fledgeDays,
      required this.endangered,
      required this.reportable,
      this.notes,
      this.user,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || latName != null) {
      map['lat_name'] = Variable<String>(latName);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || incubationDays != null) {
      map['incubation_days'] = Variable<int>(incubationDays);
    }
    if (!nullToAbsent || fledgeDays != null) {
      map['fledge_days'] = Variable<int>(fledgeDays);
    }
    map['endangered'] = Variable<bool>(endangered);
    map['reportable'] = Variable<bool>(reportable);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || user != null) {
      map['user'] = Variable<String>(user);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  SpeciesTableCompanion toCompanion(bool nullToAbsent) {
    return SpeciesTableCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      latName: latName == null && nullToAbsent
          ? const Value.absent()
          : Value(latName),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      incubationDays: incubationDays == null && nullToAbsent
          ? const Value.absent()
          : Value(incubationDays),
      fledgeDays: fledgeDays == null && nullToAbsent
          ? const Value.absent()
          : Value(fledgeDays),
      endangered: Value(endangered),
      reportable: Value(reportable),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      user: user == null && nullToAbsent ? const Value.absent() : Value(user),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory SpeciesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeciesTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      latName: serializer.fromJson<String?>(json['latName']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      incubationDays: serializer.fromJson<int?>(json['incubationDays']),
      fledgeDays: serializer.fromJson<int?>(json['fledgeDays']),
      endangered: serializer.fromJson<bool>(json['endangered']),
      reportable: serializer.fromJson<bool>(json['reportable']),
      notes: serializer.fromJson<String?>(json['notes']),
      user: serializer.fromJson<String?>(json['user']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String?>(name),
      'latName': serializer.toJson<String?>(latName),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'incubationDays': serializer.toJson<int?>(incubationDays),
      'fledgeDays': serializer.toJson<int?>(fledgeDays),
      'endangered': serializer.toJson<bool>(endangered),
      'reportable': serializer.toJson<bool>(reportable),
      'notes': serializer.toJson<String?>(notes),
      'user': serializer.toJson<String?>(user),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  SpeciesTableData copyWith(
          {String? id,
          Value<String?> name = const Value.absent(),
          Value<String?> latName = const Value.absent(),
          Value<String?> imageUrl = const Value.absent(),
          Value<int?> incubationDays = const Value.absent(),
          Value<int?> fledgeDays = const Value.absent(),
          bool? endangered,
          bool? reportable,
          Value<String?> notes = const Value.absent(),
          Value<String?> user = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      SpeciesTableData(
        id: id ?? this.id,
        name: name.present ? name.value : this.name,
        latName: latName.present ? latName.value : this.latName,
        imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
        incubationDays:
            incubationDays.present ? incubationDays.value : this.incubationDays,
        fledgeDays: fledgeDays.present ? fledgeDays.value : this.fledgeDays,
        endangered: endangered ?? this.endangered,
        reportable: reportable ?? this.reportable,
        notes: notes.present ? notes.value : this.notes,
        user: user.present ? user.value : this.user,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  SpeciesTableData copyWithCompanion(SpeciesTableCompanion data) {
    return SpeciesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      latName: data.latName.present ? data.latName.value : this.latName,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      incubationDays: data.incubationDays.present
          ? data.incubationDays.value
          : this.incubationDays,
      fledgeDays:
          data.fledgeDays.present ? data.fledgeDays.value : this.fledgeDays,
      endangered:
          data.endangered.present ? data.endangered.value : this.endangered,
      reportable:
          data.reportable.present ? data.reportable.value : this.reportable,
      notes: data.notes.present ? data.notes.value : this.notes,
      user: data.user.present ? data.user.value : this.user,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('latName: $latName, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('incubationDays: $incubationDays, ')
          ..write('fledgeDays: $fledgeDays, ')
          ..write('endangered: $endangered, ')
          ..write('reportable: $reportable, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      latName,
      imageUrl,
      incubationDays,
      fledgeDays,
      endangered,
      reportable,
      notes,
      user,
      created,
      updated,
      workspaceId,
      deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeciesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.latName == this.latName &&
          other.imageUrl == this.imageUrl &&
          other.incubationDays == this.incubationDays &&
          other.fledgeDays == this.fledgeDays &&
          other.endangered == this.endangered &&
          other.reportable == this.reportable &&
          other.notes == this.notes &&
          other.user == this.user &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class SpeciesTableCompanion extends UpdateCompanion<SpeciesTableData> {
  final Value<String> id;
  final Value<String?> name;
  final Value<String?> latName;
  final Value<String?> imageUrl;
  final Value<int?> incubationDays;
  final Value<int?> fledgeDays;
  final Value<bool> endangered;
  final Value<bool> reportable;
  final Value<String?> notes;
  final Value<String?> user;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const SpeciesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.latName = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.incubationDays = const Value.absent(),
    this.fledgeDays = const Value.absent(),
    this.endangered = const Value.absent(),
    this.reportable = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpeciesTableCompanion.insert({
    required String id,
    this.name = const Value.absent(),
    this.latName = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.incubationDays = const Value.absent(),
    this.fledgeDays = const Value.absent(),
    this.endangered = const Value.absent(),
    this.reportable = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<SpeciesTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? latName,
    Expression<String>? imageUrl,
    Expression<int>? incubationDays,
    Expression<int>? fledgeDays,
    Expression<bool>? endangered,
    Expression<bool>? reportable,
    Expression<String>? notes,
    Expression<String>? user,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (latName != null) 'lat_name': latName,
      if (imageUrl != null) 'image_url': imageUrl,
      if (incubationDays != null) 'incubation_days': incubationDays,
      if (fledgeDays != null) 'fledge_days': fledgeDays,
      if (endangered != null) 'endangered': endangered,
      if (reportable != null) 'reportable': reportable,
      if (notes != null) 'notes': notes,
      if (user != null) 'user': user,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpeciesTableCompanion copyWith(
      {Value<String>? id,
      Value<String?>? name,
      Value<String?>? latName,
      Value<String?>? imageUrl,
      Value<int?>? incubationDays,
      Value<int?>? fledgeDays,
      Value<bool>? endangered,
      Value<bool>? reportable,
      Value<String?>? notes,
      Value<String?>? user,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return SpeciesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      latName: latName ?? this.latName,
      imageUrl: imageUrl ?? this.imageUrl,
      incubationDays: incubationDays ?? this.incubationDays,
      fledgeDays: fledgeDays ?? this.fledgeDays,
      endangered: endangered ?? this.endangered,
      reportable: reportable ?? this.reportable,
      notes: notes ?? this.notes,
      user: user ?? this.user,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (latName.present) {
      map['lat_name'] = Variable<String>(latName.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (incubationDays.present) {
      map['incubation_days'] = Variable<int>(incubationDays.value);
    }
    if (fledgeDays.present) {
      map['fledge_days'] = Variable<int>(fledgeDays.value);
    }
    if (endangered.present) {
      map['endangered'] = Variable<bool>(endangered.value);
    }
    if (reportable.present) {
      map['reportable'] = Variable<bool>(reportable.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (user.present) {
      map['user'] = Variable<String>(user.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('latName: $latName, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('incubationDays: $incubationDays, ')
          ..write('fledgeDays: $fledgeDays, ')
          ..write('endangered: $endangered, ')
          ..write('reportable: $reportable, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CagesTable extends Cages with TableInfo<$CagesTable, Cage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
      'width', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
      'height', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _depthMeta = const VerificationMeta('depth');
  @override
  late final GeneratedColumn<int> depth = GeneratedColumn<int>(
      'depth', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _locationMeta =
      const VerificationMeta('location');
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
      'location', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _capacityMeta =
      const VerificationMeta('capacity');
  @override
  late final GeneratedColumn<int> capacity = GeneratedColumn<int>(
      'capacity', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userMeta = const VerificationMeta('user');
  @override
  late final GeneratedColumn<String> user = GeneratedColumn<String>(
      'user', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        description,
        width,
        height,
        depth,
        type,
        location,
        capacity,
        notes,
        user,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cages';
  @override
  VerificationContext validateIntegrity(Insertable<Cage> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('width')) {
      context.handle(
          _widthMeta, width.isAcceptableOrUnknown(data['width']!, _widthMeta));
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta,
          height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    }
    if (data.containsKey('depth')) {
      context.handle(
          _depthMeta, depth.isAcceptableOrUnknown(data['depth']!, _depthMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    }
    if (data.containsKey('location')) {
      context.handle(_locationMeta,
          location.isAcceptableOrUnknown(data['location']!, _locationMeta));
    }
    if (data.containsKey('capacity')) {
      context.handle(_capacityMeta,
          capacity.isAcceptableOrUnknown(data['capacity']!, _capacityMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('user')) {
      context.handle(
          _userMeta, user.isAcceptableOrUnknown(data['user']!, _userMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cage(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      width: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}width']),
      height: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}height']),
      depth: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}depth']),
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type']),
      location: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}location']),
      capacity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}capacity']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      user: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $CagesTable createAlias(String alias) {
    return $CagesTable(attachedDatabase, alias);
  }
}

class Cage extends DataClass implements Insertable<Cage> {
  final String id;
  final String? name;
  final String? description;
  final int? width;
  final int? height;
  final int? depth;
  final String? type;
  final String? location;
  final int? capacity;
  final String? notes;
  final String? user;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const Cage(
      {required this.id,
      this.name,
      this.description,
      this.width,
      this.height,
      this.depth,
      this.type,
      this.location,
      this.capacity,
      this.notes,
      this.user,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    if (!nullToAbsent || depth != null) {
      map['depth'] = Variable<int>(depth);
    }
    if (!nullToAbsent || type != null) {
      map['type'] = Variable<String>(type);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    if (!nullToAbsent || capacity != null) {
      map['capacity'] = Variable<int>(capacity);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || user != null) {
      map['user'] = Variable<String>(user);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  CagesCompanion toCompanion(bool nullToAbsent) {
    return CagesCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      width:
          width == null && nullToAbsent ? const Value.absent() : Value(width),
      height:
          height == null && nullToAbsent ? const Value.absent() : Value(height),
      depth:
          depth == null && nullToAbsent ? const Value.absent() : Value(depth),
      type: type == null && nullToAbsent ? const Value.absent() : Value(type),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      capacity: capacity == null && nullToAbsent
          ? const Value.absent()
          : Value(capacity),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      user: user == null && nullToAbsent ? const Value.absent() : Value(user),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory Cage.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cage(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
      depth: serializer.fromJson<int?>(json['depth']),
      type: serializer.fromJson<String?>(json['type']),
      location: serializer.fromJson<String?>(json['location']),
      capacity: serializer.fromJson<int?>(json['capacity']),
      notes: serializer.fromJson<String?>(json['notes']),
      user: serializer.fromJson<String?>(json['user']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String?>(name),
      'description': serializer.toJson<String?>(description),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
      'depth': serializer.toJson<int?>(depth),
      'type': serializer.toJson<String?>(type),
      'location': serializer.toJson<String?>(location),
      'capacity': serializer.toJson<int?>(capacity),
      'notes': serializer.toJson<String?>(notes),
      'user': serializer.toJson<String?>(user),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  Cage copyWith(
          {String? id,
          Value<String?> name = const Value.absent(),
          Value<String?> description = const Value.absent(),
          Value<int?> width = const Value.absent(),
          Value<int?> height = const Value.absent(),
          Value<int?> depth = const Value.absent(),
          Value<String?> type = const Value.absent(),
          Value<String?> location = const Value.absent(),
          Value<int?> capacity = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> user = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      Cage(
        id: id ?? this.id,
        name: name.present ? name.value : this.name,
        description: description.present ? description.value : this.description,
        width: width.present ? width.value : this.width,
        height: height.present ? height.value : this.height,
        depth: depth.present ? depth.value : this.depth,
        type: type.present ? type.value : this.type,
        location: location.present ? location.value : this.location,
        capacity: capacity.present ? capacity.value : this.capacity,
        notes: notes.present ? notes.value : this.notes,
        user: user.present ? user.value : this.user,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  Cage copyWithCompanion(CagesCompanion data) {
    return Cage(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      depth: data.depth.present ? data.depth.value : this.depth,
      type: data.type.present ? data.type.value : this.type,
      location: data.location.present ? data.location.value : this.location,
      capacity: data.capacity.present ? data.capacity.value : this.capacity,
      notes: data.notes.present ? data.notes.value : this.notes,
      user: data.user.present ? data.user.value : this.user,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cage(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('depth: $depth, ')
          ..write('type: $type, ')
          ..write('location: $location, ')
          ..write('capacity: $capacity, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      description,
      width,
      height,
      depth,
      type,
      location,
      capacity,
      notes,
      user,
      created,
      updated,
      workspaceId,
      deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cage &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.width == this.width &&
          other.height == this.height &&
          other.depth == this.depth &&
          other.type == this.type &&
          other.location == this.location &&
          other.capacity == this.capacity &&
          other.notes == this.notes &&
          other.user == this.user &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class CagesCompanion extends UpdateCompanion<Cage> {
  final Value<String> id;
  final Value<String?> name;
  final Value<String?> description;
  final Value<int?> width;
  final Value<int?> height;
  final Value<int?> depth;
  final Value<String?> type;
  final Value<String?> location;
  final Value<int?> capacity;
  final Value<String?> notes;
  final Value<String?> user;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const CagesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.depth = const Value.absent(),
    this.type = const Value.absent(),
    this.location = const Value.absent(),
    this.capacity = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CagesCompanion.insert({
    required String id,
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.depth = const Value.absent(),
    this.type = const Value.absent(),
    this.location = const Value.absent(),
    this.capacity = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Cage> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<int>? width,
    Expression<int>? height,
    Expression<int>? depth,
    Expression<String>? type,
    Expression<String>? location,
    Expression<int>? capacity,
    Expression<String>? notes,
    Expression<String>? user,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (depth != null) 'depth': depth,
      if (type != null) 'type': type,
      if (location != null) 'location': location,
      if (capacity != null) 'capacity': capacity,
      if (notes != null) 'notes': notes,
      if (user != null) 'user': user,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CagesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? name,
      Value<String?>? description,
      Value<int?>? width,
      Value<int?>? height,
      Value<int?>? depth,
      Value<String?>? type,
      Value<String?>? location,
      Value<int?>? capacity,
      Value<String?>? notes,
      Value<String?>? user,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return CagesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      width: width ?? this.width,
      height: height ?? this.height,
      depth: depth ?? this.depth,
      type: type ?? this.type,
      location: location ?? this.location,
      capacity: capacity ?? this.capacity,
      notes: notes ?? this.notes,
      user: user ?? this.user,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (depth.present) {
      map['depth'] = Variable<int>(depth.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (capacity.present) {
      map['capacity'] = Variable<int>(capacity.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (user.present) {
      map['user'] = Variable<String>(user.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CagesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('depth: $depth, ')
          ..write('type: $type, ')
          ..write('location: $location, ')
          ..write('capacity: $capacity, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BirdColorsTable extends BirdColors
    with TableInfo<$BirdColorsTable, BirdColor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BirdColorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _hexMeta = const VerificationMeta('hex');
  @override
  late final GeneratedColumn<String> hex = GeneratedColumn<String>(
      'hex', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _inheritanceMeta =
      const VerificationMeta('inheritance');
  @override
  late final GeneratedColumn<String> inheritance = GeneratedColumn<String>(
      'inheritance', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userMeta = const VerificationMeta('user');
  @override
  late final GeneratedColumn<String> user = GeneratedColumn<String>(
      'user', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        hex,
        inheritance,
        notes,
        user,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bird_colors';
  @override
  VerificationContext validateIntegrity(Insertable<BirdColor> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('hex')) {
      context.handle(
          _hexMeta, hex.isAcceptableOrUnknown(data['hex']!, _hexMeta));
    }
    if (data.containsKey('inheritance')) {
      context.handle(
          _inheritanceMeta,
          inheritance.isAcceptableOrUnknown(
              data['inheritance']!, _inheritanceMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('user')) {
      context.handle(
          _userMeta, user.isAcceptableOrUnknown(data['user']!, _userMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BirdColor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BirdColor(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      hex: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hex']),
      inheritance: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}inheritance']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      user: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $BirdColorsTable createAlias(String alias) {
    return $BirdColorsTable(attachedDatabase, alias);
  }
}

class BirdColor extends DataClass implements Insertable<BirdColor> {
  final String id;
  final String? name;
  final String? hex;
  final String? inheritance;
  final String? notes;
  final String? user;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const BirdColor(
      {required this.id,
      this.name,
      this.hex,
      this.inheritance,
      this.notes,
      this.user,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || hex != null) {
      map['hex'] = Variable<String>(hex);
    }
    if (!nullToAbsent || inheritance != null) {
      map['inheritance'] = Variable<String>(inheritance);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || user != null) {
      map['user'] = Variable<String>(user);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  BirdColorsCompanion toCompanion(bool nullToAbsent) {
    return BirdColorsCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      hex: hex == null && nullToAbsent ? const Value.absent() : Value(hex),
      inheritance: inheritance == null && nullToAbsent
          ? const Value.absent()
          : Value(inheritance),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      user: user == null && nullToAbsent ? const Value.absent() : Value(user),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory BirdColor.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BirdColor(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      hex: serializer.fromJson<String?>(json['hex']),
      inheritance: serializer.fromJson<String?>(json['inheritance']),
      notes: serializer.fromJson<String?>(json['notes']),
      user: serializer.fromJson<String?>(json['user']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String?>(name),
      'hex': serializer.toJson<String?>(hex),
      'inheritance': serializer.toJson<String?>(inheritance),
      'notes': serializer.toJson<String?>(notes),
      'user': serializer.toJson<String?>(user),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  BirdColor copyWith(
          {String? id,
          Value<String?> name = const Value.absent(),
          Value<String?> hex = const Value.absent(),
          Value<String?> inheritance = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> user = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      BirdColor(
        id: id ?? this.id,
        name: name.present ? name.value : this.name,
        hex: hex.present ? hex.value : this.hex,
        inheritance: inheritance.present ? inheritance.value : this.inheritance,
        notes: notes.present ? notes.value : this.notes,
        user: user.present ? user.value : this.user,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  BirdColor copyWithCompanion(BirdColorsCompanion data) {
    return BirdColor(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      hex: data.hex.present ? data.hex.value : this.hex,
      inheritance:
          data.inheritance.present ? data.inheritance.value : this.inheritance,
      notes: data.notes.present ? data.notes.value : this.notes,
      user: data.user.present ? data.user.value : this.user,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BirdColor(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('hex: $hex, ')
          ..write('inheritance: $inheritance, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, hex, inheritance, notes, user,
      created, updated, workspaceId, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BirdColor &&
          other.id == this.id &&
          other.name == this.name &&
          other.hex == this.hex &&
          other.inheritance == this.inheritance &&
          other.notes == this.notes &&
          other.user == this.user &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class BirdColorsCompanion extends UpdateCompanion<BirdColor> {
  final Value<String> id;
  final Value<String?> name;
  final Value<String?> hex;
  final Value<String?> inheritance;
  final Value<String?> notes;
  final Value<String?> user;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const BirdColorsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.hex = const Value.absent(),
    this.inheritance = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BirdColorsCompanion.insert({
    required String id,
    this.name = const Value.absent(),
    this.hex = const Value.absent(),
    this.inheritance = const Value.absent(),
    this.notes = const Value.absent(),
    this.user = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<BirdColor> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? hex,
    Expression<String>? inheritance,
    Expression<String>? notes,
    Expression<String>? user,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (hex != null) 'hex': hex,
      if (inheritance != null) 'inheritance': inheritance,
      if (notes != null) 'notes': notes,
      if (user != null) 'user': user,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BirdColorsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? name,
      Value<String?>? hex,
      Value<String?>? inheritance,
      Value<String?>? notes,
      Value<String?>? user,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return BirdColorsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      hex: hex ?? this.hex,
      inheritance: inheritance ?? this.inheritance,
      notes: notes ?? this.notes,
      user: user ?? this.user,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (hex.present) {
      map['hex'] = Variable<String>(hex.value);
    }
    if (inheritance.present) {
      map['inheritance'] = Variable<String>(inheritance.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (user.present) {
      map['user'] = Variable<String>(user.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BirdColorsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('hex: $hex, ')
          ..write('inheritance: $inheritance, ')
          ..write('notes: $notes, ')
          ..write('user: $user, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PdfHeaderProfilesTable extends PdfHeaderProfiles
    with TableInfo<$PdfHeaderProfilesTable, PdfHeaderProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PdfHeaderProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isDefaultMeta =
      const VerificationMeta('isDefault');
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
      'is_default', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_default" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _layoutMeta = const VerificationMeta('layout');
  @override
  late final GeneratedColumn<String> layout = GeneratedColumn<String>(
      'layout', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('logoLeft'));
  static const VerificationMeta _logoHashMeta =
      const VerificationMeta('logoHash');
  @override
  late final GeneratedColumn<String> logoHash = GeneratedColumn<String>(
      'logo_hash', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _logoSizeMeta =
      const VerificationMeta('logoSize');
  @override
  late final GeneratedColumn<String> logoSize = GeneratedColumn<String>(
      'logo_size', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('medium'));
  static const VerificationMeta _titleTemplateMeta =
      const VerificationMeta('titleTemplate');
  @override
  late final GeneratedColumn<String> titleTemplate = GeneratedColumn<String>(
      'title_template', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _subtitleTemplateMeta =
      const VerificationMeta('subtitleTemplate');
  @override
  late final GeneratedColumn<String> subtitleTemplate = GeneratedColumn<String>(
      'subtitle_template', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _showAddressBlockMeta =
      const VerificationMeta('showAddressBlock');
  @override
  late final GeneratedColumn<bool> showAddressBlock = GeneratedColumn<bool>(
      'show_address_block', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("show_address_block" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _addressOverrideMeta =
      const VerificationMeta('addressOverride');
  @override
  late final GeneratedColumn<String> addressOverride = GeneratedColumn<String>(
      'address_override', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _showDateMeta =
      const VerificationMeta('showDate');
  @override
  late final GeneratedColumn<bool> showDate = GeneratedColumn<bool>(
      'show_date', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("show_date" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _showCountMeta =
      const VerificationMeta('showCount');
  @override
  late final GeneratedColumn<bool> showCount = GeneratedColumn<bool>(
      'show_count', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("show_count" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _showFilterSummaryMeta =
      const VerificationMeta('showFilterSummary');
  @override
  late final GeneratedColumn<bool> showFilterSummary = GeneratedColumn<bool>(
      'show_filter_summary', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("show_filter_summary" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _showBreederNumberMeta =
      const VerificationMeta('showBreederNumber');
  @override
  late final GeneratedColumn<bool> showBreederNumber = GeneratedColumn<bool>(
      'show_breeder_number', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("show_breeder_number" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _showDividerMeta =
      const VerificationMeta('showDivider');
  @override
  late final GeneratedColumn<bool> showDivider = GeneratedColumn<bool>(
      'show_divider', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("show_divider" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _footerTemplateMeta =
      const VerificationMeta('footerTemplate');
  @override
  late final GeneratedColumn<String> footerTemplate = GeneratedColumn<String>(
      'footer_template', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _showPageNumbersMeta =
      const VerificationMeta('showPageNumbers');
  @override
  late final GeneratedColumn<bool> showPageNumbers = GeneratedColumn<bool>(
      'show_page_numbers', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("show_page_numbers" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        isDefault,
        layout,
        logoHash,
        logoSize,
        titleTemplate,
        subtitleTemplate,
        showAddressBlock,
        addressOverride,
        showDate,
        showCount,
        showFilterSummary,
        showBreederNumber,
        showDivider,
        footerTemplate,
        showPageNumbers,
        created,
        updated
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pdf_header_profiles';
  @override
  VerificationContext validateIntegrity(
      Insertable<PdfHeaderProfileRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(_isDefaultMeta,
          isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta));
    }
    if (data.containsKey('layout')) {
      context.handle(_layoutMeta,
          layout.isAcceptableOrUnknown(data['layout']!, _layoutMeta));
    }
    if (data.containsKey('logo_hash')) {
      context.handle(_logoHashMeta,
          logoHash.isAcceptableOrUnknown(data['logo_hash']!, _logoHashMeta));
    }
    if (data.containsKey('logo_size')) {
      context.handle(_logoSizeMeta,
          logoSize.isAcceptableOrUnknown(data['logo_size']!, _logoSizeMeta));
    }
    if (data.containsKey('title_template')) {
      context.handle(
          _titleTemplateMeta,
          titleTemplate.isAcceptableOrUnknown(
              data['title_template']!, _titleTemplateMeta));
    }
    if (data.containsKey('subtitle_template')) {
      context.handle(
          _subtitleTemplateMeta,
          subtitleTemplate.isAcceptableOrUnknown(
              data['subtitle_template']!, _subtitleTemplateMeta));
    }
    if (data.containsKey('show_address_block')) {
      context.handle(
          _showAddressBlockMeta,
          showAddressBlock.isAcceptableOrUnknown(
              data['show_address_block']!, _showAddressBlockMeta));
    }
    if (data.containsKey('address_override')) {
      context.handle(
          _addressOverrideMeta,
          addressOverride.isAcceptableOrUnknown(
              data['address_override']!, _addressOverrideMeta));
    }
    if (data.containsKey('show_date')) {
      context.handle(_showDateMeta,
          showDate.isAcceptableOrUnknown(data['show_date']!, _showDateMeta));
    }
    if (data.containsKey('show_count')) {
      context.handle(_showCountMeta,
          showCount.isAcceptableOrUnknown(data['show_count']!, _showCountMeta));
    }
    if (data.containsKey('show_filter_summary')) {
      context.handle(
          _showFilterSummaryMeta,
          showFilterSummary.isAcceptableOrUnknown(
              data['show_filter_summary']!, _showFilterSummaryMeta));
    }
    if (data.containsKey('show_breeder_number')) {
      context.handle(
          _showBreederNumberMeta,
          showBreederNumber.isAcceptableOrUnknown(
              data['show_breeder_number']!, _showBreederNumberMeta));
    }
    if (data.containsKey('show_divider')) {
      context.handle(
          _showDividerMeta,
          showDivider.isAcceptableOrUnknown(
              data['show_divider']!, _showDividerMeta));
    }
    if (data.containsKey('footer_template')) {
      context.handle(
          _footerTemplateMeta,
          footerTemplate.isAcceptableOrUnknown(
              data['footer_template']!, _footerTemplateMeta));
    }
    if (data.containsKey('show_page_numbers')) {
      context.handle(
          _showPageNumbersMeta,
          showPageNumbers.isAcceptableOrUnknown(
              data['show_page_numbers']!, _showPageNumbersMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PdfHeaderProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PdfHeaderProfileRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      isDefault: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_default'])!,
      layout: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}layout'])!,
      logoHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}logo_hash']),
      logoSize: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}logo_size'])!,
      titleTemplate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title_template']),
      subtitleTemplate: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}subtitle_template']),
      showAddressBlock: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}show_address_block'])!,
      addressOverride: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}address_override']),
      showDate: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}show_date'])!,
      showCount: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}show_count'])!,
      showFilterSummary: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}show_filter_summary'])!,
      showBreederNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}show_breeder_number'])!,
      showDivider: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}show_divider'])!,
      footerTemplate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}footer_template']),
      showPageNumbers: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}show_page_numbers'])!,
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
    );
  }

  @override
  $PdfHeaderProfilesTable createAlias(String alias) {
    return $PdfHeaderProfilesTable(attachedDatabase, alias);
  }
}

class PdfHeaderProfileRow extends DataClass
    implements Insertable<PdfHeaderProfileRow> {
  final String id;
  final String name;
  final bool isDefault;
  final String layout;
  final String? logoHash;
  final String logoSize;
  final String? titleTemplate;
  final String? subtitleTemplate;
  final bool showAddressBlock;
  final String? addressOverride;
  final bool showDate;
  final bool showCount;
  final bool showFilterSummary;
  final bool showBreederNumber;
  final bool showDivider;
  final String? footerTemplate;
  final bool showPageNumbers;
  final DateTime? created;
  final DateTime? updated;
  const PdfHeaderProfileRow(
      {required this.id,
      required this.name,
      required this.isDefault,
      required this.layout,
      this.logoHash,
      required this.logoSize,
      this.titleTemplate,
      this.subtitleTemplate,
      required this.showAddressBlock,
      this.addressOverride,
      required this.showDate,
      required this.showCount,
      required this.showFilterSummary,
      required this.showBreederNumber,
      required this.showDivider,
      this.footerTemplate,
      required this.showPageNumbers,
      this.created,
      this.updated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['is_default'] = Variable<bool>(isDefault);
    map['layout'] = Variable<String>(layout);
    if (!nullToAbsent || logoHash != null) {
      map['logo_hash'] = Variable<String>(logoHash);
    }
    map['logo_size'] = Variable<String>(logoSize);
    if (!nullToAbsent || titleTemplate != null) {
      map['title_template'] = Variable<String>(titleTemplate);
    }
    if (!nullToAbsent || subtitleTemplate != null) {
      map['subtitle_template'] = Variable<String>(subtitleTemplate);
    }
    map['show_address_block'] = Variable<bool>(showAddressBlock);
    if (!nullToAbsent || addressOverride != null) {
      map['address_override'] = Variable<String>(addressOverride);
    }
    map['show_date'] = Variable<bool>(showDate);
    map['show_count'] = Variable<bool>(showCount);
    map['show_filter_summary'] = Variable<bool>(showFilterSummary);
    map['show_breeder_number'] = Variable<bool>(showBreederNumber);
    map['show_divider'] = Variable<bool>(showDivider);
    if (!nullToAbsent || footerTemplate != null) {
      map['footer_template'] = Variable<String>(footerTemplate);
    }
    map['show_page_numbers'] = Variable<bool>(showPageNumbers);
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    return map;
  }

  PdfHeaderProfilesCompanion toCompanion(bool nullToAbsent) {
    return PdfHeaderProfilesCompanion(
      id: Value(id),
      name: Value(name),
      isDefault: Value(isDefault),
      layout: Value(layout),
      logoHash: logoHash == null && nullToAbsent
          ? const Value.absent()
          : Value(logoHash),
      logoSize: Value(logoSize),
      titleTemplate: titleTemplate == null && nullToAbsent
          ? const Value.absent()
          : Value(titleTemplate),
      subtitleTemplate: subtitleTemplate == null && nullToAbsent
          ? const Value.absent()
          : Value(subtitleTemplate),
      showAddressBlock: Value(showAddressBlock),
      addressOverride: addressOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(addressOverride),
      showDate: Value(showDate),
      showCount: Value(showCount),
      showFilterSummary: Value(showFilterSummary),
      showBreederNumber: Value(showBreederNumber),
      showDivider: Value(showDivider),
      footerTemplate: footerTemplate == null && nullToAbsent
          ? const Value.absent()
          : Value(footerTemplate),
      showPageNumbers: Value(showPageNumbers),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
    );
  }

  factory PdfHeaderProfileRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PdfHeaderProfileRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      layout: serializer.fromJson<String>(json['layout']),
      logoHash: serializer.fromJson<String?>(json['logoHash']),
      logoSize: serializer.fromJson<String>(json['logoSize']),
      titleTemplate: serializer.fromJson<String?>(json['titleTemplate']),
      subtitleTemplate: serializer.fromJson<String?>(json['subtitleTemplate']),
      showAddressBlock: serializer.fromJson<bool>(json['showAddressBlock']),
      addressOverride: serializer.fromJson<String?>(json['addressOverride']),
      showDate: serializer.fromJson<bool>(json['showDate']),
      showCount: serializer.fromJson<bool>(json['showCount']),
      showFilterSummary: serializer.fromJson<bool>(json['showFilterSummary']),
      showBreederNumber: serializer.fromJson<bool>(json['showBreederNumber']),
      showDivider: serializer.fromJson<bool>(json['showDivider']),
      footerTemplate: serializer.fromJson<String?>(json['footerTemplate']),
      showPageNumbers: serializer.fromJson<bool>(json['showPageNumbers']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'isDefault': serializer.toJson<bool>(isDefault),
      'layout': serializer.toJson<String>(layout),
      'logoHash': serializer.toJson<String?>(logoHash),
      'logoSize': serializer.toJson<String>(logoSize),
      'titleTemplate': serializer.toJson<String?>(titleTemplate),
      'subtitleTemplate': serializer.toJson<String?>(subtitleTemplate),
      'showAddressBlock': serializer.toJson<bool>(showAddressBlock),
      'addressOverride': serializer.toJson<String?>(addressOverride),
      'showDate': serializer.toJson<bool>(showDate),
      'showCount': serializer.toJson<bool>(showCount),
      'showFilterSummary': serializer.toJson<bool>(showFilterSummary),
      'showBreederNumber': serializer.toJson<bool>(showBreederNumber),
      'showDivider': serializer.toJson<bool>(showDivider),
      'footerTemplate': serializer.toJson<String?>(footerTemplate),
      'showPageNumbers': serializer.toJson<bool>(showPageNumbers),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
    };
  }

  PdfHeaderProfileRow copyWith(
          {String? id,
          String? name,
          bool? isDefault,
          String? layout,
          Value<String?> logoHash = const Value.absent(),
          String? logoSize,
          Value<String?> titleTemplate = const Value.absent(),
          Value<String?> subtitleTemplate = const Value.absent(),
          bool? showAddressBlock,
          Value<String?> addressOverride = const Value.absent(),
          bool? showDate,
          bool? showCount,
          bool? showFilterSummary,
          bool? showBreederNumber,
          bool? showDivider,
          Value<String?> footerTemplate = const Value.absent(),
          bool? showPageNumbers,
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent()}) =>
      PdfHeaderProfileRow(
        id: id ?? this.id,
        name: name ?? this.name,
        isDefault: isDefault ?? this.isDefault,
        layout: layout ?? this.layout,
        logoHash: logoHash.present ? logoHash.value : this.logoHash,
        logoSize: logoSize ?? this.logoSize,
        titleTemplate:
            titleTemplate.present ? titleTemplate.value : this.titleTemplate,
        subtitleTemplate: subtitleTemplate.present
            ? subtitleTemplate.value
            : this.subtitleTemplate,
        showAddressBlock: showAddressBlock ?? this.showAddressBlock,
        addressOverride: addressOverride.present
            ? addressOverride.value
            : this.addressOverride,
        showDate: showDate ?? this.showDate,
        showCount: showCount ?? this.showCount,
        showFilterSummary: showFilterSummary ?? this.showFilterSummary,
        showBreederNumber: showBreederNumber ?? this.showBreederNumber,
        showDivider: showDivider ?? this.showDivider,
        footerTemplate:
            footerTemplate.present ? footerTemplate.value : this.footerTemplate,
        showPageNumbers: showPageNumbers ?? this.showPageNumbers,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
      );
  PdfHeaderProfileRow copyWithCompanion(PdfHeaderProfilesCompanion data) {
    return PdfHeaderProfileRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      layout: data.layout.present ? data.layout.value : this.layout,
      logoHash: data.logoHash.present ? data.logoHash.value : this.logoHash,
      logoSize: data.logoSize.present ? data.logoSize.value : this.logoSize,
      titleTemplate: data.titleTemplate.present
          ? data.titleTemplate.value
          : this.titleTemplate,
      subtitleTemplate: data.subtitleTemplate.present
          ? data.subtitleTemplate.value
          : this.subtitleTemplate,
      showAddressBlock: data.showAddressBlock.present
          ? data.showAddressBlock.value
          : this.showAddressBlock,
      addressOverride: data.addressOverride.present
          ? data.addressOverride.value
          : this.addressOverride,
      showDate: data.showDate.present ? data.showDate.value : this.showDate,
      showCount: data.showCount.present ? data.showCount.value : this.showCount,
      showFilterSummary: data.showFilterSummary.present
          ? data.showFilterSummary.value
          : this.showFilterSummary,
      showBreederNumber: data.showBreederNumber.present
          ? data.showBreederNumber.value
          : this.showBreederNumber,
      showDivider:
          data.showDivider.present ? data.showDivider.value : this.showDivider,
      footerTemplate: data.footerTemplate.present
          ? data.footerTemplate.value
          : this.footerTemplate,
      showPageNumbers: data.showPageNumbers.present
          ? data.showPageNumbers.value
          : this.showPageNumbers,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PdfHeaderProfileRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isDefault: $isDefault, ')
          ..write('layout: $layout, ')
          ..write('logoHash: $logoHash, ')
          ..write('logoSize: $logoSize, ')
          ..write('titleTemplate: $titleTemplate, ')
          ..write('subtitleTemplate: $subtitleTemplate, ')
          ..write('showAddressBlock: $showAddressBlock, ')
          ..write('addressOverride: $addressOverride, ')
          ..write('showDate: $showDate, ')
          ..write('showCount: $showCount, ')
          ..write('showFilterSummary: $showFilterSummary, ')
          ..write('showBreederNumber: $showBreederNumber, ')
          ..write('showDivider: $showDivider, ')
          ..write('footerTemplate: $footerTemplate, ')
          ..write('showPageNumbers: $showPageNumbers, ')
          ..write('created: $created, ')
          ..write('updated: $updated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      isDefault,
      layout,
      logoHash,
      logoSize,
      titleTemplate,
      subtitleTemplate,
      showAddressBlock,
      addressOverride,
      showDate,
      showCount,
      showFilterSummary,
      showBreederNumber,
      showDivider,
      footerTemplate,
      showPageNumbers,
      created,
      updated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PdfHeaderProfileRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.isDefault == this.isDefault &&
          other.layout == this.layout &&
          other.logoHash == this.logoHash &&
          other.logoSize == this.logoSize &&
          other.titleTemplate == this.titleTemplate &&
          other.subtitleTemplate == this.subtitleTemplate &&
          other.showAddressBlock == this.showAddressBlock &&
          other.addressOverride == this.addressOverride &&
          other.showDate == this.showDate &&
          other.showCount == this.showCount &&
          other.showFilterSummary == this.showFilterSummary &&
          other.showBreederNumber == this.showBreederNumber &&
          other.showDivider == this.showDivider &&
          other.footerTemplate == this.footerTemplate &&
          other.showPageNumbers == this.showPageNumbers &&
          other.created == this.created &&
          other.updated == this.updated);
}

class PdfHeaderProfilesCompanion extends UpdateCompanion<PdfHeaderProfileRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<bool> isDefault;
  final Value<String> layout;
  final Value<String?> logoHash;
  final Value<String> logoSize;
  final Value<String?> titleTemplate;
  final Value<String?> subtitleTemplate;
  final Value<bool> showAddressBlock;
  final Value<String?> addressOverride;
  final Value<bool> showDate;
  final Value<bool> showCount;
  final Value<bool> showFilterSummary;
  final Value<bool> showBreederNumber;
  final Value<bool> showDivider;
  final Value<String?> footerTemplate;
  final Value<bool> showPageNumbers;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<int> rowid;
  const PdfHeaderProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.layout = const Value.absent(),
    this.logoHash = const Value.absent(),
    this.logoSize = const Value.absent(),
    this.titleTemplate = const Value.absent(),
    this.subtitleTemplate = const Value.absent(),
    this.showAddressBlock = const Value.absent(),
    this.addressOverride = const Value.absent(),
    this.showDate = const Value.absent(),
    this.showCount = const Value.absent(),
    this.showFilterSummary = const Value.absent(),
    this.showBreederNumber = const Value.absent(),
    this.showDivider = const Value.absent(),
    this.footerTemplate = const Value.absent(),
    this.showPageNumbers = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PdfHeaderProfilesCompanion.insert({
    required String id,
    required String name,
    this.isDefault = const Value.absent(),
    this.layout = const Value.absent(),
    this.logoHash = const Value.absent(),
    this.logoSize = const Value.absent(),
    this.titleTemplate = const Value.absent(),
    this.subtitleTemplate = const Value.absent(),
    this.showAddressBlock = const Value.absent(),
    this.addressOverride = const Value.absent(),
    this.showDate = const Value.absent(),
    this.showCount = const Value.absent(),
    this.showFilterSummary = const Value.absent(),
    this.showBreederNumber = const Value.absent(),
    this.showDivider = const Value.absent(),
    this.footerTemplate = const Value.absent(),
    this.showPageNumbers = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<PdfHeaderProfileRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<bool>? isDefault,
    Expression<String>? layout,
    Expression<String>? logoHash,
    Expression<String>? logoSize,
    Expression<String>? titleTemplate,
    Expression<String>? subtitleTemplate,
    Expression<bool>? showAddressBlock,
    Expression<String>? addressOverride,
    Expression<bool>? showDate,
    Expression<bool>? showCount,
    Expression<bool>? showFilterSummary,
    Expression<bool>? showBreederNumber,
    Expression<bool>? showDivider,
    Expression<String>? footerTemplate,
    Expression<bool>? showPageNumbers,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isDefault != null) 'is_default': isDefault,
      if (layout != null) 'layout': layout,
      if (logoHash != null) 'logo_hash': logoHash,
      if (logoSize != null) 'logo_size': logoSize,
      if (titleTemplate != null) 'title_template': titleTemplate,
      if (subtitleTemplate != null) 'subtitle_template': subtitleTemplate,
      if (showAddressBlock != null) 'show_address_block': showAddressBlock,
      if (addressOverride != null) 'address_override': addressOverride,
      if (showDate != null) 'show_date': showDate,
      if (showCount != null) 'show_count': showCount,
      if (showFilterSummary != null) 'show_filter_summary': showFilterSummary,
      if (showBreederNumber != null) 'show_breeder_number': showBreederNumber,
      if (showDivider != null) 'show_divider': showDivider,
      if (footerTemplate != null) 'footer_template': footerTemplate,
      if (showPageNumbers != null) 'show_page_numbers': showPageNumbers,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PdfHeaderProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<bool>? isDefault,
      Value<String>? layout,
      Value<String?>? logoHash,
      Value<String>? logoSize,
      Value<String?>? titleTemplate,
      Value<String?>? subtitleTemplate,
      Value<bool>? showAddressBlock,
      Value<String?>? addressOverride,
      Value<bool>? showDate,
      Value<bool>? showCount,
      Value<bool>? showFilterSummary,
      Value<bool>? showBreederNumber,
      Value<bool>? showDivider,
      Value<String?>? footerTemplate,
      Value<bool>? showPageNumbers,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<int>? rowid}) {
    return PdfHeaderProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isDefault: isDefault ?? this.isDefault,
      layout: layout ?? this.layout,
      logoHash: logoHash ?? this.logoHash,
      logoSize: logoSize ?? this.logoSize,
      titleTemplate: titleTemplate ?? this.titleTemplate,
      subtitleTemplate: subtitleTemplate ?? this.subtitleTemplate,
      showAddressBlock: showAddressBlock ?? this.showAddressBlock,
      addressOverride: addressOverride ?? this.addressOverride,
      showDate: showDate ?? this.showDate,
      showCount: showCount ?? this.showCount,
      showFilterSummary: showFilterSummary ?? this.showFilterSummary,
      showBreederNumber: showBreederNumber ?? this.showBreederNumber,
      showDivider: showDivider ?? this.showDivider,
      footerTemplate: footerTemplate ?? this.footerTemplate,
      showPageNumbers: showPageNumbers ?? this.showPageNumbers,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (layout.present) {
      map['layout'] = Variable<String>(layout.value);
    }
    if (logoHash.present) {
      map['logo_hash'] = Variable<String>(logoHash.value);
    }
    if (logoSize.present) {
      map['logo_size'] = Variable<String>(logoSize.value);
    }
    if (titleTemplate.present) {
      map['title_template'] = Variable<String>(titleTemplate.value);
    }
    if (subtitleTemplate.present) {
      map['subtitle_template'] = Variable<String>(subtitleTemplate.value);
    }
    if (showAddressBlock.present) {
      map['show_address_block'] = Variable<bool>(showAddressBlock.value);
    }
    if (addressOverride.present) {
      map['address_override'] = Variable<String>(addressOverride.value);
    }
    if (showDate.present) {
      map['show_date'] = Variable<bool>(showDate.value);
    }
    if (showCount.present) {
      map['show_count'] = Variable<bool>(showCount.value);
    }
    if (showFilterSummary.present) {
      map['show_filter_summary'] = Variable<bool>(showFilterSummary.value);
    }
    if (showBreederNumber.present) {
      map['show_breeder_number'] = Variable<bool>(showBreederNumber.value);
    }
    if (showDivider.present) {
      map['show_divider'] = Variable<bool>(showDivider.value);
    }
    if (footerTemplate.present) {
      map['footer_template'] = Variable<String>(footerTemplate.value);
    }
    if (showPageNumbers.present) {
      map['show_page_numbers'] = Variable<bool>(showPageNumbers.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PdfHeaderProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isDefault: $isDefault, ')
          ..write('layout: $layout, ')
          ..write('logoHash: $logoHash, ')
          ..write('logoSize: $logoSize, ')
          ..write('titleTemplate: $titleTemplate, ')
          ..write('subtitleTemplate: $subtitleTemplate, ')
          ..write('showAddressBlock: $showAddressBlock, ')
          ..write('addressOverride: $addressOverride, ')
          ..write('showDate: $showDate, ')
          ..write('showCount: $showCount, ')
          ..write('showFilterSummary: $showFilterSummary, ')
          ..write('showBreederNumber: $showBreederNumber, ')
          ..write('showDivider: $showDivider, ')
          ..write('footerTemplate: $footerTemplate, ')
          ..write('showPageNumbers: $showPageNumbers, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthRecordsTable extends HealthRecords
    with TableInfo<$HealthRecordsTable, HealthRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _birdMeta = const VerificationMeta('bird');
  @override
  late final GeneratedColumn<String> bird = GeneratedColumn<String>(
      'bird', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<String> dose = GeneratedColumn<String>(
      'dose', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _weightGramsMeta =
      const VerificationMeta('weightGrams');
  @override
  late final GeneratedColumn<double> weightGrams = GeneratedColumn<double>(
      'weight_grams', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _endsAtMeta = const VerificationMeta('endsAt');
  @override
  late final GeneratedColumn<DateTime> endsAt = GeneratedColumn<DateTime>(
      'ends_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdMeta =
      const VerificationMeta('created');
  @override
  late final GeneratedColumn<DateTime> created = GeneratedColumn<DateTime>(
      'created', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedMeta =
      const VerificationMeta('updated');
  @override
  late final GeneratedColumn<DateTime> updated = GeneratedColumn<DateTime>(
      'updated', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _workspaceIdMeta =
      const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
      'workspace_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deletedMeta =
      const VerificationMeta('deleted');
  @override
  late final GeneratedColumn<DateTime> deleted = GeneratedColumn<DateTime>(
      'deleted', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        bird,
        kind,
        date,
        name,
        dose,
        weightGrams,
        endsAt,
        notes,
        created,
        updated,
        workspaceId,
        deleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_records';
  @override
  VerificationContext validateIntegrity(Insertable<HealthRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('bird')) {
      context.handle(
          _birdMeta, bird.isAcceptableOrUnknown(data['bird']!, _birdMeta));
    } else if (isInserting) {
      context.missing(_birdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('dose')) {
      context.handle(
          _doseMeta, dose.isAcceptableOrUnknown(data['dose']!, _doseMeta));
    }
    if (data.containsKey('weight_grams')) {
      context.handle(
          _weightGramsMeta,
          weightGrams.isAcceptableOrUnknown(
              data['weight_grams']!, _weightGramsMeta));
    }
    if (data.containsKey('ends_at')) {
      context.handle(_endsAtMeta,
          endsAt.isAcceptableOrUnknown(data['ends_at']!, _endsAtMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created')) {
      context.handle(_createdMeta,
          created.isAcceptableOrUnknown(data['created']!, _createdMeta));
    }
    if (data.containsKey('updated')) {
      context.handle(_updatedMeta,
          updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(
          _workspaceIdMeta,
          workspaceId.isAcceptableOrUnknown(
              data['workspace_id']!, _workspaceIdMeta));
    }
    if (data.containsKey('deleted')) {
      context.handle(_deletedMeta,
          deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      bird: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bird'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      dose: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dose']),
      weightGrams: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight_grams']),
      endsAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}ends_at']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      created: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created']),
      updated: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated']),
      workspaceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workspace_id']),
      deleted: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted']),
    );
  }

  @override
  $HealthRecordsTable createAlias(String alias) {
    return $HealthRecordsTable(attachedDatabase, alias);
  }
}

class HealthRecord extends DataClass implements Insertable<HealthRecord> {
  final String id;
  final String bird;
  final String kind;
  final DateTime date;
  final String? name;
  final String? dose;
  final double? weightGrams;
  final DateTime? endsAt;
  final String? notes;
  final DateTime? created;
  final DateTime? updated;
  final String? workspaceId;
  final DateTime? deleted;
  const HealthRecord(
      {required this.id,
      required this.bird,
      required this.kind,
      required this.date,
      this.name,
      this.dose,
      this.weightGrams,
      this.endsAt,
      this.notes,
      this.created,
      this.updated,
      this.workspaceId,
      this.deleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['bird'] = Variable<String>(bird);
    map['kind'] = Variable<String>(kind);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || dose != null) {
      map['dose'] = Variable<String>(dose);
    }
    if (!nullToAbsent || weightGrams != null) {
      map['weight_grams'] = Variable<double>(weightGrams);
    }
    if (!nullToAbsent || endsAt != null) {
      map['ends_at'] = Variable<DateTime>(endsAt);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || created != null) {
      map['created'] = Variable<DateTime>(created);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<DateTime>(updated);
    }
    if (!nullToAbsent || workspaceId != null) {
      map['workspace_id'] = Variable<String>(workspaceId);
    }
    if (!nullToAbsent || deleted != null) {
      map['deleted'] = Variable<DateTime>(deleted);
    }
    return map;
  }

  HealthRecordsCompanion toCompanion(bool nullToAbsent) {
    return HealthRecordsCompanion(
      id: Value(id),
      bird: Value(bird),
      kind: Value(kind),
      date: Value(date),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      dose: dose == null && nullToAbsent ? const Value.absent() : Value(dose),
      weightGrams: weightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(weightGrams),
      endsAt:
          endsAt == null && nullToAbsent ? const Value.absent() : Value(endsAt),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      created: created == null && nullToAbsent
          ? const Value.absent()
          : Value(created),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
      workspaceId: workspaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(workspaceId),
      deleted: deleted == null && nullToAbsent
          ? const Value.absent()
          : Value(deleted),
    );
  }

  factory HealthRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthRecord(
      id: serializer.fromJson<String>(json['id']),
      bird: serializer.fromJson<String>(json['bird']),
      kind: serializer.fromJson<String>(json['kind']),
      date: serializer.fromJson<DateTime>(json['date']),
      name: serializer.fromJson<String?>(json['name']),
      dose: serializer.fromJson<String?>(json['dose']),
      weightGrams: serializer.fromJson<double?>(json['weightGrams']),
      endsAt: serializer.fromJson<DateTime?>(json['endsAt']),
      notes: serializer.fromJson<String?>(json['notes']),
      created: serializer.fromJson<DateTime?>(json['created']),
      updated: serializer.fromJson<DateTime?>(json['updated']),
      workspaceId: serializer.fromJson<String?>(json['workspaceId']),
      deleted: serializer.fromJson<DateTime?>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'bird': serializer.toJson<String>(bird),
      'kind': serializer.toJson<String>(kind),
      'date': serializer.toJson<DateTime>(date),
      'name': serializer.toJson<String?>(name),
      'dose': serializer.toJson<String?>(dose),
      'weightGrams': serializer.toJson<double?>(weightGrams),
      'endsAt': serializer.toJson<DateTime?>(endsAt),
      'notes': serializer.toJson<String?>(notes),
      'created': serializer.toJson<DateTime?>(created),
      'updated': serializer.toJson<DateTime?>(updated),
      'workspaceId': serializer.toJson<String?>(workspaceId),
      'deleted': serializer.toJson<DateTime?>(deleted),
    };
  }

  HealthRecord copyWith(
          {String? id,
          String? bird,
          String? kind,
          DateTime? date,
          Value<String?> name = const Value.absent(),
          Value<String?> dose = const Value.absent(),
          Value<double?> weightGrams = const Value.absent(),
          Value<DateTime?> endsAt = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<DateTime?> created = const Value.absent(),
          Value<DateTime?> updated = const Value.absent(),
          Value<String?> workspaceId = const Value.absent(),
          Value<DateTime?> deleted = const Value.absent()}) =>
      HealthRecord(
        id: id ?? this.id,
        bird: bird ?? this.bird,
        kind: kind ?? this.kind,
        date: date ?? this.date,
        name: name.present ? name.value : this.name,
        dose: dose.present ? dose.value : this.dose,
        weightGrams: weightGrams.present ? weightGrams.value : this.weightGrams,
        endsAt: endsAt.present ? endsAt.value : this.endsAt,
        notes: notes.present ? notes.value : this.notes,
        created: created.present ? created.value : this.created,
        updated: updated.present ? updated.value : this.updated,
        workspaceId: workspaceId.present ? workspaceId.value : this.workspaceId,
        deleted: deleted.present ? deleted.value : this.deleted,
      );
  HealthRecord copyWithCompanion(HealthRecordsCompanion data) {
    return HealthRecord(
      id: data.id.present ? data.id.value : this.id,
      bird: data.bird.present ? data.bird.value : this.bird,
      kind: data.kind.present ? data.kind.value : this.kind,
      date: data.date.present ? data.date.value : this.date,
      name: data.name.present ? data.name.value : this.name,
      dose: data.dose.present ? data.dose.value : this.dose,
      weightGrams:
          data.weightGrams.present ? data.weightGrams.value : this.weightGrams,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      created: data.created.present ? data.created.value : this.created,
      updated: data.updated.present ? data.updated.value : this.updated,
      workspaceId:
          data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthRecord(')
          ..write('id: $id, ')
          ..write('bird: $bird, ')
          ..write('kind: $kind, ')
          ..write('date: $date, ')
          ..write('name: $name, ')
          ..write('dose: $dose, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('endsAt: $endsAt, ')
          ..write('notes: $notes, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, bird, kind, date, name, dose, weightGrams,
      endsAt, notes, created, updated, workspaceId, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthRecord &&
          other.id == this.id &&
          other.bird == this.bird &&
          other.kind == this.kind &&
          other.date == this.date &&
          other.name == this.name &&
          other.dose == this.dose &&
          other.weightGrams == this.weightGrams &&
          other.endsAt == this.endsAt &&
          other.notes == this.notes &&
          other.created == this.created &&
          other.updated == this.updated &&
          other.workspaceId == this.workspaceId &&
          other.deleted == this.deleted);
}

class HealthRecordsCompanion extends UpdateCompanion<HealthRecord> {
  final Value<String> id;
  final Value<String> bird;
  final Value<String> kind;
  final Value<DateTime> date;
  final Value<String?> name;
  final Value<String?> dose;
  final Value<double?> weightGrams;
  final Value<DateTime?> endsAt;
  final Value<String?> notes;
  final Value<DateTime?> created;
  final Value<DateTime?> updated;
  final Value<String?> workspaceId;
  final Value<DateTime?> deleted;
  final Value<int> rowid;
  const HealthRecordsCompanion({
    this.id = const Value.absent(),
    this.bird = const Value.absent(),
    this.kind = const Value.absent(),
    this.date = const Value.absent(),
    this.name = const Value.absent(),
    this.dose = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthRecordsCompanion.insert({
    required String id,
    required String bird,
    required String kind,
    required DateTime date,
    this.name = const Value.absent(),
    this.dose = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.created = const Value.absent(),
    this.updated = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        bird = Value(bird),
        kind = Value(kind),
        date = Value(date);
  static Insertable<HealthRecord> custom({
    Expression<String>? id,
    Expression<String>? bird,
    Expression<String>? kind,
    Expression<DateTime>? date,
    Expression<String>? name,
    Expression<String>? dose,
    Expression<double>? weightGrams,
    Expression<DateTime>? endsAt,
    Expression<String>? notes,
    Expression<DateTime>? created,
    Expression<DateTime>? updated,
    Expression<String>? workspaceId,
    Expression<DateTime>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bird != null) 'bird': bird,
      if (kind != null) 'kind': kind,
      if (date != null) 'date': date,
      if (name != null) 'name': name,
      if (dose != null) 'dose': dose,
      if (weightGrams != null) 'weight_grams': weightGrams,
      if (endsAt != null) 'ends_at': endsAt,
      if (notes != null) 'notes': notes,
      if (created != null) 'created': created,
      if (updated != null) 'updated': updated,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthRecordsCompanion copyWith(
      {Value<String>? id,
      Value<String>? bird,
      Value<String>? kind,
      Value<DateTime>? date,
      Value<String?>? name,
      Value<String?>? dose,
      Value<double?>? weightGrams,
      Value<DateTime?>? endsAt,
      Value<String?>? notes,
      Value<DateTime?>? created,
      Value<DateTime?>? updated,
      Value<String?>? workspaceId,
      Value<DateTime?>? deleted,
      Value<int>? rowid}) {
    return HealthRecordsCompanion(
      id: id ?? this.id,
      bird: bird ?? this.bird,
      kind: kind ?? this.kind,
      date: date ?? this.date,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      weightGrams: weightGrams ?? this.weightGrams,
      endsAt: endsAt ?? this.endsAt,
      notes: notes ?? this.notes,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      workspaceId: workspaceId ?? this.workspaceId,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (bird.present) {
      map['bird'] = Variable<String>(bird.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dose.present) {
      map['dose'] = Variable<String>(dose.value);
    }
    if (weightGrams.present) {
      map['weight_grams'] = Variable<double>(weightGrams.value);
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<DateTime>(endsAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (created.present) {
      map['created'] = Variable<DateTime>(created.value);
    }
    if (updated.present) {
      map['updated'] = Variable<DateTime>(updated.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<DateTime>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthRecordsCompanion(')
          ..write('id: $id, ')
          ..write('bird: $bird, ')
          ..write('kind: $kind, ')
          ..write('date: $date, ')
          ..write('name: $name, ')
          ..write('dose: $dose, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('endsAt: $endsAt, ')
          ..write('notes: $notes, ')
          ..write('created: $created, ')
          ..write('updated: $updated, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkspacesTable extends Workspaces
    with TableInfo<$WorkspacesTable, Workspace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkspacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workspaces';
  @override
  VerificationContext validateIntegrity(Insertable<Workspace> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Workspace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Workspace(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
    );
  }

  @override
  $WorkspacesTable createAlias(String alias) {
    return $WorkspacesTable(attachedDatabase, alias);
  }
}

class Workspace extends DataClass implements Insertable<Workspace> {
  final String id;
  const Workspace({required this.id});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    return map;
  }

  WorkspacesCompanion toCompanion(bool nullToAbsent) {
    return WorkspacesCompanion(
      id: Value(id),
    );
  }

  factory Workspace.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Workspace(
      id: serializer.fromJson<String>(json['id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
    };
  }

  Workspace copyWith({String? id}) => Workspace(
        id: id ?? this.id,
      );
  Workspace copyWithCompanion(WorkspacesCompanion data) {
    return Workspace(
      id: data.id.present ? data.id.value : this.id,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Workspace(')
          ..write('id: $id')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => id.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Workspace && other.id == this.id);
}

class WorkspacesCompanion extends UpdateCompanion<Workspace> {
  final Value<String> id;
  final Value<int> rowid;
  const WorkspacesCompanion({
    this.id = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkspacesCompanion.insert({
    required String id,
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<Workspace> custom({
    Expression<String>? id,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkspacesCompanion copyWith({Value<String>? id, Value<int>? rowid}) {
    return WorkspacesCompanion(
      id: id ?? this.id,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkspacesCompanion(')
          ..write('id: $id, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BirdsTable birds = $BirdsTable(this);
  late final $BreedingPairsTable breedingPairs = $BreedingPairsTable(this);
  late final $BroodsTable broods = $BroodsTable(this);
  late final $EggsTable eggs = $EggsTable(this);
  late final $BirdImagesTable birdImages = $BirdImagesTable(this);
  late final $ContactsTable contacts = $ContactsTable(this);
  late final $FinancesTable finances = $FinancesTable(this);
  late final $FinanceCategoriesTable financeCategories =
      $FinanceCategoriesTable(this);
  late final $SpeciesTableTable speciesTable = $SpeciesTableTable(this);
  late final $CagesTable cages = $CagesTable(this);
  late final $BirdColorsTable birdColors = $BirdColorsTable(this);
  late final $PdfHeaderProfilesTable pdfHeaderProfiles =
      $PdfHeaderProfilesTable(this);
  late final $HealthRecordsTable healthRecords = $HealthRecordsTable(this);
  late final $WorkspacesTable workspaces = $WorkspacesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        birds,
        breedingPairs,
        broods,
        eggs,
        birdImages,
        contacts,
        finances,
        financeCategories,
        speciesTable,
        cages,
        birdColors,
        pdfHeaderProfiles,
        healthRecords,
        workspaces
      ];
}

typedef $$BirdsTableCreateCompanionBuilder = BirdsCompanion Function({
  required String id,
  Value<String?> ringnumber,
  Value<String?> species,
  Value<String?> color,
  Value<String> sex,
  Value<String?> father,
  Value<String?> mother,
  Value<String?> cage,
  Value<String?> brood,
  Value<DateTime?> laidAt,
  Value<DateTime?> hatchedAt,
  Value<DateTime?> fledgedAt,
  Value<DateTime?> bornAt,
  Value<DateTime?> diedAt,
  Value<String?> deathCause,
  Value<String> saleStatus,
  Value<DateTime?> listedAt,
  Value<DateTime?> soldAt,
  Value<double?> askingPrice,
  Value<double?> finalPrice,
  Value<DateTime?> boughtAt,
  Value<double?> boughtPrice,
  Value<String?> notes,
  Value<String?> boughtFrom,
  Value<String?> soldTo,
  Value<String?> owner,
  Value<String?> breeder,
  Value<bool?> unknownLifecycle,
  Value<String?> originBirdId,
  Value<String?> originWorkspaceId,
  Value<String?> originBreeder,
  Value<bool> isExternal,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$BirdsTableUpdateCompanionBuilder = BirdsCompanion Function({
  Value<String> id,
  Value<String?> ringnumber,
  Value<String?> species,
  Value<String?> color,
  Value<String> sex,
  Value<String?> father,
  Value<String?> mother,
  Value<String?> cage,
  Value<String?> brood,
  Value<DateTime?> laidAt,
  Value<DateTime?> hatchedAt,
  Value<DateTime?> fledgedAt,
  Value<DateTime?> bornAt,
  Value<DateTime?> diedAt,
  Value<String?> deathCause,
  Value<String> saleStatus,
  Value<DateTime?> listedAt,
  Value<DateTime?> soldAt,
  Value<double?> askingPrice,
  Value<double?> finalPrice,
  Value<DateTime?> boughtAt,
  Value<double?> boughtPrice,
  Value<String?> notes,
  Value<String?> boughtFrom,
  Value<String?> soldTo,
  Value<String?> owner,
  Value<String?> breeder,
  Value<bool?> unknownLifecycle,
  Value<String?> originBirdId,
  Value<String?> originWorkspaceId,
  Value<String?> originBreeder,
  Value<bool> isExternal,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$BirdsTableFilterComposer extends Composer<_$AppDatabase, $BirdsTable> {
  $$BirdsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ringnumber => $composableBuilder(
      column: $table.ringnumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get species => $composableBuilder(
      column: $table.species, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sex => $composableBuilder(
      column: $table.sex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get father => $composableBuilder(
      column: $table.father, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mother => $composableBuilder(
      column: $table.mother, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cage => $composableBuilder(
      column: $table.cage, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get brood => $composableBuilder(
      column: $table.brood, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get laidAt => $composableBuilder(
      column: $table.laidAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get hatchedAt => $composableBuilder(
      column: $table.hatchedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fledgedAt => $composableBuilder(
      column: $table.fledgedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get bornAt => $composableBuilder(
      column: $table.bornAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get diedAt => $composableBuilder(
      column: $table.diedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deathCause => $composableBuilder(
      column: $table.deathCause, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get saleStatus => $composableBuilder(
      column: $table.saleStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get listedAt => $composableBuilder(
      column: $table.listedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get soldAt => $composableBuilder(
      column: $table.soldAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get askingPrice => $composableBuilder(
      column: $table.askingPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get finalPrice => $composableBuilder(
      column: $table.finalPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get boughtAt => $composableBuilder(
      column: $table.boughtAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get boughtPrice => $composableBuilder(
      column: $table.boughtPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get boughtFrom => $composableBuilder(
      column: $table.boughtFrom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get soldTo => $composableBuilder(
      column: $table.soldTo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get owner => $composableBuilder(
      column: $table.owner, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get breeder => $composableBuilder(
      column: $table.breeder, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get unknownLifecycle => $composableBuilder(
      column: $table.unknownLifecycle,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get originBirdId => $composableBuilder(
      column: $table.originBirdId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get originWorkspaceId => $composableBuilder(
      column: $table.originWorkspaceId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get originBreeder => $composableBuilder(
      column: $table.originBreeder, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isExternal => $composableBuilder(
      column: $table.isExternal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$BirdsTableOrderingComposer
    extends Composer<_$AppDatabase, $BirdsTable> {
  $$BirdsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ringnumber => $composableBuilder(
      column: $table.ringnumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get species => $composableBuilder(
      column: $table.species, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sex => $composableBuilder(
      column: $table.sex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get father => $composableBuilder(
      column: $table.father, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mother => $composableBuilder(
      column: $table.mother, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cage => $composableBuilder(
      column: $table.cage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get brood => $composableBuilder(
      column: $table.brood, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get laidAt => $composableBuilder(
      column: $table.laidAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get hatchedAt => $composableBuilder(
      column: $table.hatchedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fledgedAt => $composableBuilder(
      column: $table.fledgedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get bornAt => $composableBuilder(
      column: $table.bornAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get diedAt => $composableBuilder(
      column: $table.diedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deathCause => $composableBuilder(
      column: $table.deathCause, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get saleStatus => $composableBuilder(
      column: $table.saleStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get listedAt => $composableBuilder(
      column: $table.listedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get soldAt => $composableBuilder(
      column: $table.soldAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get askingPrice => $composableBuilder(
      column: $table.askingPrice, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get finalPrice => $composableBuilder(
      column: $table.finalPrice, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get boughtAt => $composableBuilder(
      column: $table.boughtAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get boughtPrice => $composableBuilder(
      column: $table.boughtPrice, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get boughtFrom => $composableBuilder(
      column: $table.boughtFrom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get soldTo => $composableBuilder(
      column: $table.soldTo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get owner => $composableBuilder(
      column: $table.owner, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get breeder => $composableBuilder(
      column: $table.breeder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get unknownLifecycle => $composableBuilder(
      column: $table.unknownLifecycle,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get originBirdId => $composableBuilder(
      column: $table.originBirdId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get originWorkspaceId => $composableBuilder(
      column: $table.originWorkspaceId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get originBreeder => $composableBuilder(
      column: $table.originBreeder,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isExternal => $composableBuilder(
      column: $table.isExternal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$BirdsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BirdsTable> {
  $$BirdsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ringnumber => $composableBuilder(
      column: $table.ringnumber, builder: (column) => column);

  GeneratedColumn<String> get species =>
      $composableBuilder(column: $table.species, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<String> get father =>
      $composableBuilder(column: $table.father, builder: (column) => column);

  GeneratedColumn<String> get mother =>
      $composableBuilder(column: $table.mother, builder: (column) => column);

  GeneratedColumn<String> get cage =>
      $composableBuilder(column: $table.cage, builder: (column) => column);

  GeneratedColumn<String> get brood =>
      $composableBuilder(column: $table.brood, builder: (column) => column);

  GeneratedColumn<DateTime> get laidAt =>
      $composableBuilder(column: $table.laidAt, builder: (column) => column);

  GeneratedColumn<DateTime> get hatchedAt =>
      $composableBuilder(column: $table.hatchedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get fledgedAt =>
      $composableBuilder(column: $table.fledgedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get bornAt =>
      $composableBuilder(column: $table.bornAt, builder: (column) => column);

  GeneratedColumn<DateTime> get diedAt =>
      $composableBuilder(column: $table.diedAt, builder: (column) => column);

  GeneratedColumn<String> get deathCause => $composableBuilder(
      column: $table.deathCause, builder: (column) => column);

  GeneratedColumn<String> get saleStatus => $composableBuilder(
      column: $table.saleStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get listedAt =>
      $composableBuilder(column: $table.listedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get soldAt =>
      $composableBuilder(column: $table.soldAt, builder: (column) => column);

  GeneratedColumn<double> get askingPrice => $composableBuilder(
      column: $table.askingPrice, builder: (column) => column);

  GeneratedColumn<double> get finalPrice => $composableBuilder(
      column: $table.finalPrice, builder: (column) => column);

  GeneratedColumn<DateTime> get boughtAt =>
      $composableBuilder(column: $table.boughtAt, builder: (column) => column);

  GeneratedColumn<double> get boughtPrice => $composableBuilder(
      column: $table.boughtPrice, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get boughtFrom => $composableBuilder(
      column: $table.boughtFrom, builder: (column) => column);

  GeneratedColumn<String> get soldTo =>
      $composableBuilder(column: $table.soldTo, builder: (column) => column);

  GeneratedColumn<String> get owner =>
      $composableBuilder(column: $table.owner, builder: (column) => column);

  GeneratedColumn<String> get breeder =>
      $composableBuilder(column: $table.breeder, builder: (column) => column);

  GeneratedColumn<bool> get unknownLifecycle => $composableBuilder(
      column: $table.unknownLifecycle, builder: (column) => column);

  GeneratedColumn<String> get originBirdId => $composableBuilder(
      column: $table.originBirdId, builder: (column) => column);

  GeneratedColumn<String> get originWorkspaceId => $composableBuilder(
      column: $table.originWorkspaceId, builder: (column) => column);

  GeneratedColumn<String> get originBreeder => $composableBuilder(
      column: $table.originBreeder, builder: (column) => column);

  GeneratedColumn<bool> get isExternal => $composableBuilder(
      column: $table.isExternal, builder: (column) => column);

  GeneratedColumn<String> get user =>
      $composableBuilder(column: $table.user, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$BirdsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BirdsTable,
    Bird,
    $$BirdsTableFilterComposer,
    $$BirdsTableOrderingComposer,
    $$BirdsTableAnnotationComposer,
    $$BirdsTableCreateCompanionBuilder,
    $$BirdsTableUpdateCompanionBuilder,
    (Bird, BaseReferences<_$AppDatabase, $BirdsTable, Bird>),
    Bird,
    PrefetchHooks Function()> {
  $$BirdsTableTableManager(_$AppDatabase db, $BirdsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BirdsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BirdsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BirdsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> ringnumber = const Value.absent(),
            Value<String?> species = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<String> sex = const Value.absent(),
            Value<String?> father = const Value.absent(),
            Value<String?> mother = const Value.absent(),
            Value<String?> cage = const Value.absent(),
            Value<String?> brood = const Value.absent(),
            Value<DateTime?> laidAt = const Value.absent(),
            Value<DateTime?> hatchedAt = const Value.absent(),
            Value<DateTime?> fledgedAt = const Value.absent(),
            Value<DateTime?> bornAt = const Value.absent(),
            Value<DateTime?> diedAt = const Value.absent(),
            Value<String?> deathCause = const Value.absent(),
            Value<String> saleStatus = const Value.absent(),
            Value<DateTime?> listedAt = const Value.absent(),
            Value<DateTime?> soldAt = const Value.absent(),
            Value<double?> askingPrice = const Value.absent(),
            Value<double?> finalPrice = const Value.absent(),
            Value<DateTime?> boughtAt = const Value.absent(),
            Value<double?> boughtPrice = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> boughtFrom = const Value.absent(),
            Value<String?> soldTo = const Value.absent(),
            Value<String?> owner = const Value.absent(),
            Value<String?> breeder = const Value.absent(),
            Value<bool?> unknownLifecycle = const Value.absent(),
            Value<String?> originBirdId = const Value.absent(),
            Value<String?> originWorkspaceId = const Value.absent(),
            Value<String?> originBreeder = const Value.absent(),
            Value<bool> isExternal = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BirdsCompanion(
            id: id,
            ringnumber: ringnumber,
            species: species,
            color: color,
            sex: sex,
            father: father,
            mother: mother,
            cage: cage,
            brood: brood,
            laidAt: laidAt,
            hatchedAt: hatchedAt,
            fledgedAt: fledgedAt,
            bornAt: bornAt,
            diedAt: diedAt,
            deathCause: deathCause,
            saleStatus: saleStatus,
            listedAt: listedAt,
            soldAt: soldAt,
            askingPrice: askingPrice,
            finalPrice: finalPrice,
            boughtAt: boughtAt,
            boughtPrice: boughtPrice,
            notes: notes,
            boughtFrom: boughtFrom,
            soldTo: soldTo,
            owner: owner,
            breeder: breeder,
            unknownLifecycle: unknownLifecycle,
            originBirdId: originBirdId,
            originWorkspaceId: originWorkspaceId,
            originBreeder: originBreeder,
            isExternal: isExternal,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> ringnumber = const Value.absent(),
            Value<String?> species = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<String> sex = const Value.absent(),
            Value<String?> father = const Value.absent(),
            Value<String?> mother = const Value.absent(),
            Value<String?> cage = const Value.absent(),
            Value<String?> brood = const Value.absent(),
            Value<DateTime?> laidAt = const Value.absent(),
            Value<DateTime?> hatchedAt = const Value.absent(),
            Value<DateTime?> fledgedAt = const Value.absent(),
            Value<DateTime?> bornAt = const Value.absent(),
            Value<DateTime?> diedAt = const Value.absent(),
            Value<String?> deathCause = const Value.absent(),
            Value<String> saleStatus = const Value.absent(),
            Value<DateTime?> listedAt = const Value.absent(),
            Value<DateTime?> soldAt = const Value.absent(),
            Value<double?> askingPrice = const Value.absent(),
            Value<double?> finalPrice = const Value.absent(),
            Value<DateTime?> boughtAt = const Value.absent(),
            Value<double?> boughtPrice = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> boughtFrom = const Value.absent(),
            Value<String?> soldTo = const Value.absent(),
            Value<String?> owner = const Value.absent(),
            Value<String?> breeder = const Value.absent(),
            Value<bool?> unknownLifecycle = const Value.absent(),
            Value<String?> originBirdId = const Value.absent(),
            Value<String?> originWorkspaceId = const Value.absent(),
            Value<String?> originBreeder = const Value.absent(),
            Value<bool> isExternal = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BirdsCompanion.insert(
            id: id,
            ringnumber: ringnumber,
            species: species,
            color: color,
            sex: sex,
            father: father,
            mother: mother,
            cage: cage,
            brood: brood,
            laidAt: laidAt,
            hatchedAt: hatchedAt,
            fledgedAt: fledgedAt,
            bornAt: bornAt,
            diedAt: diedAt,
            deathCause: deathCause,
            saleStatus: saleStatus,
            listedAt: listedAt,
            soldAt: soldAt,
            askingPrice: askingPrice,
            finalPrice: finalPrice,
            boughtAt: boughtAt,
            boughtPrice: boughtPrice,
            notes: notes,
            boughtFrom: boughtFrom,
            soldTo: soldTo,
            owner: owner,
            breeder: breeder,
            unknownLifecycle: unknownLifecycle,
            originBirdId: originBirdId,
            originWorkspaceId: originWorkspaceId,
            originBreeder: originBreeder,
            isExternal: isExternal,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BirdsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BirdsTable,
    Bird,
    $$BirdsTableFilterComposer,
    $$BirdsTableOrderingComposer,
    $$BirdsTableAnnotationComposer,
    $$BirdsTableCreateCompanionBuilder,
    $$BirdsTableUpdateCompanionBuilder,
    (Bird, BaseReferences<_$AppDatabase, $BirdsTable, Bird>),
    Bird,
    PrefetchHooks Function()>;
typedef $$BreedingPairsTableCreateCompanionBuilder = BreedingPairsCompanion
    Function({
  required String id,
  required String father,
  required String mother,
  required String status,
  Value<String?> cage,
  Value<DateTime?> start,
  Value<DateTime?> end,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$BreedingPairsTableUpdateCompanionBuilder = BreedingPairsCompanion
    Function({
  Value<String> id,
  Value<String> father,
  Value<String> mother,
  Value<String> status,
  Value<String?> cage,
  Value<DateTime?> start,
  Value<DateTime?> end,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$BreedingPairsTableFilterComposer
    extends Composer<_$AppDatabase, $BreedingPairsTable> {
  $$BreedingPairsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get father => $composableBuilder(
      column: $table.father, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mother => $composableBuilder(
      column: $table.mother, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cage => $composableBuilder(
      column: $table.cage, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get start => $composableBuilder(
      column: $table.start, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get end => $composableBuilder(
      column: $table.end, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$BreedingPairsTableOrderingComposer
    extends Composer<_$AppDatabase, $BreedingPairsTable> {
  $$BreedingPairsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get father => $composableBuilder(
      column: $table.father, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mother => $composableBuilder(
      column: $table.mother, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cage => $composableBuilder(
      column: $table.cage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get start => $composableBuilder(
      column: $table.start, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get end => $composableBuilder(
      column: $table.end, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$BreedingPairsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BreedingPairsTable> {
  $$BreedingPairsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get father =>
      $composableBuilder(column: $table.father, builder: (column) => column);

  GeneratedColumn<String> get mother =>
      $composableBuilder(column: $table.mother, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get cage =>
      $composableBuilder(column: $table.cage, builder: (column) => column);

  GeneratedColumn<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<DateTime> get end =>
      $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get user =>
      $composableBuilder(column: $table.user, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$BreedingPairsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BreedingPairsTable,
    BreedingPair,
    $$BreedingPairsTableFilterComposer,
    $$BreedingPairsTableOrderingComposer,
    $$BreedingPairsTableAnnotationComposer,
    $$BreedingPairsTableCreateCompanionBuilder,
    $$BreedingPairsTableUpdateCompanionBuilder,
    (
      BreedingPair,
      BaseReferences<_$AppDatabase, $BreedingPairsTable, BreedingPair>
    ),
    BreedingPair,
    PrefetchHooks Function()> {
  $$BreedingPairsTableTableManager(_$AppDatabase db, $BreedingPairsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BreedingPairsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BreedingPairsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BreedingPairsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> father = const Value.absent(),
            Value<String> mother = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> cage = const Value.absent(),
            Value<DateTime?> start = const Value.absent(),
            Value<DateTime?> end = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BreedingPairsCompanion(
            id: id,
            father: father,
            mother: mother,
            status: status,
            cage: cage,
            start: start,
            end: end,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String father,
            required String mother,
            required String status,
            Value<String?> cage = const Value.absent(),
            Value<DateTime?> start = const Value.absent(),
            Value<DateTime?> end = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BreedingPairsCompanion.insert(
            id: id,
            father: father,
            mother: mother,
            status: status,
            cage: cage,
            start: start,
            end: end,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BreedingPairsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BreedingPairsTable,
    BreedingPair,
    $$BreedingPairsTableFilterComposer,
    $$BreedingPairsTableOrderingComposer,
    $$BreedingPairsTableAnnotationComposer,
    $$BreedingPairsTableCreateCompanionBuilder,
    $$BreedingPairsTableUpdateCompanionBuilder,
    (
      BreedingPair,
      BaseReferences<_$AppDatabase, $BreedingPairsTable, BreedingPair>
    ),
    BreedingPair,
    PrefetchHooks Function()>;
typedef $$BroodsTableCreateCompanionBuilder = BroodsCompanion Function({
  required String id,
  Value<String?> breedingPair,
  Value<String?> cage,
  Value<DateTime?> start,
  Value<DateTime?> end,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$BroodsTableUpdateCompanionBuilder = BroodsCompanion Function({
  Value<String> id,
  Value<String?> breedingPair,
  Value<String?> cage,
  Value<DateTime?> start,
  Value<DateTime?> end,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$BroodsTableFilterComposer
    extends Composer<_$AppDatabase, $BroodsTable> {
  $$BroodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get breedingPair => $composableBuilder(
      column: $table.breedingPair, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cage => $composableBuilder(
      column: $table.cage, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get start => $composableBuilder(
      column: $table.start, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get end => $composableBuilder(
      column: $table.end, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$BroodsTableOrderingComposer
    extends Composer<_$AppDatabase, $BroodsTable> {
  $$BroodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get breedingPair => $composableBuilder(
      column: $table.breedingPair,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cage => $composableBuilder(
      column: $table.cage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get start => $composableBuilder(
      column: $table.start, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get end => $composableBuilder(
      column: $table.end, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$BroodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BroodsTable> {
  $$BroodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get breedingPair => $composableBuilder(
      column: $table.breedingPair, builder: (column) => column);

  GeneratedColumn<String> get cage =>
      $composableBuilder(column: $table.cage, builder: (column) => column);

  GeneratedColumn<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<DateTime> get end =>
      $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get user =>
      $composableBuilder(column: $table.user, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$BroodsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BroodsTable,
    Brood,
    $$BroodsTableFilterComposer,
    $$BroodsTableOrderingComposer,
    $$BroodsTableAnnotationComposer,
    $$BroodsTableCreateCompanionBuilder,
    $$BroodsTableUpdateCompanionBuilder,
    (Brood, BaseReferences<_$AppDatabase, $BroodsTable, Brood>),
    Brood,
    PrefetchHooks Function()> {
  $$BroodsTableTableManager(_$AppDatabase db, $BroodsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BroodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BroodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BroodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> breedingPair = const Value.absent(),
            Value<String?> cage = const Value.absent(),
            Value<DateTime?> start = const Value.absent(),
            Value<DateTime?> end = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BroodsCompanion(
            id: id,
            breedingPair: breedingPair,
            cage: cage,
            start: start,
            end: end,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> breedingPair = const Value.absent(),
            Value<String?> cage = const Value.absent(),
            Value<DateTime?> start = const Value.absent(),
            Value<DateTime?> end = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BroodsCompanion.insert(
            id: id,
            breedingPair: breedingPair,
            cage: cage,
            start: start,
            end: end,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BroodsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BroodsTable,
    Brood,
    $$BroodsTableFilterComposer,
    $$BroodsTableOrderingComposer,
    $$BroodsTableAnnotationComposer,
    $$BroodsTableCreateCompanionBuilder,
    $$BroodsTableUpdateCompanionBuilder,
    (Brood, BaseReferences<_$AppDatabase, $BroodsTable, Brood>),
    Brood,
    PrefetchHooks Function()>;
typedef $$EggsTableCreateCompanionBuilder = EggsCompanion Function({
  required String id,
  required String brood,
  required int number,
  required DateTime laidAt,
  Value<DateTime?> hatchedAt,
  Value<DateTime?> fertilizedAt,
  Value<DateTime?> unfertilizedAt,
  Value<DateTime?> fledgedAt,
  Value<DateTime?> diedAt,
  Value<String> status,
  Value<String?> ringnumber,
  Value<String?> color,
  Value<String?> cage,
  Value<String?> species,
  Value<String?> birdId,
  Value<String?> notes,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$EggsTableUpdateCompanionBuilder = EggsCompanion Function({
  Value<String> id,
  Value<String> brood,
  Value<int> number,
  Value<DateTime> laidAt,
  Value<DateTime?> hatchedAt,
  Value<DateTime?> fertilizedAt,
  Value<DateTime?> unfertilizedAt,
  Value<DateTime?> fledgedAt,
  Value<DateTime?> diedAt,
  Value<String> status,
  Value<String?> ringnumber,
  Value<String?> color,
  Value<String?> cage,
  Value<String?> species,
  Value<String?> birdId,
  Value<String?> notes,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$EggsTableFilterComposer extends Composer<_$AppDatabase, $EggsTable> {
  $$EggsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get brood => $composableBuilder(
      column: $table.brood, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get number => $composableBuilder(
      column: $table.number, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get laidAt => $composableBuilder(
      column: $table.laidAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get hatchedAt => $composableBuilder(
      column: $table.hatchedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fertilizedAt => $composableBuilder(
      column: $table.fertilizedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get unfertilizedAt => $composableBuilder(
      column: $table.unfertilizedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fledgedAt => $composableBuilder(
      column: $table.fledgedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get diedAt => $composableBuilder(
      column: $table.diedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ringnumber => $composableBuilder(
      column: $table.ringnumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cage => $composableBuilder(
      column: $table.cage, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get species => $composableBuilder(
      column: $table.species, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get birdId => $composableBuilder(
      column: $table.birdId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$EggsTableOrderingComposer extends Composer<_$AppDatabase, $EggsTable> {
  $$EggsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get brood => $composableBuilder(
      column: $table.brood, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get number => $composableBuilder(
      column: $table.number, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get laidAt => $composableBuilder(
      column: $table.laidAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get hatchedAt => $composableBuilder(
      column: $table.hatchedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fertilizedAt => $composableBuilder(
      column: $table.fertilizedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get unfertilizedAt => $composableBuilder(
      column: $table.unfertilizedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fledgedAt => $composableBuilder(
      column: $table.fledgedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get diedAt => $composableBuilder(
      column: $table.diedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ringnumber => $composableBuilder(
      column: $table.ringnumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cage => $composableBuilder(
      column: $table.cage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get species => $composableBuilder(
      column: $table.species, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get birdId => $composableBuilder(
      column: $table.birdId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$EggsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EggsTable> {
  $$EggsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get brood =>
      $composableBuilder(column: $table.brood, builder: (column) => column);

  GeneratedColumn<int> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<DateTime> get laidAt =>
      $composableBuilder(column: $table.laidAt, builder: (column) => column);

  GeneratedColumn<DateTime> get hatchedAt =>
      $composableBuilder(column: $table.hatchedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get fertilizedAt => $composableBuilder(
      column: $table.fertilizedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get unfertilizedAt => $composableBuilder(
      column: $table.unfertilizedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get fledgedAt =>
      $composableBuilder(column: $table.fledgedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get diedAt =>
      $composableBuilder(column: $table.diedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get ringnumber => $composableBuilder(
      column: $table.ringnumber, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get cage =>
      $composableBuilder(column: $table.cage, builder: (column) => column);

  GeneratedColumn<String> get species =>
      $composableBuilder(column: $table.species, builder: (column) => column);

  GeneratedColumn<String> get birdId =>
      $composableBuilder(column: $table.birdId, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$EggsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EggsTable,
    Egg,
    $$EggsTableFilterComposer,
    $$EggsTableOrderingComposer,
    $$EggsTableAnnotationComposer,
    $$EggsTableCreateCompanionBuilder,
    $$EggsTableUpdateCompanionBuilder,
    (Egg, BaseReferences<_$AppDatabase, $EggsTable, Egg>),
    Egg,
    PrefetchHooks Function()> {
  $$EggsTableTableManager(_$AppDatabase db, $EggsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EggsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EggsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EggsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> brood = const Value.absent(),
            Value<int> number = const Value.absent(),
            Value<DateTime> laidAt = const Value.absent(),
            Value<DateTime?> hatchedAt = const Value.absent(),
            Value<DateTime?> fertilizedAt = const Value.absent(),
            Value<DateTime?> unfertilizedAt = const Value.absent(),
            Value<DateTime?> fledgedAt = const Value.absent(),
            Value<DateTime?> diedAt = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> ringnumber = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<String?> cage = const Value.absent(),
            Value<String?> species = const Value.absent(),
            Value<String?> birdId = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EggsCompanion(
            id: id,
            brood: brood,
            number: number,
            laidAt: laidAt,
            hatchedAt: hatchedAt,
            fertilizedAt: fertilizedAt,
            unfertilizedAt: unfertilizedAt,
            fledgedAt: fledgedAt,
            diedAt: diedAt,
            status: status,
            ringnumber: ringnumber,
            color: color,
            cage: cage,
            species: species,
            birdId: birdId,
            notes: notes,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String brood,
            required int number,
            required DateTime laidAt,
            Value<DateTime?> hatchedAt = const Value.absent(),
            Value<DateTime?> fertilizedAt = const Value.absent(),
            Value<DateTime?> unfertilizedAt = const Value.absent(),
            Value<DateTime?> fledgedAt = const Value.absent(),
            Value<DateTime?> diedAt = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> ringnumber = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<String?> cage = const Value.absent(),
            Value<String?> species = const Value.absent(),
            Value<String?> birdId = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EggsCompanion.insert(
            id: id,
            brood: brood,
            number: number,
            laidAt: laidAt,
            hatchedAt: hatchedAt,
            fertilizedAt: fertilizedAt,
            unfertilizedAt: unfertilizedAt,
            fledgedAt: fledgedAt,
            diedAt: diedAt,
            status: status,
            ringnumber: ringnumber,
            color: color,
            cage: cage,
            species: species,
            birdId: birdId,
            notes: notes,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$EggsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EggsTable,
    Egg,
    $$EggsTableFilterComposer,
    $$EggsTableOrderingComposer,
    $$EggsTableAnnotationComposer,
    $$EggsTableCreateCompanionBuilder,
    $$EggsTableUpdateCompanionBuilder,
    (Egg, BaseReferences<_$AppDatabase, $EggsTable, Egg>),
    Egg,
    PrefetchHooks Function()>;
typedef $$BirdImagesTableCreateCompanionBuilder = BirdImagesCompanion Function({
  required String id,
  required String bird,
  required String hash,
  Value<int> position,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$BirdImagesTableUpdateCompanionBuilder = BirdImagesCompanion Function({
  Value<String> id,
  Value<String> bird,
  Value<String> hash,
  Value<int> position,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$BirdImagesTableFilterComposer
    extends Composer<_$AppDatabase, $BirdImagesTable> {
  $$BirdImagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bird => $composableBuilder(
      column: $table.bird, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hash => $composableBuilder(
      column: $table.hash, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$BirdImagesTableOrderingComposer
    extends Composer<_$AppDatabase, $BirdImagesTable> {
  $$BirdImagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bird => $composableBuilder(
      column: $table.bird, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hash => $composableBuilder(
      column: $table.hash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$BirdImagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BirdImagesTable> {
  $$BirdImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get bird =>
      $composableBuilder(column: $table.bird, builder: (column) => column);

  GeneratedColumn<String> get hash =>
      $composableBuilder(column: $table.hash, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$BirdImagesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BirdImagesTable,
    BirdImage,
    $$BirdImagesTableFilterComposer,
    $$BirdImagesTableOrderingComposer,
    $$BirdImagesTableAnnotationComposer,
    $$BirdImagesTableCreateCompanionBuilder,
    $$BirdImagesTableUpdateCompanionBuilder,
    (BirdImage, BaseReferences<_$AppDatabase, $BirdImagesTable, BirdImage>),
    BirdImage,
    PrefetchHooks Function()> {
  $$BirdImagesTableTableManager(_$AppDatabase db, $BirdImagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BirdImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BirdImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BirdImagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> bird = const Value.absent(),
            Value<String> hash = const Value.absent(),
            Value<int> position = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BirdImagesCompanion(
            id: id,
            bird: bird,
            hash: hash,
            position: position,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String bird,
            required String hash,
            Value<int> position = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BirdImagesCompanion.insert(
            id: id,
            bird: bird,
            hash: hash,
            position: position,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BirdImagesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BirdImagesTable,
    BirdImage,
    $$BirdImagesTableFilterComposer,
    $$BirdImagesTableOrderingComposer,
    $$BirdImagesTableAnnotationComposer,
    $$BirdImagesTableCreateCompanionBuilder,
    $$BirdImagesTableUpdateCompanionBuilder,
    (BirdImage, BaseReferences<_$AppDatabase, $BirdImagesTable, BirdImage>),
    BirdImage,
    PrefetchHooks Function()>;
typedef $$ContactsTableCreateCompanionBuilder = ContactsCompanion Function({
  required String id,
  Value<String?> number,
  Value<String?> phone,
  Value<String?> cellPhoneNumber,
  Value<String?> title,
  Value<String?> firstName,
  Value<String?> lastName,
  Value<String?> email,
  Value<String?> address,
  Value<String?> city,
  Value<String?> country,
  Value<String?> postalCode,
  Value<String?> website,
  Value<bool> isAppUser,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<String?> photoHash,
  Value<int> rowid,
});
typedef $$ContactsTableUpdateCompanionBuilder = ContactsCompanion Function({
  Value<String> id,
  Value<String?> number,
  Value<String?> phone,
  Value<String?> cellPhoneNumber,
  Value<String?> title,
  Value<String?> firstName,
  Value<String?> lastName,
  Value<String?> email,
  Value<String?> address,
  Value<String?> city,
  Value<String?> country,
  Value<String?> postalCode,
  Value<String?> website,
  Value<bool> isAppUser,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<String?> photoHash,
  Value<int> rowid,
});

class $$ContactsTableFilterComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get number => $composableBuilder(
      column: $table.number, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cellPhoneNumber => $composableBuilder(
      column: $table.cellPhoneNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get firstName => $composableBuilder(
      column: $table.firstName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastName => $composableBuilder(
      column: $table.lastName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get postalCode => $composableBuilder(
      column: $table.postalCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get website => $composableBuilder(
      column: $table.website, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isAppUser => $composableBuilder(
      column: $table.isAppUser, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoHash => $composableBuilder(
      column: $table.photoHash, builder: (column) => ColumnFilters(column));
}

class $$ContactsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get number => $composableBuilder(
      column: $table.number, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cellPhoneNumber => $composableBuilder(
      column: $table.cellPhoneNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get firstName => $composableBuilder(
      column: $table.firstName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastName => $composableBuilder(
      column: $table.lastName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get postalCode => $composableBuilder(
      column: $table.postalCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get website => $composableBuilder(
      column: $table.website, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isAppUser => $composableBuilder(
      column: $table.isAppUser, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoHash => $composableBuilder(
      column: $table.photoHash, builder: (column) => ColumnOrderings(column));
}

class $$ContactsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get cellPhoneNumber => $composableBuilder(
      column: $table.cellPhoneNumber, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get postalCode => $composableBuilder(
      column: $table.postalCode, builder: (column) => column);

  GeneratedColumn<String> get website =>
      $composableBuilder(column: $table.website, builder: (column) => column);

  GeneratedColumn<bool> get isAppUser =>
      $composableBuilder(column: $table.isAppUser, builder: (column) => column);

  GeneratedColumn<String> get user =>
      $composableBuilder(column: $table.user, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get photoHash =>
      $composableBuilder(column: $table.photoHash, builder: (column) => column);
}

class $$ContactsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ContactsTable,
    Contact,
    $$ContactsTableFilterComposer,
    $$ContactsTableOrderingComposer,
    $$ContactsTableAnnotationComposer,
    $$ContactsTableCreateCompanionBuilder,
    $$ContactsTableUpdateCompanionBuilder,
    (Contact, BaseReferences<_$AppDatabase, $ContactsTable, Contact>),
    Contact,
    PrefetchHooks Function()> {
  $$ContactsTableTableManager(_$AppDatabase db, $ContactsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> number = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String?> cellPhoneNumber = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> firstName = const Value.absent(),
            Value<String?> lastName = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<String?> country = const Value.absent(),
            Value<String?> postalCode = const Value.absent(),
            Value<String?> website = const Value.absent(),
            Value<bool> isAppUser = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<String?> photoHash = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ContactsCompanion(
            id: id,
            number: number,
            phone: phone,
            cellPhoneNumber: cellPhoneNumber,
            title: title,
            firstName: firstName,
            lastName: lastName,
            email: email,
            address: address,
            city: city,
            country: country,
            postalCode: postalCode,
            website: website,
            isAppUser: isAppUser,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            photoHash: photoHash,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> number = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String?> cellPhoneNumber = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> firstName = const Value.absent(),
            Value<String?> lastName = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<String?> country = const Value.absent(),
            Value<String?> postalCode = const Value.absent(),
            Value<String?> website = const Value.absent(),
            Value<bool> isAppUser = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<String?> photoHash = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ContactsCompanion.insert(
            id: id,
            number: number,
            phone: phone,
            cellPhoneNumber: cellPhoneNumber,
            title: title,
            firstName: firstName,
            lastName: lastName,
            email: email,
            address: address,
            city: city,
            country: country,
            postalCode: postalCode,
            website: website,
            isAppUser: isAppUser,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            photoHash: photoHash,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ContactsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ContactsTable,
    Contact,
    $$ContactsTableFilterComposer,
    $$ContactsTableOrderingComposer,
    $$ContactsTableAnnotationComposer,
    $$ContactsTableCreateCompanionBuilder,
    $$ContactsTableUpdateCompanionBuilder,
    (Contact, BaseReferences<_$AppDatabase, $ContactsTable, Contact>),
    Contact,
    PrefetchHooks Function()>;
typedef $$FinancesTableCreateCompanionBuilder = FinancesCompanion Function({
  required String id,
  required String category,
  required String title,
  required double amount,
  Value<String?> notes,
  Value<String?> bird,
  Value<DateTime?> date,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$FinancesTableUpdateCompanionBuilder = FinancesCompanion Function({
  Value<String> id,
  Value<String> category,
  Value<String> title,
  Value<double> amount,
  Value<String?> notes,
  Value<String?> bird,
  Value<DateTime?> date,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$FinancesTableFilterComposer
    extends Composer<_$AppDatabase, $FinancesTable> {
  $$FinancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bird => $composableBuilder(
      column: $table.bird, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$FinancesTableOrderingComposer
    extends Composer<_$AppDatabase, $FinancesTable> {
  $$FinancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bird => $composableBuilder(
      column: $table.bird, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$FinancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FinancesTable> {
  $$FinancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get bird =>
      $composableBuilder(column: $table.bird, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$FinancesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FinancesTable,
    Finance,
    $$FinancesTableFilterComposer,
    $$FinancesTableOrderingComposer,
    $$FinancesTableAnnotationComposer,
    $$FinancesTableCreateCompanionBuilder,
    $$FinancesTableUpdateCompanionBuilder,
    (Finance, BaseReferences<_$AppDatabase, $FinancesTable, Finance>),
    Finance,
    PrefetchHooks Function()> {
  $$FinancesTableTableManager(_$AppDatabase db, $FinancesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> bird = const Value.absent(),
            Value<DateTime?> date = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FinancesCompanion(
            id: id,
            category: category,
            title: title,
            amount: amount,
            notes: notes,
            bird: bird,
            date: date,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String category,
            required String title,
            required double amount,
            Value<String?> notes = const Value.absent(),
            Value<String?> bird = const Value.absent(),
            Value<DateTime?> date = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FinancesCompanion.insert(
            id: id,
            category: category,
            title: title,
            amount: amount,
            notes: notes,
            bird: bird,
            date: date,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FinancesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FinancesTable,
    Finance,
    $$FinancesTableFilterComposer,
    $$FinancesTableOrderingComposer,
    $$FinancesTableAnnotationComposer,
    $$FinancesTableCreateCompanionBuilder,
    $$FinancesTableUpdateCompanionBuilder,
    (Finance, BaseReferences<_$AppDatabase, $FinancesTable, Finance>),
    Finance,
    PrefetchHooks Function()>;
typedef $$FinanceCategoriesTableCreateCompanionBuilder
    = FinanceCategoriesCompanion Function({
  required String id,
  required String name,
  required String color,
  required String kind,
  Value<String?> notes,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$FinanceCategoriesTableUpdateCompanionBuilder
    = FinanceCategoriesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> color,
  Value<String> kind,
  Value<String?> notes,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$FinanceCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $FinanceCategoriesTable> {
  $$FinanceCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$FinanceCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FinanceCategoriesTable> {
  $$FinanceCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$FinanceCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FinanceCategoriesTable> {
  $$FinanceCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$FinanceCategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FinanceCategoriesTable,
    FinanceCategory,
    $$FinanceCategoriesTableFilterComposer,
    $$FinanceCategoriesTableOrderingComposer,
    $$FinanceCategoriesTableAnnotationComposer,
    $$FinanceCategoriesTableCreateCompanionBuilder,
    $$FinanceCategoriesTableUpdateCompanionBuilder,
    (
      FinanceCategory,
      BaseReferences<_$AppDatabase, $FinanceCategoriesTable, FinanceCategory>
    ),
    FinanceCategory,
    PrefetchHooks Function()> {
  $$FinanceCategoriesTableTableManager(
      _$AppDatabase db, $FinanceCategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinanceCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinanceCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinanceCategoriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> color = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FinanceCategoriesCompanion(
            id: id,
            name: name,
            color: color,
            kind: kind,
            notes: notes,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String color,
            required String kind,
            Value<String?> notes = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FinanceCategoriesCompanion.insert(
            id: id,
            name: name,
            color: color,
            kind: kind,
            notes: notes,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FinanceCategoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FinanceCategoriesTable,
    FinanceCategory,
    $$FinanceCategoriesTableFilterComposer,
    $$FinanceCategoriesTableOrderingComposer,
    $$FinanceCategoriesTableAnnotationComposer,
    $$FinanceCategoriesTableCreateCompanionBuilder,
    $$FinanceCategoriesTableUpdateCompanionBuilder,
    (
      FinanceCategory,
      BaseReferences<_$AppDatabase, $FinanceCategoriesTable, FinanceCategory>
    ),
    FinanceCategory,
    PrefetchHooks Function()>;
typedef $$SpeciesTableTableCreateCompanionBuilder = SpeciesTableCompanion
    Function({
  required String id,
  Value<String?> name,
  Value<String?> latName,
  Value<String?> imageUrl,
  Value<int?> incubationDays,
  Value<int?> fledgeDays,
  Value<bool> endangered,
  Value<bool> reportable,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$SpeciesTableTableUpdateCompanionBuilder = SpeciesTableCompanion
    Function({
  Value<String> id,
  Value<String?> name,
  Value<String?> latName,
  Value<String?> imageUrl,
  Value<int?> incubationDays,
  Value<int?> fledgeDays,
  Value<bool> endangered,
  Value<bool> reportable,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$SpeciesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get latName => $composableBuilder(
      column: $table.latName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get incubationDays => $composableBuilder(
      column: $table.incubationDays,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fledgeDays => $composableBuilder(
      column: $table.fledgeDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get endangered => $composableBuilder(
      column: $table.endangered, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get reportable => $composableBuilder(
      column: $table.reportable, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$SpeciesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get latName => $composableBuilder(
      column: $table.latName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get incubationDays => $composableBuilder(
      column: $table.incubationDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fledgeDays => $composableBuilder(
      column: $table.fledgeDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get endangered => $composableBuilder(
      column: $table.endangered, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get reportable => $composableBuilder(
      column: $table.reportable, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$SpeciesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeciesTableTable> {
  $$SpeciesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get latName =>
      $composableBuilder(column: $table.latName, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<int> get incubationDays => $composableBuilder(
      column: $table.incubationDays, builder: (column) => column);

  GeneratedColumn<int> get fledgeDays => $composableBuilder(
      column: $table.fledgeDays, builder: (column) => column);

  GeneratedColumn<bool> get endangered => $composableBuilder(
      column: $table.endangered, builder: (column) => column);

  GeneratedColumn<bool> get reportable => $composableBuilder(
      column: $table.reportable, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get user =>
      $composableBuilder(column: $table.user, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$SpeciesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SpeciesTableTable,
    SpeciesTableData,
    $$SpeciesTableTableFilterComposer,
    $$SpeciesTableTableOrderingComposer,
    $$SpeciesTableTableAnnotationComposer,
    $$SpeciesTableTableCreateCompanionBuilder,
    $$SpeciesTableTableUpdateCompanionBuilder,
    (
      SpeciesTableData,
      BaseReferences<_$AppDatabase, $SpeciesTableTable, SpeciesTableData>
    ),
    SpeciesTableData,
    PrefetchHooks Function()> {
  $$SpeciesTableTableTableManager(_$AppDatabase db, $SpeciesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeciesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpeciesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpeciesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> latName = const Value.absent(),
            Value<String?> imageUrl = const Value.absent(),
            Value<int?> incubationDays = const Value.absent(),
            Value<int?> fledgeDays = const Value.absent(),
            Value<bool> endangered = const Value.absent(),
            Value<bool> reportable = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SpeciesTableCompanion(
            id: id,
            name: name,
            latName: latName,
            imageUrl: imageUrl,
            incubationDays: incubationDays,
            fledgeDays: fledgeDays,
            endangered: endangered,
            reportable: reportable,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> name = const Value.absent(),
            Value<String?> latName = const Value.absent(),
            Value<String?> imageUrl = const Value.absent(),
            Value<int?> incubationDays = const Value.absent(),
            Value<int?> fledgeDays = const Value.absent(),
            Value<bool> endangered = const Value.absent(),
            Value<bool> reportable = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SpeciesTableCompanion.insert(
            id: id,
            name: name,
            latName: latName,
            imageUrl: imageUrl,
            incubationDays: incubationDays,
            fledgeDays: fledgeDays,
            endangered: endangered,
            reportable: reportable,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SpeciesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SpeciesTableTable,
    SpeciesTableData,
    $$SpeciesTableTableFilterComposer,
    $$SpeciesTableTableOrderingComposer,
    $$SpeciesTableTableAnnotationComposer,
    $$SpeciesTableTableCreateCompanionBuilder,
    $$SpeciesTableTableUpdateCompanionBuilder,
    (
      SpeciesTableData,
      BaseReferences<_$AppDatabase, $SpeciesTableTable, SpeciesTableData>
    ),
    SpeciesTableData,
    PrefetchHooks Function()>;
typedef $$CagesTableCreateCompanionBuilder = CagesCompanion Function({
  required String id,
  Value<String?> name,
  Value<String?> description,
  Value<int?> width,
  Value<int?> height,
  Value<int?> depth,
  Value<String?> type,
  Value<String?> location,
  Value<int?> capacity,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$CagesTableUpdateCompanionBuilder = CagesCompanion Function({
  Value<String> id,
  Value<String?> name,
  Value<String?> description,
  Value<int?> width,
  Value<int?> height,
  Value<int?> depth,
  Value<String?> type,
  Value<String?> location,
  Value<int?> capacity,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$CagesTableFilterComposer extends Composer<_$AppDatabase, $CagesTable> {
  $$CagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get width => $composableBuilder(
      column: $table.width, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get depth => $composableBuilder(
      column: $table.depth, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get location => $composableBuilder(
      column: $table.location, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get capacity => $composableBuilder(
      column: $table.capacity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$CagesTableOrderingComposer
    extends Composer<_$AppDatabase, $CagesTable> {
  $$CagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get width => $composableBuilder(
      column: $table.width, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get depth => $composableBuilder(
      column: $table.depth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get location => $composableBuilder(
      column: $table.location, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get capacity => $composableBuilder(
      column: $table.capacity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$CagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CagesTable> {
  $$CagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<int> get depth =>
      $composableBuilder(column: $table.depth, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<int> get capacity =>
      $composableBuilder(column: $table.capacity, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get user =>
      $composableBuilder(column: $table.user, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$CagesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CagesTable,
    Cage,
    $$CagesTableFilterComposer,
    $$CagesTableOrderingComposer,
    $$CagesTableAnnotationComposer,
    $$CagesTableCreateCompanionBuilder,
    $$CagesTableUpdateCompanionBuilder,
    (Cage, BaseReferences<_$AppDatabase, $CagesTable, Cage>),
    Cage,
    PrefetchHooks Function()> {
  $$CagesTableTableManager(_$AppDatabase db, $CagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int?> width = const Value.absent(),
            Value<int?> height = const Value.absent(),
            Value<int?> depth = const Value.absent(),
            Value<String?> type = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<int?> capacity = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CagesCompanion(
            id: id,
            name: name,
            description: description,
            width: width,
            height: height,
            depth: depth,
            type: type,
            location: location,
            capacity: capacity,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int?> width = const Value.absent(),
            Value<int?> height = const Value.absent(),
            Value<int?> depth = const Value.absent(),
            Value<String?> type = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<int?> capacity = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CagesCompanion.insert(
            id: id,
            name: name,
            description: description,
            width: width,
            height: height,
            depth: depth,
            type: type,
            location: location,
            capacity: capacity,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CagesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CagesTable,
    Cage,
    $$CagesTableFilterComposer,
    $$CagesTableOrderingComposer,
    $$CagesTableAnnotationComposer,
    $$CagesTableCreateCompanionBuilder,
    $$CagesTableUpdateCompanionBuilder,
    (Cage, BaseReferences<_$AppDatabase, $CagesTable, Cage>),
    Cage,
    PrefetchHooks Function()>;
typedef $$BirdColorsTableCreateCompanionBuilder = BirdColorsCompanion Function({
  required String id,
  Value<String?> name,
  Value<String?> hex,
  Value<String?> inheritance,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$BirdColorsTableUpdateCompanionBuilder = BirdColorsCompanion Function({
  Value<String> id,
  Value<String?> name,
  Value<String?> hex,
  Value<String?> inheritance,
  Value<String?> notes,
  Value<String?> user,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$BirdColorsTableFilterComposer
    extends Composer<_$AppDatabase, $BirdColorsTable> {
  $$BirdColorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hex => $composableBuilder(
      column: $table.hex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get inheritance => $composableBuilder(
      column: $table.inheritance, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$BirdColorsTableOrderingComposer
    extends Composer<_$AppDatabase, $BirdColorsTable> {
  $$BirdColorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hex => $composableBuilder(
      column: $table.hex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get inheritance => $composableBuilder(
      column: $table.inheritance, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get user => $composableBuilder(
      column: $table.user, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$BirdColorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BirdColorsTable> {
  $$BirdColorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get hex =>
      $composableBuilder(column: $table.hex, builder: (column) => column);

  GeneratedColumn<String> get inheritance => $composableBuilder(
      column: $table.inheritance, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get user =>
      $composableBuilder(column: $table.user, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$BirdColorsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BirdColorsTable,
    BirdColor,
    $$BirdColorsTableFilterComposer,
    $$BirdColorsTableOrderingComposer,
    $$BirdColorsTableAnnotationComposer,
    $$BirdColorsTableCreateCompanionBuilder,
    $$BirdColorsTableUpdateCompanionBuilder,
    (BirdColor, BaseReferences<_$AppDatabase, $BirdColorsTable, BirdColor>),
    BirdColor,
    PrefetchHooks Function()> {
  $$BirdColorsTableTableManager(_$AppDatabase db, $BirdColorsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BirdColorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BirdColorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BirdColorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> hex = const Value.absent(),
            Value<String?> inheritance = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BirdColorsCompanion(
            id: id,
            name: name,
            hex: hex,
            inheritance: inheritance,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> name = const Value.absent(),
            Value<String?> hex = const Value.absent(),
            Value<String?> inheritance = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> user = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BirdColorsCompanion.insert(
            id: id,
            name: name,
            hex: hex,
            inheritance: inheritance,
            notes: notes,
            user: user,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BirdColorsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BirdColorsTable,
    BirdColor,
    $$BirdColorsTableFilterComposer,
    $$BirdColorsTableOrderingComposer,
    $$BirdColorsTableAnnotationComposer,
    $$BirdColorsTableCreateCompanionBuilder,
    $$BirdColorsTableUpdateCompanionBuilder,
    (BirdColor, BaseReferences<_$AppDatabase, $BirdColorsTable, BirdColor>),
    BirdColor,
    PrefetchHooks Function()>;
typedef $$PdfHeaderProfilesTableCreateCompanionBuilder
    = PdfHeaderProfilesCompanion Function({
  required String id,
  required String name,
  Value<bool> isDefault,
  Value<String> layout,
  Value<String?> logoHash,
  Value<String> logoSize,
  Value<String?> titleTemplate,
  Value<String?> subtitleTemplate,
  Value<bool> showAddressBlock,
  Value<String?> addressOverride,
  Value<bool> showDate,
  Value<bool> showCount,
  Value<bool> showFilterSummary,
  Value<bool> showBreederNumber,
  Value<bool> showDivider,
  Value<String?> footerTemplate,
  Value<bool> showPageNumbers,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<int> rowid,
});
typedef $$PdfHeaderProfilesTableUpdateCompanionBuilder
    = PdfHeaderProfilesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<bool> isDefault,
  Value<String> layout,
  Value<String?> logoHash,
  Value<String> logoSize,
  Value<String?> titleTemplate,
  Value<String?> subtitleTemplate,
  Value<bool> showAddressBlock,
  Value<String?> addressOverride,
  Value<bool> showDate,
  Value<bool> showCount,
  Value<bool> showFilterSummary,
  Value<bool> showBreederNumber,
  Value<bool> showDivider,
  Value<String?> footerTemplate,
  Value<bool> showPageNumbers,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<int> rowid,
});

class $$PdfHeaderProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $PdfHeaderProfilesTable> {
  $$PdfHeaderProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get layout => $composableBuilder(
      column: $table.layout, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get logoHash => $composableBuilder(
      column: $table.logoHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get logoSize => $composableBuilder(
      column: $table.logoSize, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titleTemplate => $composableBuilder(
      column: $table.titleTemplate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subtitleTemplate => $composableBuilder(
      column: $table.subtitleTemplate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get showAddressBlock => $composableBuilder(
      column: $table.showAddressBlock,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get addressOverride => $composableBuilder(
      column: $table.addressOverride,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get showDate => $composableBuilder(
      column: $table.showDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get showCount => $composableBuilder(
      column: $table.showCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get showFilterSummary => $composableBuilder(
      column: $table.showFilterSummary,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get showBreederNumber => $composableBuilder(
      column: $table.showBreederNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get showDivider => $composableBuilder(
      column: $table.showDivider, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get footerTemplate => $composableBuilder(
      column: $table.footerTemplate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get showPageNumbers => $composableBuilder(
      column: $table.showPageNumbers,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));
}

class $$PdfHeaderProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $PdfHeaderProfilesTable> {
  $$PdfHeaderProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get layout => $composableBuilder(
      column: $table.layout, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get logoHash => $composableBuilder(
      column: $table.logoHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get logoSize => $composableBuilder(
      column: $table.logoSize, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titleTemplate => $composableBuilder(
      column: $table.titleTemplate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subtitleTemplate => $composableBuilder(
      column: $table.subtitleTemplate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get showAddressBlock => $composableBuilder(
      column: $table.showAddressBlock,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get addressOverride => $composableBuilder(
      column: $table.addressOverride,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get showDate => $composableBuilder(
      column: $table.showDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get showCount => $composableBuilder(
      column: $table.showCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get showFilterSummary => $composableBuilder(
      column: $table.showFilterSummary,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get showBreederNumber => $composableBuilder(
      column: $table.showBreederNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get showDivider => $composableBuilder(
      column: $table.showDivider, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get footerTemplate => $composableBuilder(
      column: $table.footerTemplate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get showPageNumbers => $composableBuilder(
      column: $table.showPageNumbers,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));
}

class $$PdfHeaderProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PdfHeaderProfilesTable> {
  $$PdfHeaderProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<String> get layout =>
      $composableBuilder(column: $table.layout, builder: (column) => column);

  GeneratedColumn<String> get logoHash =>
      $composableBuilder(column: $table.logoHash, builder: (column) => column);

  GeneratedColumn<String> get logoSize =>
      $composableBuilder(column: $table.logoSize, builder: (column) => column);

  GeneratedColumn<String> get titleTemplate => $composableBuilder(
      column: $table.titleTemplate, builder: (column) => column);

  GeneratedColumn<String> get subtitleTemplate => $composableBuilder(
      column: $table.subtitleTemplate, builder: (column) => column);

  GeneratedColumn<bool> get showAddressBlock => $composableBuilder(
      column: $table.showAddressBlock, builder: (column) => column);

  GeneratedColumn<String> get addressOverride => $composableBuilder(
      column: $table.addressOverride, builder: (column) => column);

  GeneratedColumn<bool> get showDate =>
      $composableBuilder(column: $table.showDate, builder: (column) => column);

  GeneratedColumn<bool> get showCount =>
      $composableBuilder(column: $table.showCount, builder: (column) => column);

  GeneratedColumn<bool> get showFilterSummary => $composableBuilder(
      column: $table.showFilterSummary, builder: (column) => column);

  GeneratedColumn<bool> get showBreederNumber => $composableBuilder(
      column: $table.showBreederNumber, builder: (column) => column);

  GeneratedColumn<bool> get showDivider => $composableBuilder(
      column: $table.showDivider, builder: (column) => column);

  GeneratedColumn<String> get footerTemplate => $composableBuilder(
      column: $table.footerTemplate, builder: (column) => column);

  GeneratedColumn<bool> get showPageNumbers => $composableBuilder(
      column: $table.showPageNumbers, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);
}

class $$PdfHeaderProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PdfHeaderProfilesTable,
    PdfHeaderProfileRow,
    $$PdfHeaderProfilesTableFilterComposer,
    $$PdfHeaderProfilesTableOrderingComposer,
    $$PdfHeaderProfilesTableAnnotationComposer,
    $$PdfHeaderProfilesTableCreateCompanionBuilder,
    $$PdfHeaderProfilesTableUpdateCompanionBuilder,
    (
      PdfHeaderProfileRow,
      BaseReferences<_$AppDatabase, $PdfHeaderProfilesTable,
          PdfHeaderProfileRow>
    ),
    PdfHeaderProfileRow,
    PrefetchHooks Function()> {
  $$PdfHeaderProfilesTableTableManager(
      _$AppDatabase db, $PdfHeaderProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PdfHeaderProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PdfHeaderProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PdfHeaderProfilesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
            Value<String> layout = const Value.absent(),
            Value<String?> logoHash = const Value.absent(),
            Value<String> logoSize = const Value.absent(),
            Value<String?> titleTemplate = const Value.absent(),
            Value<String?> subtitleTemplate = const Value.absent(),
            Value<bool> showAddressBlock = const Value.absent(),
            Value<String?> addressOverride = const Value.absent(),
            Value<bool> showDate = const Value.absent(),
            Value<bool> showCount = const Value.absent(),
            Value<bool> showFilterSummary = const Value.absent(),
            Value<bool> showBreederNumber = const Value.absent(),
            Value<bool> showDivider = const Value.absent(),
            Value<String?> footerTemplate = const Value.absent(),
            Value<bool> showPageNumbers = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PdfHeaderProfilesCompanion(
            id: id,
            name: name,
            isDefault: isDefault,
            layout: layout,
            logoHash: logoHash,
            logoSize: logoSize,
            titleTemplate: titleTemplate,
            subtitleTemplate: subtitleTemplate,
            showAddressBlock: showAddressBlock,
            addressOverride: addressOverride,
            showDate: showDate,
            showCount: showCount,
            showFilterSummary: showFilterSummary,
            showBreederNumber: showBreederNumber,
            showDivider: showDivider,
            footerTemplate: footerTemplate,
            showPageNumbers: showPageNumbers,
            created: created,
            updated: updated,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<bool> isDefault = const Value.absent(),
            Value<String> layout = const Value.absent(),
            Value<String?> logoHash = const Value.absent(),
            Value<String> logoSize = const Value.absent(),
            Value<String?> titleTemplate = const Value.absent(),
            Value<String?> subtitleTemplate = const Value.absent(),
            Value<bool> showAddressBlock = const Value.absent(),
            Value<String?> addressOverride = const Value.absent(),
            Value<bool> showDate = const Value.absent(),
            Value<bool> showCount = const Value.absent(),
            Value<bool> showFilterSummary = const Value.absent(),
            Value<bool> showBreederNumber = const Value.absent(),
            Value<bool> showDivider = const Value.absent(),
            Value<String?> footerTemplate = const Value.absent(),
            Value<bool> showPageNumbers = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PdfHeaderProfilesCompanion.insert(
            id: id,
            name: name,
            isDefault: isDefault,
            layout: layout,
            logoHash: logoHash,
            logoSize: logoSize,
            titleTemplate: titleTemplate,
            subtitleTemplate: subtitleTemplate,
            showAddressBlock: showAddressBlock,
            addressOverride: addressOverride,
            showDate: showDate,
            showCount: showCount,
            showFilterSummary: showFilterSummary,
            showBreederNumber: showBreederNumber,
            showDivider: showDivider,
            footerTemplate: footerTemplate,
            showPageNumbers: showPageNumbers,
            created: created,
            updated: updated,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PdfHeaderProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PdfHeaderProfilesTable,
    PdfHeaderProfileRow,
    $$PdfHeaderProfilesTableFilterComposer,
    $$PdfHeaderProfilesTableOrderingComposer,
    $$PdfHeaderProfilesTableAnnotationComposer,
    $$PdfHeaderProfilesTableCreateCompanionBuilder,
    $$PdfHeaderProfilesTableUpdateCompanionBuilder,
    (
      PdfHeaderProfileRow,
      BaseReferences<_$AppDatabase, $PdfHeaderProfilesTable,
          PdfHeaderProfileRow>
    ),
    PdfHeaderProfileRow,
    PrefetchHooks Function()>;
typedef $$HealthRecordsTableCreateCompanionBuilder = HealthRecordsCompanion
    Function({
  required String id,
  required String bird,
  required String kind,
  required DateTime date,
  Value<String?> name,
  Value<String?> dose,
  Value<double?> weightGrams,
  Value<DateTime?> endsAt,
  Value<String?> notes,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});
typedef $$HealthRecordsTableUpdateCompanionBuilder = HealthRecordsCompanion
    Function({
  Value<String> id,
  Value<String> bird,
  Value<String> kind,
  Value<DateTime> date,
  Value<String?> name,
  Value<String?> dose,
  Value<double?> weightGrams,
  Value<DateTime?> endsAt,
  Value<String?> notes,
  Value<DateTime?> created,
  Value<DateTime?> updated,
  Value<String?> workspaceId,
  Value<DateTime?> deleted,
  Value<int> rowid,
});

class $$HealthRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bird => $composableBuilder(
      column: $table.bird, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dose => $composableBuilder(
      column: $table.dose, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weightGrams => $composableBuilder(
      column: $table.weightGrams, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endsAt => $composableBuilder(
      column: $table.endsAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnFilters(column));
}

class $$HealthRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bird => $composableBuilder(
      column: $table.bird, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dose => $composableBuilder(
      column: $table.dose, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weightGrams => $composableBuilder(
      column: $table.weightGrams, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endsAt => $composableBuilder(
      column: $table.endsAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get created => $composableBuilder(
      column: $table.created, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updated => $composableBuilder(
      column: $table.updated, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deleted => $composableBuilder(
      column: $table.deleted, builder: (column) => ColumnOrderings(column));
}

class $$HealthRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get bird =>
      $composableBuilder(column: $table.bird, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<double> get weightGrams => $composableBuilder(
      column: $table.weightGrams, builder: (column) => column);

  GeneratedColumn<DateTime> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get created =>
      $composableBuilder(column: $table.created, builder: (column) => column);

  GeneratedColumn<DateTime> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);

  GeneratedColumn<String> get workspaceId => $composableBuilder(
      column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<DateTime> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$HealthRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HealthRecordsTable,
    HealthRecord,
    $$HealthRecordsTableFilterComposer,
    $$HealthRecordsTableOrderingComposer,
    $$HealthRecordsTableAnnotationComposer,
    $$HealthRecordsTableCreateCompanionBuilder,
    $$HealthRecordsTableUpdateCompanionBuilder,
    (
      HealthRecord,
      BaseReferences<_$AppDatabase, $HealthRecordsTable, HealthRecord>
    ),
    HealthRecord,
    PrefetchHooks Function()> {
  $$HealthRecordsTableTableManager(_$AppDatabase db, $HealthRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> bird = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> dose = const Value.absent(),
            Value<double?> weightGrams = const Value.absent(),
            Value<DateTime?> endsAt = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              HealthRecordsCompanion(
            id: id,
            bird: bird,
            kind: kind,
            date: date,
            name: name,
            dose: dose,
            weightGrams: weightGrams,
            endsAt: endsAt,
            notes: notes,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String bird,
            required String kind,
            required DateTime date,
            Value<String?> name = const Value.absent(),
            Value<String?> dose = const Value.absent(),
            Value<double?> weightGrams = const Value.absent(),
            Value<DateTime?> endsAt = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime?> created = const Value.absent(),
            Value<DateTime?> updated = const Value.absent(),
            Value<String?> workspaceId = const Value.absent(),
            Value<DateTime?> deleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              HealthRecordsCompanion.insert(
            id: id,
            bird: bird,
            kind: kind,
            date: date,
            name: name,
            dose: dose,
            weightGrams: weightGrams,
            endsAt: endsAt,
            notes: notes,
            created: created,
            updated: updated,
            workspaceId: workspaceId,
            deleted: deleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HealthRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $HealthRecordsTable,
    HealthRecord,
    $$HealthRecordsTableFilterComposer,
    $$HealthRecordsTableOrderingComposer,
    $$HealthRecordsTableAnnotationComposer,
    $$HealthRecordsTableCreateCompanionBuilder,
    $$HealthRecordsTableUpdateCompanionBuilder,
    (
      HealthRecord,
      BaseReferences<_$AppDatabase, $HealthRecordsTable, HealthRecord>
    ),
    HealthRecord,
    PrefetchHooks Function()>;
typedef $$WorkspacesTableCreateCompanionBuilder = WorkspacesCompanion Function({
  required String id,
  Value<int> rowid,
});
typedef $$WorkspacesTableUpdateCompanionBuilder = WorkspacesCompanion Function({
  Value<String> id,
  Value<int> rowid,
});

class $$WorkspacesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));
}

class $$WorkspacesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));
}

class $$WorkspacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);
}

class $$WorkspacesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkspacesTable,
    Workspace,
    $$WorkspacesTableFilterComposer,
    $$WorkspacesTableOrderingComposer,
    $$WorkspacesTableAnnotationComposer,
    $$WorkspacesTableCreateCompanionBuilder,
    $$WorkspacesTableUpdateCompanionBuilder,
    (Workspace, BaseReferences<_$AppDatabase, $WorkspacesTable, Workspace>),
    Workspace,
    PrefetchHooks Function()> {
  $$WorkspacesTableTableManager(_$AppDatabase db, $WorkspacesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkspacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkspacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkspacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkspacesCompanion(
            id: id,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<int> rowid = const Value.absent(),
          }) =>
              WorkspacesCompanion.insert(
            id: id,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WorkspacesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkspacesTable,
    Workspace,
    $$WorkspacesTableFilterComposer,
    $$WorkspacesTableOrderingComposer,
    $$WorkspacesTableAnnotationComposer,
    $$WorkspacesTableCreateCompanionBuilder,
    $$WorkspacesTableUpdateCompanionBuilder,
    (Workspace, BaseReferences<_$AppDatabase, $WorkspacesTable, Workspace>),
    Workspace,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BirdsTableTableManager get birds =>
      $$BirdsTableTableManager(_db, _db.birds);
  $$BreedingPairsTableTableManager get breedingPairs =>
      $$BreedingPairsTableTableManager(_db, _db.breedingPairs);
  $$BroodsTableTableManager get broods =>
      $$BroodsTableTableManager(_db, _db.broods);
  $$EggsTableTableManager get eggs => $$EggsTableTableManager(_db, _db.eggs);
  $$BirdImagesTableTableManager get birdImages =>
      $$BirdImagesTableTableManager(_db, _db.birdImages);
  $$ContactsTableTableManager get contacts =>
      $$ContactsTableTableManager(_db, _db.contacts);
  $$FinancesTableTableManager get finances =>
      $$FinancesTableTableManager(_db, _db.finances);
  $$FinanceCategoriesTableTableManager get financeCategories =>
      $$FinanceCategoriesTableTableManager(_db, _db.financeCategories);
  $$SpeciesTableTableTableManager get speciesTable =>
      $$SpeciesTableTableTableManager(_db, _db.speciesTable);
  $$CagesTableTableManager get cages =>
      $$CagesTableTableManager(_db, _db.cages);
  $$BirdColorsTableTableManager get birdColors =>
      $$BirdColorsTableTableManager(_db, _db.birdColors);
  $$PdfHeaderProfilesTableTableManager get pdfHeaderProfiles =>
      $$PdfHeaderProfilesTableTableManager(_db, _db.pdfHeaderProfiles);
  $$HealthRecordsTableTableManager get healthRecords =>
      $$HealthRecordsTableTableManager(_db, _db.healthRecords);
  $$WorkspacesTableTableManager get workspaces =>
      $$WorkspacesTableTableManager(_db, _db.workspaces);
}
