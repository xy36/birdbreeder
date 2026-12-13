import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_values.dart';
import 'package:drift/drift.dart' show DriftSqlType;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final hatched = DateTime.utc(2026, 3, 4, 5, 6, 7, 891);

  test('event dates travel as UTC text and come back as milliseconds', () {
    final server = toServerValue('hatched_at', hatched.millisecondsSinceEpoch);
    expect(server, '2026-03-04T05:06:07.891Z');
    expect(
      toLocalValue('hatched_at', '2026-03-04T05:06:07.891+00:00'),
      hatched.millisecondsSinceEpoch,
    );
  });

  test('bookkeeping stamps stay text in the local format', () {
    expect(
      toLocalValue('deleted', '2026-03-04T05:06:07.891+00:00'),
      '2026-03-04T05:06:07.891Z',
    );
    expect(
      toServerValue('updated', '2026-03-04T05:06:07.891Z'),
      '2026-03-04T05:06:07.891Z',
    );
  });

  test('booleans are 0/1 locally and true/false on the server', () {
    expect(toServerValue('is_external', 1), isTrue);
    expect(toLocalValue('is_external', false), 0);
  });

  test('other values and nulls pass unchanged', () {
    expect(toServerValue('ringnumber', 'DE 12'), 'DE 12');
    expect(toLocalValue('asking_price', 12.5), 12.5);
    expect(toLocalValue('died_at', null), isNull);
  });

  test('pair, brood and booking dates count as event dates', () {
    final start = DateTime.utc(2026, 3).millisecondsSinceEpoch;
    for (final column in ['start', 'end', 'date']) {
      expect(toServerValue(column, start), '2026-03-01T00:00:00.000Z');
      expect(toLocalValue(column, '2026-03-01T00:00:00+00:00'), start);
    }
  });

  test('every boolean column of the app converts', () {
    for (final column in ['is_app_user', 'endangered', 'reportable']) {
      expect(toServerValue(column, 1), isTrue);
      expect(toLocalValue(column, false), 0);
    }
  });

  test('every Drift date and boolean column has a conversion', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final missing = [
      for (final table in db.allTables)
        if (table.actualTableName != 'pdf_header_profiles')
          for (final column in table.$columns)
            if ((column.type == DriftSqlType.dateTime &&
                    toServerValue(column.name, 0) is! String) ||
                (column.type == DriftSqlType.bool &&
                    toServerValue(column.name, 1) != true))
              '${table.actualTableName}.${column.name}',
    ];
    expect(missing, isEmpty);
  });
}
