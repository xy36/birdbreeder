import 'package:birdbreeder/features/account/online/online_account_cubit.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/image_sync_hub.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';

/// Whether this device syncs with the account [userId].
bool isLinkedTo(String userId) =>
    s1.isRegistered<SyncLink>() && s1<SyncLink>().linkedUser == userId;

/// Separates the device from the account before signing out (B-18).
///
/// Also a device that never synced gets a new Bestand id, so another
/// account can link its data later.
LeaveAccount? leaveAccount() {
  if (!s1.isRegistered<SyncLinker>()) return null;
  return ({required removeData}) async {
    s1<SyncCubit>().disconnect();
    if (s1.isRegistered<ImageSyncHub>()) s1<ImageSyncHub>().active = null;
    // The shared Bestände hold others' data, which must not stay (B-91).
    if (s1.isRegistered<ActiveBestand>()) {
      await s1<ActiveBestand>().forgetAllShared();
    }
    final linker = s1<SyncLinker>();
    if (!removeData) return linker.detach();
    await linker.remove();
    // Nothing references the photos any more; without the grace window
    // they go now instead of on a later start.
    await ImageStore.gc(const {}, grace: Duration.zero);
  };
}
