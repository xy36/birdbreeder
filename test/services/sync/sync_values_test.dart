import 'package:birdbreeder/services/sync/sync_values.dart';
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
}
