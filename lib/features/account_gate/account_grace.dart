import 'package:shared_preferences/shared_preferences.dart';

/// The time a device with data from before the account requirement may go on
/// without an account (B-99).
class AccountGrace {
  /// Creates the store on [prefs]; [clock] is replaceable for tests.
  AccountGrace(this.prefs, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  /// The device's preferences.
  final SharedPreferences prefs;
  final DateTime Function() _clock;

  static const _key = 'account_grace_start';

  /// How long the data stays editable without an account.
  static const length = Duration(days: 30);

  /// Days left, rounded up; `0` once the time is over.
  ///
  /// The first call starts the time, so it counts from the update and not
  /// from the release.
  int daysLeft() {
    final now = _clock();
    var start = prefs.getInt(_key);
    if (start == null) {
      start = now.millisecondsSinceEpoch;
      prefs.setInt(_key, start);
    }
    final end = DateTime.fromMillisecondsSinceEpoch(start).add(length);
    final days = (end.difference(now).inMinutes / Duration.minutesPerDay);
    return days.ceil().clamp(0, length.inDays);
  }
}
