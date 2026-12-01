// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HealthRecord _$HealthRecordFromJson(Map<String, dynamic> json) =>
    _HealthRecord(
      id: json['id'] as String,
      birdId: json['birdId'] as String,
      kind: $enumDecode(_$HealthRecordKindEnumMap, json['kind']),
      date: DateTime.parse(json['date'] as String),
      name: json['name'] as String?,
      dose: json['dose'] as String?,
      weightGrams: (json['weightGrams'] as num?)?.toDouble(),
      endsAt: json['endsAt'] == null
          ? null
          : DateTime.parse(json['endsAt'] as String),
      notes: json['notes'] as String?,
      created: json['created'] == null
          ? null
          : DateTime.parse(json['created'] as String),
      updated: json['updated'] == null
          ? null
          : DateTime.parse(json['updated'] as String),
    );

Map<String, dynamic> _$HealthRecordToJson(_HealthRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'birdId': instance.birdId,
      'kind': _$HealthRecordKindEnumMap[instance.kind]!,
      'date': instance.date.toIso8601String(),
      'name': instance.name,
      'dose': instance.dose,
      'weightGrams': instance.weightGrams,
      'endsAt': instance.endsAt?.toIso8601String(),
      'notes': instance.notes,
      'created': instance.created?.toIso8601String(),
      'updated': instance.updated?.toIso8601String(),
    };

const _$HealthRecordKindEnumMap = {
  HealthRecordKind.weight: 'weight',
  HealthRecordKind.medication: 'medication',
  HealthRecordKind.vaccination: 'vaccination',
  HealthRecordKind.illness: 'illness',
  HealthRecordKind.care: 'care',
};
