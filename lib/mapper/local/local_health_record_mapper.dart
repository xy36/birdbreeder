import 'package:auto_mappr_annotation/auto_mappr_annotation.dart';
import 'package:birdbreeder/mapper/local/local_health_record_mapper.auto_mappr.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;

/// Maps health records between the domain model and the Drift row.
@AutoMappr([
  MapType<HealthRecord, local_db.HealthRecord>(
    fields: [
      Field('bird', from: 'birdId'),
      Field('kind', custom: LocalHealthRecordMapper.mapKind),
    ],
  ),
  MapType<local_db.HealthRecord, HealthRecord>(
    fields: [
      Field('birdId', from: 'bird'),
      Field('kind', custom: LocalHealthRecordMapper.mapKindFromName),
    ],
  ),
])
class LocalHealthRecordMapper extends $LocalHealthRecordMapper {
  /// Stores the kind by name.
  static String mapKind(HealthRecord r) => r.kind.name;

  /// Reads the kind back; an unknown name (from a newer app) becomes care.
  static HealthRecordKind mapKindFromName(local_db.HealthRecord r) =>
      HealthRecordKind.values.asNameMap()[r.kind] ?? HealthRecordKind.care;
}
