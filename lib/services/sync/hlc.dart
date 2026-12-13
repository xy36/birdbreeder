/// Hybrid logical clock for per-field sync timestamps (B-15b).
///
/// A stamp reads `<milliseconds, 15 digits>:<counter, 5 digits>:<device>`.
/// The fixed widths let the server compare stamps as plain text, and the
/// device id breaks ties between two devices in the same millisecond.
library;

/// Issues stamps that only ever grow, even when the wall clock jumps back.
class Hlc {
  /// Starts the clock for [deviceId], resuming after [last] if given.
  Hlc(this.deviceId, {DateTime Function()? clock, String? last})
      : _clock = clock ?? DateTime.now {
    if (last != null) receive(last);
  }

  /// Identifies this device in every stamp it issues.
  final String deviceId;
  final DateTime Function() _clock;
  int _milliseconds = 0;
  int _counter = 0;

  /// The latest stamp issued or received.
  String get last => format(_milliseconds, _counter, deviceId);

  /// Returns a stamp newer than every stamp issued or received so far.
  String now() {
    final wall = _clock().toUtc().millisecondsSinceEpoch;
    if (wall > _milliseconds) {
      _milliseconds = wall;
      _counter = 0;
    } else {
      _counter++;
    }
    return last;
  }

  /// Moves the clock past [stamp], so the next [now] sorts after it.
  void receive(String stamp) {
    final (milliseconds, counter) = parse(stamp);
    if (milliseconds > _milliseconds ||
        (milliseconds == _milliseconds && counter > _counter)) {
      _milliseconds = milliseconds;
      _counter = counter;
    }
  }

  /// Builds the text form of a stamp.
  static String format(int milliseconds, int counter, String deviceId) =>
      '${milliseconds.toString().padLeft(15, '0')}:'
      '${counter.toString().padLeft(5, '0')}:$deviceId';

  /// Reads milliseconds and counter from a stamp.
  ///
  /// Throws a [FormatException] for anything that is not a stamp.
  static (int, int) parse(String stamp) {
    final parts = stamp.split(':');
    final milliseconds = parts.isNotEmpty ? int.tryParse(parts[0]) : null;
    final counter = parts.length > 1 ? int.tryParse(parts[1]) : null;
    if (parts.length < 3 || milliseconds == null || counter == null) {
      throw FormatException('Not a sync stamp', stamp);
    }
    return (milliseconds, counter);
  }
}
