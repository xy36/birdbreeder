import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_record.freezed.dart';
part 'health_record.g.dart';

/// What a [HealthRecord] documents.
enum HealthRecordKind {
  /// A weighing; the weight is in [HealthRecord.weightGrams].
  weight,

  /// A medicine given, with an optional dose and last day of treatment.
  medication,

  /// A vaccination.
  vaccination,

  /// An illness or injury that was noticed or diagnosed.
  illness,

  /// Routine care such as clipping claws or a bath.
  care,
}

/// One entry in a bird's health history.
///
/// Every kind shares the same shape so the history reads as one timeline;
/// fields a kind does not use stay null.
@freezed
abstract class HealthRecord with _$HealthRecord {
  /// Creates a health record.
  const factory HealthRecord({
    required String id,
    required BirdId birdId,
    required HealthRecordKind kind,
    required DateTime date,

    /// Medicine, vaccine, diagnosis or care given.
    String? name,

    /// How much of the medicine, as the breeder writes it ("2 drops").
    String? dose,

    /// Body weight in grams, for [HealthRecordKind.weight].
    double? weightGrams,

    /// Last day of a medication course; null for a single dose.
    DateTime? endsAt,
    String? notes,
    DateTime? created,
    DateTime? updated,
  }) = _HealthRecord;

  const HealthRecord._();

  /// A new, unsaved record of [kind] for [birdId] on [date].
  factory HealthRecord.create({
    required BirdId birdId,
    required HealthRecordKind kind,
    required DateTime date,
  }) =>
      HealthRecord(id: '', birdId: birdId, kind: kind, date: date);

  /// Restores a record from its JSON form.
  factory HealthRecord.fromJson(Map<String, dynamic> json) =>
      _$HealthRecordFromJson(json);

  /// Whether this is a medication course still running on [day].
  bool isActiveOn(DateTime day) {
    if (kind != HealthRecordKind.medication) return false;
    final today = DateTime(day.year, day.month, day.day);
    final start = DateTime(date.year, date.month, date.day);
    final end = endsAt;
    if (today.isBefore(start)) return false;
    if (end == null) return today == start;
    return !today.isAfter(DateTime(end.year, end.month, end.day));
  }
}
