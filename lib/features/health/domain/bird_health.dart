import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';

/// A weighing reduced to what the weight chart needs.
typedef WeightPoint = ({DateTime date, double grams});

/// One bird's health history, read for display.
///
/// Built from all stored records; keeps only the bird's own entries,
/// newest first.
class BirdHealth {
  BirdHealth._(this.records);

  /// Collects the records of [birdId] from [all].
  factory BirdHealth.of(BirdId birdId, Iterable<HealthRecord> all) {
    final records = all.where((r) => r.birdId == birdId).toList()
      ..sort(_newestFirst);
    return BirdHealth._(records);
  }

  /// Every entry of the bird, newest first.
  final List<HealthRecord> records;

  static int _newestFirst(HealthRecord a, HealthRecord b) {
    final byDate = b.date.compareTo(a.date);
    if (byDate != 0) return byDate;
    return (b.created ?? b.date).compareTo(a.created ?? a.date);
  }

  /// Whether nothing has been recorded yet.
  bool get isEmpty => records.isEmpty;

  /// Weighings in time order, oldest first, as the chart draws them.
  List<WeightPoint> get weights => [
        for (final r in records.reversed)
          if (r.kind == HealthRecordKind.weight && r.weightGrams != null)
            (date: r.date, grams: r.weightGrams!),
      ];

  /// The most recent weighing, if any.
  WeightPoint? get latestWeight => weights.lastOrNull;

  /// Grams gained (positive) or lost since the weighing before the latest,
  /// or null with fewer than two weighings.
  double? get weightChange {
    final w = weights;
    if (w.length < 2) return null;
    return w.last.grams - w[w.length - 2].grams;
  }

  /// Medication courses running on [day].
  List<HealthRecord> activeMedication(DateTime day) =>
      records.where((r) => r.isActiveOn(day)).toList();

  /// The most recent vaccination, if any.
  HealthRecord? get lastVaccination =>
      records.where((r) => r.kind == HealthRecordKind.vaccination).firstOrNull;

  /// The entries of [kind], or all entries when [kind] is null.
  List<HealthRecord> ofKind(HealthRecordKind? kind) =>
      kind == null ? records : records.where((r) => r.kind == kind).toList();
}
