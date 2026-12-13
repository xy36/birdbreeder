// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bird_passport.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PassportOptions _$PassportOptionsFromJson(Map<String, dynamic> json) =>
    _PassportOptions(
      lifecycle: json['lifecycle'] as bool? ?? true,
      brood: json['brood'] as bool? ?? true,
      health: json['health'] as bool? ?? true,
      images: json['images'] as bool? ?? true,
      notes: json['notes'] as bool? ?? false,
      generations: (json['generations'] as num?)?.toInt() ?? 3,
      ancestorDetail: $enumDecodeNullable(
              _$AncestorDetailEnumMap, json['ancestorDetail']) ??
          AncestorDetail.basic,
    );

Map<String, dynamic> _$PassportOptionsToJson(_PassportOptions instance) =>
    <String, dynamic>{
      'lifecycle': instance.lifecycle,
      'brood': instance.brood,
      'health': instance.health,
      'images': instance.images,
      'notes': instance.notes,
      'generations': instance.generations,
      'ancestorDetail': _$AncestorDetailEnumMap[instance.ancestorDetail]!,
    };

const _$AncestorDetailEnumMap = {
  AncestorDetail.basic: 'basic',
  AncestorDetail.full: 'full',
};

_PassportSeller _$PassportSellerFromJson(Map<String, dynamic> json) =>
    _PassportSeller(
      name: json['name'] as String,
      breederNumber: json['breederNumber'] as String?,
    );

Map<String, dynamic> _$PassportSellerToJson(_PassportSeller instance) =>
    <String, dynamic>{
      'name': instance.name,
      'breederNumber': instance.breederNumber,
    };

_PassportPrice _$PassportPriceFromJson(Map<String, dynamic> json) =>
    _PassportPrice(
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$PassportPriceToJson(_PassportPrice instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'currency': instance.currency,
    };

_PassportHealthRecord _$PassportHealthRecordFromJson(
        Map<String, dynamic> json) =>
    _PassportHealthRecord(
      kind: $enumDecode(_$HealthRecordKindEnumMap, json['kind']),
      date: DateTime.parse(json['date'] as String),
      name: json['name'] as String?,
      dose: json['dose'] as String?,
      weightGrams: (json['weightGrams'] as num?)?.toDouble(),
      endsAt: json['endsAt'] == null
          ? null
          : DateTime.parse(json['endsAt'] as String),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$PassportHealthRecordToJson(
        _PassportHealthRecord instance) =>
    <String, dynamic>{
      'kind': _$HealthRecordKindEnumMap[instance.kind]!,
      'date': instance.date.toIso8601String(),
      'name': instance.name,
      'dose': instance.dose,
      'weightGrams': instance.weightGrams,
      'endsAt': instance.endsAt?.toIso8601String(),
      'notes': instance.notes,
    };

const _$HealthRecordKindEnumMap = {
  HealthRecordKind.weight: 'weight',
  HealthRecordKind.medication: 'medication',
  HealthRecordKind.vaccination: 'vaccination',
  HealthRecordKind.illness: 'illness',
  HealthRecordKind.care: 'care',
};

_PassportBird _$PassportBirdFromJson(Map<String, dynamic> json) =>
    _PassportBird(
      originId: json['originId'] as String,
      originWorkspaceId: json['originWorkspaceId'] as String?,
      ringNumber: json['ringNumber'] as String?,
      speciesName: json['speciesName'] as String?,
      colorName: json['colorName'] as String?,
      sex: $enumDecodeNullable(_$SexEnumMap, json['sex']) ?? Sex.unknown,
      fatherOriginId: json['fatherOriginId'] as String?,
      motherOriginId: json['motherOriginId'] as String?,
      hatchYear: (json['hatchYear'] as num?)?.toInt(),
      laidAt: json['laidAt'] == null
          ? null
          : DateTime.parse(json['laidAt'] as String),
      hatchedAt: json['hatchedAt'] == null
          ? null
          : DateTime.parse(json['hatchedAt'] as String),
      fledgedAt: json['fledgedAt'] == null
          ? null
          : DateTime.parse(json['fledgedAt'] as String),
      bornAt: json['bornAt'] == null
          ? null
          : DateTime.parse(json['bornAt'] as String),
      diedAt: json['diedAt'] == null
          ? null
          : DateTime.parse(json['diedAt'] as String),
      deathCause: json['deathCause'] as String?,
      breederName: json['breederName'] as String?,
      bredBySeller: json['bredBySeller'] as bool? ?? false,
      notes: json['notes'] as String?,
      health: (json['health'] as List<dynamic>?)
              ?.map((e) =>
                  PassportHealthRecord.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PassportBirdToJson(_PassportBird instance) =>
    <String, dynamic>{
      'originId': instance.originId,
      'originWorkspaceId': instance.originWorkspaceId,
      'ringNumber': instance.ringNumber,
      'speciesName': instance.speciesName,
      'colorName': instance.colorName,
      'sex': _$SexEnumMap[instance.sex]!,
      'fatherOriginId': instance.fatherOriginId,
      'motherOriginId': instance.motherOriginId,
      'hatchYear': instance.hatchYear,
      'laidAt': instance.laidAt?.toIso8601String(),
      'hatchedAt': instance.hatchedAt?.toIso8601String(),
      'fledgedAt': instance.fledgedAt?.toIso8601String(),
      'bornAt': instance.bornAt?.toIso8601String(),
      'diedAt': instance.diedAt?.toIso8601String(),
      'deathCause': instance.deathCause,
      'breederName': instance.breederName,
      'bredBySeller': instance.bredBySeller,
      'notes': instance.notes,
      'health': instance.health.map((e) => e.toJson()).toList(),
      'images': instance.images,
    };

const _$SexEnumMap = {
  Sex.male: 'male',
  Sex.female: 'female',
  Sex.unknown: 'unknown',
};

_PassportManifest _$PassportManifestFromJson(Map<String, dynamic> json) =>
    _PassportManifest(
      format: (json['format'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      options:
          PassportOptions.fromJson(json['options'] as Map<String, dynamic>),
      appVersion: json['appVersion'] as String?,
      seller: json['seller'] == null
          ? null
          : PassportSeller.fromJson(json['seller'] as Map<String, dynamic>),
      price: json['price'] == null
          ? null
          : PassportPrice.fromJson(json['price'] as Map<String, dynamic>),
      checksums: (json['checksums'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
    );

Map<String, dynamic> _$PassportManifestToJson(_PassportManifest instance) =>
    <String, dynamic>{
      'format': instance.format,
      'createdAt': instance.createdAt.toIso8601String(),
      'options': instance.options.toJson(),
      'appVersion': instance.appVersion,
      'seller': instance.seller?.toJson(),
      'price': instance.price?.toJson(),
      'checksums': instance.checksums,
    };
