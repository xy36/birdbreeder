import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// How many active birds the plan of the shown Bestand allows (B-96).
///
/// Remembered on the device, so the limit also holds offline. It only keeps
/// new active birds from being added; what is there stays editable and
/// synced.
class BirdLimit {
  /// Creates the limit on [prefs]; it applies while [link] is linked.
  /// [sharedBestand] names the shared Bestand shown, `null` for the own one.
  BirdLimit(this.prefs, this.link, {String? sharedBestand})
      : _key = sharedBestand == null
            ? 'plan_bird_limit'
            : 'plan_bird_limit:$sharedBestand';

  /// The device's preferences.
  final SharedPreferences prefs;

  /// Tells whether the device belongs to an account.
  final SyncLink link;

  final String _key;

  /// The most active birds; `null` for no limit or before the server told.
  int? get max => link.linkedUser == null ? null : prefs.getInt(_key);

  /// Remembers the limit the server named, `null` for none.
  Future<void> save(int? limit) =>
      limit == null ? prefs.remove(_key) : prefs.setInt(_key, limit);
}
