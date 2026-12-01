import 'package:birdbreeder/features/health/domain/bird_health.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:flutter_test/flutter_test.dart';

HealthRecord _record(
  String id,
  HealthRecordKind kind,
  DateTime date, {
  String bird = 'b1',
  double? grams,
  DateTime? endsAt,
  String? name,
}) =>
    HealthRecord(
      id: id,
      birdId: bird,
      kind: kind,
      date: date,
      weightGrams: grams,
      endsAt: endsAt,
      name: name,
    );

void main() {
  group('BirdHealth', () {
    final records = [
      _record('w1', HealthRecordKind.weight, DateTime(2026, 3), grams: 24),
      _record('w2', HealthRecordKind.weight, DateTime(2026, 5), grams: 26.5),
      _record('w3', HealthRecordKind.weight, DateTime(2026, 4), grams: 25),
      _record(
        'v1',
        HealthRecordKind.vaccination,
        DateTime(2026, 2),
        name: 'A',
      ),
      _record(
        'v2',
        HealthRecordKind.vaccination,
        DateTime(2026, 4, 10),
        name: 'B',
      ),
      _record(
        'other',
        HealthRecordKind.weight,
        DateTime(2026, 6),
        bird: 'b2',
        grams: 40,
      ),
    ];

    test('keeps only the bird, newest first', () {
      final health = BirdHealth.of('b1', records);
      expect(
        health.records.map((r) => r.id),
        ['w2', 'v2', 'w3', 'w1', 'v1'],
      );
    });

    test('weights run oldest first; change compares the last two', () {
      final health = BirdHealth.of('b1', records);
      expect(health.weights.map((w) => w.grams), [24, 25, 26.5]);
      expect(health.latestWeight?.grams, 26.5);
      expect(health.weightChange, 1.5);
      expect(health.lastVaccination?.name, 'B');
    });

    test('a single weighing has no change', () {
      final health = BirdHealth.of('b2', records);
      expect(health.latestWeight?.grams, 40);
      expect(health.weightChange, isNull);
    });
  });

  group('HealthRecord.isActiveOn', () {
    final course = _record(
      'm',
      HealthRecordKind.medication,
      DateTime(2026, 5, 10, 9),
      endsAt: DateTime(2026, 5, 14),
    );

    test('runs from the first through the last day', () {
      expect(course.isActiveOn(DateTime(2026, 5, 9, 23)), isFalse);
      expect(course.isActiveOn(DateTime(2026, 5, 10, 7)), isTrue);
      expect(course.isActiveOn(DateTime(2026, 5, 14, 22)), isTrue);
      expect(course.isActiveOn(DateTime(2026, 5, 15)), isFalse);
    });

    test('a single dose is active only on its day', () {
      final once = course.copyWith(endsAt: null);
      expect(once.isActiveOn(DateTime(2026, 5, 10, 20)), isTrue);
      expect(once.isActiveOn(DateTime(2026, 5, 11)), isFalse);
    });

    test('other kinds are never a running treatment', () {
      final care = course.copyWith(kind: HealthRecordKind.care);
      expect(care.isActiveOn(DateTime(2026, 5, 12)), isFalse);
    });
  });
}
