import 'package:birdbreeder/features/account/online/leave_account.dart';
import 'package:birdbreeder/features/account_gate/account_gate_cubit.dart';
import 'package:birdbreeder/features/account_gate/account_grace.dart';
import 'package:birdbreeder/features/account_gate/demo_mode.dart';
import 'package:birdbreeder/features/backup/restore_and_restart.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/sync_link.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/services/workspace/active_bestand.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The gate over the registered services.
AccountGateCubit createAccountGate() => AccountGateCubit(
      account: s1.isRegistered<AccountService>() ? s1<AccountService>() : null,
      link: s1.isRegistered<SyncLink>() ? s1<SyncLink>() : null,
      demo: DemoMode(s1<SharedPreferences>()),
      grace: AccountGrace(s1<SharedPreferences>()),
      lock: s1<WriteLock>(),
      hasLocalData: () => holdsRecords(
        s1<BirdBreederCubit>().state.birdBreederResources,
      ),
      leaveDemo: leaveDemo,
      showsShared: s1<ActiveBestand>().isShared,
    );

/// Whether [records] holds anything a user entered.
///
/// Not only the own breeder: without that contact the other records must
/// not be mistaken for an empty device either.
bool holdsRecords(BirdBreederResources records) =>
    records.contacts.isNotEmpty ||
    records.birds.isNotEmpty ||
    records.breedingPairs.isNotEmpty ||
    records.cages.isNotEmpty ||
    records.finances.isNotEmpty;

/// Removes the example Bestand and starts the app again.
Future<void> leaveDemo() async {
  await leaveAccount()?.call(removeData: true);
  await DemoMode(s1<SharedPreferences>()).setActive(active: false);
  await restartApp();
}

/// Removes another account's data from this device, after a backup where
/// the platform has one, and starts the app again.
Future<void> removeForeignData() async {
  await s1<SyncLinker>().backup?.call();
  await leaveAccount()?.call(removeData: true);
  await restartApp();
}
