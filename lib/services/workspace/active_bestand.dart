import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers which Bestand this device shows: its own or a shared one
/// (B-91).
///
/// Every Bestand has a local database of its own, so switching never mixes
/// records and the own Bestand stays untouched. The own one keeps the name
/// it always had, so existing installations open their data unchanged.
class ActiveBestand {
  /// Reads the choice from [prefs].
  ActiveBestand(this.prefs);

  /// The device's preferences.
  final SharedPreferences prefs;

  static const _key = 'active_bestand';

  /// The preference that lists the Bestände whose database is to be deleted.
  static const forgottenKey = 'forgotten_bestands';

  /// The name of the own Bestand's database.
  static const ownDatabaseName = 'birdbreeder';

  /// The id of the shared Bestand shown, or `null` for the own one.
  String? get sharedId => prefs.getString(_key);

  /// Whether a shared Bestand is shown.
  bool get isShared => sharedId != null;

  /// Whether [name] is the database of a Bestand of this app, the own one
  /// or a shared one.
  static bool isBestandDatabase(String name) =>
      name == ownDatabaseName || name.startsWith('$ownDatabaseName-');

  /// The shared Bestände whose database is on this device and not
  /// forgotten: the one shown and every one still linked to an account.
  Set<String> get sharedOnDevice {
    const prefix = SyncLink.sharedUserKeyPrefix;
    final forgotten = {...?prefs.getStringList(forgottenKey)};
    return {
      if (sharedId case final id?) id,
      for (final key in prefs.getKeys())
        if (key.startsWith(prefix)) key.substring(prefix.length),
    }.difference(forgotten);
  }

  /// The name of the database to open now.
  String get databaseName => databaseNameFor(sharedId);

  /// The database name of the shared Bestand [id], or of the own one.
  static String databaseNameFor(String? id) =>
      id == null ? ownDatabaseName : '$ownDatabaseName-$id';

  /// Shows the shared Bestand [id] from the next start on, or the own one.
  Future<void> select(String? id) async {
    if (id == null) {
      await prefs.remove(_key);
      return;
    }
    await prefs.setString(_key, id);
    final forgotten = prefs.getStringList(forgottenKey);
    if (forgotten != null && forgotten.contains(id)) {
      await prefs.setStringList(forgottenKey, [...forgotten]..remove(id));
    }
  }

  /// Stops showing the shared Bestand [id] and marks its database for
  /// deletion, which happens on a start that does not open it.
  Future<void> forget(String id) async {
    if (sharedId == id) await select(null);
    final forgotten = {...?prefs.getStringList(forgottenKey), id};
    await prefs.setStringList(forgottenKey, forgotten.toList());
  }

  /// Forgets every shared Bestand on this device and unlinks it, as when
  /// the account signs out here.
  Future<void> forgetAllShared() async {
    for (final id in sharedOnDevice) {
      await SyncLink(prefs, sharedBestand: id).setLinkedUser(null);
      await forget(id);
    }
  }

  /// Deletes the databases of forgotten Bestände with [delete], except the
  /// one open now. A failed deletion is tried again on the next start.
  Future<void> deleteForgotten(
    Future<void> Function(String name) delete,
  ) async {
    final left = <String>[];
    for (final id in prefs.getStringList(forgottenKey) ?? const <String>[]) {
      if (id == sharedId) continue;
      try {
        await delete(databaseNameFor(id));
      } on Object {
        left.add(id);
      }
    }
    await prefs.setStringList(forgottenKey, left);
  }
}
