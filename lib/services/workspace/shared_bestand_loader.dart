import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:birdbreeder/services/workspace/workspace_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Builds the linker that fills [database] with the shared Bestand [id].
typedef SharedLinkerFactory = SyncLinker Function(
  AppDatabase database,
  WorkspaceService workspace,
  SyncLink link,
  String id,
);

/// Downloads a shared Bestand into its own database before the app switches
/// to it (B-91), so the app never starts on an empty Bestand.
class SharedBestandLoader {
  /// Creates the loader.
  SharedBestandLoader({
    required this.prefs,
    required this.linkerFor,
    AppDatabase Function(String name)? open,
  }) : open = open ?? _openNamed;

  static AppDatabase _openNamed(String name) => AppDatabase(name);

  /// The device's preferences.
  final SharedPreferences prefs;

  /// Builds the linker for a shared Bestand.
  final SharedLinkerFactory linkerFor;

  /// Opens a database by name next to the running one.
  final AppDatabase Function(String name) open;

  /// Makes sure the shared Bestand [id] is on this device for [userId].
  ///
  /// A Bestand already loaded for this account stays as it is; its sync
  /// catches up after the switch.
  Future<void> load(String id, String userId) async {
    final link = SyncLink(prefs, sharedBestand: id);
    final database = open(ActiveBestand.databaseNameFor(id));
    try {
      final workspace = WorkspaceService(database);
      if (link.linkedUser == userId && await workspace.id() == id) return;
      await linkerFor(database, workspace, link, id).adopt(userId);
    } finally {
      await database.close();
    }
  }

  /// Forgets the shared Bestand [id] on this device: it is no longer shown,
  /// no longer synced and its database goes on the next start.
  Future<void> forget(String id) async {
    await SyncLink(prefs, sharedBestand: id).setLinkedUser(null);
    await ActiveBestand(prefs).forget(id);
  }
}
