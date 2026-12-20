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
  static const _forgottenKey = 'forgotten_bestands';

  /// The name of the own Bestand's database.
  static const ownDatabaseName = 'birdbreeder';

  /// The id of the shared Bestand shown, or `null` for the own one.
  String? get sharedId => prefs.getString(_key);

  /// Whether a shared Bestand is shown.
  bool get isShared => sharedId != null;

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
    final forgotten = prefs.getStringList(_forgottenKey);
    if (forgotten != null && forgotten.contains(id)) {
      await prefs.setStringList(_forgottenKey, [...forgotten]..remove(id));
    }
  }

  /// Stops showing the shared Bestand [id] and marks its database for
  /// deletion, which happens on a start that does not open it.
  Future<void> forget(String id) async {
    if (sharedId == id) await select(null);
    final forgotten = {...?prefs.getStringList(_forgottenKey), id};
    await prefs.setStringList(_forgottenKey, forgotten.toList());
  }

  /// Deletes the databases of forgotten Bestände with [delete], except the
  /// one open now. A failed deletion is tried again on the next start.
  Future<void> deleteForgotten(
    Future<void> Function(String name) delete,
  ) async {
    final left = <String>[];
    for (final id in prefs.getStringList(_forgottenKey) ?? const <String>[]) {
      if (id == sharedId) continue;
      try {
        await delete(databaseNameFor(id));
      } on Object {
        left.add(id);
      }
    }
    await prefs.setStringList(_forgottenKey, left);
  }
}
