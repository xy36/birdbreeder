import 'package:birdbreeder/services/sync/hlc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('stamps grow while the wall clock stands still', () {
    final clock = Hlc('a', clock: () => DateTime.utc(2026));
    final first = clock.now();
    final second = clock.now();
    expect(second.compareTo(first), greaterThan(0));
    expect(
      first,
      Hlc.format(DateTime.utc(2026).millisecondsSinceEpoch, 0, 'a'),
    );
    expect(first.split(':').first, hasLength(15));
  });

  test('stamps grow when the wall clock jumps back', () {
    var now = DateTime.utc(2026, 1, 2);
    final clock = Hlc('a', clock: () => now);
    final before = clock.now();
    now = DateTime.utc(2026);
    expect(clock.now().compareTo(before), greaterThan(0));
  });

  test('a received stamp from a faster device is overtaken', () {
    final slow = Hlc('a', clock: () => DateTime.utc(2026));
    final fast = Hlc('b', clock: () => DateTime.utc(2027)).now();
    slow.receive(fast);
    expect(slow.now().compareTo(fast), greaterThan(0));
  });

  test('stamps compare as text in time order', () {
    final early = Hlc.format(999, 0, 'z');
    final late = Hlc.format(1000, 0, 'a');
    expect(early.compareTo(late), lessThan(0));
    expect(Hlc.parse(late), (1000, 0));
  });

  test('parse refuses text that is no stamp', () {
    expect(() => Hlc.parse('2026-01-01'), throwsFormatException);
  });
}
