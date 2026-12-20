import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Remembers which account this device syncs with, and the device's own id.
///
/// The link is set once the local Bestand has been uploaded or the server's
/// Bestand downloaded (package 4.2). Until then the device keeps its data to
/// itself, even while an account is signed in.
class SyncLink {
  /// Creates the store on [prefs]; [sharedBestand] names the shared Bestand
  /// whose link it keeps, `null` for the own one (B-91).
  SyncLink(this.prefs, {String? sharedBestand})
      : _userKey = sharedBestand == null
            ? 'sync_linked_user'
            : '$sharedUserKeyPrefix$sharedBestand';

  /// The start of the preference key that links a shared Bestand.
  static const sharedUserKeyPrefix = 'sync_linked_user:';

  /// The device's preferences.
  final SharedPreferences prefs;

  static const _deviceKey = 'sync_device_id';
  final String _userKey;

  /// The id this device signs its changes with; created on first use.
  String deviceId() {
    final stored = prefs.getString(_deviceKey);
    if (stored != null) return stored;
    final id = const Uuid().v7();
    prefs.setString(_deviceKey, id);
    return id;
  }

  /// The account this device syncs with, or `null`.
  String? get linkedUser => prefs.getString(_userKey);

  /// Links the device to [userId], or unlinks it with `null`.
  Future<void> setLinkedUser(String? userId) => userId == null
      ? prefs.remove(_userKey)
      : prefs.setString(_userKey, userId);
}
