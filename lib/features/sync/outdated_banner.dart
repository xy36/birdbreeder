import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account_gate/gate_banner.dart';
import 'package:birdbreeder/services/platform/reload/page_reload.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Says below the app that the server refuses this version, so the sync has
/// stopped until it is updated (B-62, B-82).
///
/// It cannot be closed: without it the user would go on without noticing
/// that nothing reaches the other devices.
class OutdatedBanner extends StatelessWidget {
  /// Wraps [child].
  const OutdatedBanner({
    required this.child,
    this.sync,
    this.storeUrl,
    this.web = kIsWeb,
    this.onReload = reloadPage,
    this.onUpdate = _openStore,
    super.key,
  });

  /// The app.
  final Widget child;

  /// The device's sync; `null` in a build without a server.
  final SyncCubit? sync;

  /// Where the installed app is updated, if known.
  final Uri? storeUrl;

  /// Whether this is the web app, which updates by reloading.
  final bool web;

  /// Loads the new web version.
  final VoidCallback onReload;

  /// Opens the store page.
  final void Function(Uri url) onUpdate;

  static void _openStore(Uri url) =>
      unawaited(launchUrl(url, mode: LaunchMode.externalApplication));

  @override
  Widget build(BuildContext context) {
    final sync = this.sync;
    if (sync == null) return child;
    // The app stays the first child of the same column, so it keeps its
    // state when the banner appears.
    return Column(
      children: [
        Expanded(child: child),
        BlocSelector<SyncCubit, SyncState, bool>(
          bloc: sync,
          selector: (state) => state is SyncOutdated,
          builder: (context, outdated) =>
              outdated ? _banner(context) : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _banner(BuildContext context) {
    final tr = context.tr.account.online.sync;
    final storeUrl = this.storeUrl;
    if (web) {
      return GateBanner(
        message: tr.outdated_web,
        action: tr.reload,
        onAction: onReload,
      );
    }
    return GateBanner(
      message: tr.outdated,
      action: tr.update,
      onAction: storeUrl == null ? null : () => onUpdate(storeUrl),
    );
  }
}
