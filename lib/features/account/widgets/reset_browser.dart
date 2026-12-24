import 'package:birdbreeder/features/account/online/leave_account.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/browser_data/browser_data.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';

/// Deletes all data, photos and settings from this browser and starts the app
/// afresh.
///
/// The open databases are emptied rather than deleted: Safari keeps drift's
/// worker beyond a reload, and as long as that holds a database open, deleting
/// it waits, along with every attempt to open it again. The databases of
/// shared Bestände are not opened again; a later start deletes them.
Future<void> resetBrowser() async {
  stopSync();
  final active = s1<ActiveBestand>();
  if (active.isShared) {
    final own = AppDatabase();
    try {
      await own.clear();
    } finally {
      await own.close();
    }
  }
  await s1<AppDatabase>().clear();
  // Nothing references the photos any more.
  await ImageStore.gc(const {}, grace: Duration.zero);
  await active.forgetAllShared();
  clearSettingsAndReload(keep: {ActiveBestand.forgottenKey});
}
