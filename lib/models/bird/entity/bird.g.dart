// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bird.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Bird _$BirdFromJson(Map<String, dynamic> json) => _Bird(
      id: json['id'] as String,
      created: json['created'] == null
          ? null
          : DateTime.parse(json['created'] as String),
      updated: json['updated'] == null
          ? null
          : DateTime.parse(json['updated'] as String),
      ringNumber: json['ringNumber'] as String?,
      speciesId: json['speciesId'] as String?,
      colorId: json['colorId'] as String?,
      ownerId: json['ownerId'] as String?,
      breederId: json['breederId'] as String?,
      sex: $enumDecodeNullable(_$SexEnumMap, json['sex']) ?? Sex.unknown,
      fatherId: json['fatherId'] as String?,
      motherId: json['motherId'] as String?,
      cageId: json['cageId'] as String?,
      broodId: json['broodId'] as String?,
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
      saleStatus:
          $enumDecodeNullable(_$SaleStatusEnumMap, json['saleStatus']) ??
              SaleStatus.notForSale,
      listedAt: json['listedAt'] == null
          ? null
          : DateTime.parse(json['listedAt'] as String),
      soldAt: json['soldAt'] == null
          ? null
          : DateTime.parse(json['soldAt'] as String),
      askingPrice: (json['askingPrice'] as num?)?.toDouble(),
      finalPrice: (json['finalPrice'] as num?)?.toDouble(),
      boughtAt: json['boughtAt'] == null
          ? null
          : DateTime.parse(json['boughtAt'] as String),
      boughtPrice: (json['boughtPrice'] as num?)?.toDouble(),
      boughtFromId: json['boughtFromId'] as String?,
      soldToId: json['soldToId'] as String?,
      unknownLifecycle: json['unknownLifecycle'] as bool?,
      originBirdId: json['originBirdId'] as String?,
      originWorkspaceId: json['originWorkspaceId'] as String?,
      originBreeder: json['originBreeder'] as String?,
      isExternal: json['isExternal'] as bool? ?? false,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$BirdToJson(_Bird instance) => <String, dynamic>{
      'id': instance.id,
      'created': instance.created?.toIso8601String(),
      'updated': instance.updated?.toIso8601String(),
      'ringNumber': instance.ringNumber,
      'speciesId': instance.speciesId,
      'colorId': instance.colorId,
      'ownerId': instance.ownerId,
      'breederId': instance.breederId,
      'sex': _$SexEnumMap[instance.sex]!,
      'fatherId': instance.fatherId,
      'motherId': instance.motherId,
      'cageId': instance.cageId,
      'broodId': instance.broodId,
      'laidAt': instance.laidAt?.toIso8601String(),
      'hatchedAt': instance.hatchedAt?.toIso8601String(),
      'fledgedAt': instance.fledgedAt?.toIso8601String(),
      'bornAt': instance.bornAt?.toIso8601String(),
      'diedAt': instance.diedAt?.toIso8601String(),
      'deathCause': instance.deathCause,
      'saleStatus': _$SaleStatusEnumMap[instance.saleStatus]!,
      'listedAt': instance.listedAt?.toIso8601String(),
      'soldAt': instance.soldAt?.toIso8601String(),
      'askingPrice': instance.askingPrice,
      'finalPrice': instance.finalPrice,
      'boughtAt': instance.boughtAt?.toIso8601String(),
      'boughtPrice': instance.boughtPrice,
      'boughtFromId': instance.boughtFromId,
      'soldToId': instance.soldToId,
      'unknownLifecycle': instance.unknownLifecycle,
      'originBirdId': instance.originBirdId,
      'originWorkspaceId': instance.originWorkspaceId,
      'originBreeder': instance.originBreeder,
      'isExternal': instance.isExternal,
      'notes': instance.notes,
    };

const _$SexEnumMap = {
  Sex.male: 'male',
  Sex.female: 'female',
  Sex.unknown: 'unknown',
};

const _$SaleStatusEnumMap = {
  SaleStatus.notForSale: 'notForSale',
  SaleStatus.listed: 'listed',
  SaleStatus.reserved: 'reserved',
  SaleStatus.sold: 'sold',
};
