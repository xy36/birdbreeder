import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/account_gate/account_gate_cubit.dart';
import 'package:birdbreeder/features/sync/link_sync_cubit.dart';
import 'package:birdbreeder/features/sync/link_sync_page.dart';
import 'package:birdbreeder/services/account/account_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';

/// Connects this device's Bestand with the account right after signing in.
///
/// Runs by itself and only asks where data could be lost: when both sides
/// have records.
class AutoLinkPage extends StatelessWidget {
  /// Creates the page for the account [userId].
  const AutoLinkPage({required this.userId, super.key});

  /// The signed-in account.
  final String userId;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => LinkSyncCubit(
          linker: s1<SyncLinker>(),
          userId: userId,
          onLinked: () => s1<SyncCubit>().syncNow(),
          automatic: true,
        )..load(),
        child: AutoLinkView(
          hasBackup: s1<SyncLinker>().backup != null,
          signOut: s1<AccountService>().signOut,
          settled: _breederShown,
        ),
      );

  /// Waits a moment until a downloaded breeder reached the screens, so the
  /// app does not flash the form for a new one.
  static Future<void> _breederShown() async {
    bool shown(BirdBreederState state) =>
        state.birdBreederResources.contacts.appUser != null;
    final records = s1<BirdBreederCubit>();
    if (shown(records.state)) return;
    await records.stream
        .firstWhere(shown)
        .timeout(const Duration(seconds: 1), onTimeout: () => records.state);
  }
}

/// The page body, separate so tests can provide the cubit.
class AutoLinkView extends StatelessWidget {
  /// Creates the view.
  const AutoLinkView({
    required this.hasBackup,
    required this.signOut,
    this.settled,
    super.key,
  });

  /// Whether the platform saves a backup before replacing data.
  final bool hasBackup;

  /// Signs the account out again.
  final Future<void> Function() signOut;

  /// Completes once the app shows the connected Bestand.
  final Future<void> Function()? settled;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final gate = context.read<AccountGateCubit>();
    return BlocListener<LinkSyncCubit, LinkSyncState>(
      listenWhen: (_, state) => state is LinkSyncDone,
      listener: (_, __) async {
        await settled?.call();
        gate.refresh();
      },
      child: SyncLinkView(
        hasBackup: hasBackup,
        title: tr.gate.linking_title,
        onDone: gate.refresh,
        // Data on the device stays usable; without any there is nothing to
        // open yet.
        onFailed: gate.hasLocalData()
            ? (label: tr.gate.later, run: gate.postpone)
            : (label: tr.account.online.sign_out, run: signOut),
      ),
    );
  }
}
