import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:birdbreeder/services/transfer/transfer_service.dart';

/// The links the app is opened with: on phones from the system through
/// `app_links` (the start link included), in the browser the page's own
/// address, where "Accept in the browser" lands on `/transfer/<code>`.
Stream<String> openedTransferCodes() {
  if (AppPlatform.isWeb) {
    final code = transferCodeFromWebAddress(Uri.base);
    return code == null ? const Stream.empty() : Stream.value(code);
  }
  return AppLinks()
      .uriLinkStream
      .map((uri) => transferCodeFrom(uri.toString()))
      .where((code) => code != null)
      .cast<String>();
}

/// Opens "Accept transfer" for every transfer link the app receives
/// (package 3.7).
///
/// Without a server in this build the link cannot be used; the user is told
/// to download the bird as a file on the transfer page instead.
class TransferLinkListener extends StatefulWidget {
  /// Creates the listener; [codes] and [canAccept] replace the real sources
  /// in tests.
  const TransferLinkListener({
    required this.appRouter,
    required this.child,
    this.codes,
    this.canAccept,
    super.key,
  });

  /// Router to open the page with; the listener sits above the navigator.
  final AppRouter appRouter;

  /// The rest of the app.
  final Widget child;

  /// Codes from opened links; [openedTransferCodes] if null.
  final Stream<String>? codes;

  /// Whether this build can accept transfers; true with a server.
  final bool? canAccept;

  @override
  State<TransferLinkListener> createState() => _TransferLinkListenerState();
}

class _TransferLinkListenerState extends State<TransferLinkListener> {
  StreamSubscription<String>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = (widget.codes ?? openedTransferCodes()).listen(_open);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  void _open(String code) {
    final canAccept = widget.canAccept ?? s1.isRegistered<TransferService>();
    if (!canAccept) {
      unawaited(
        s1<SnackbarService>().showInfo(t.transfer.link.no_account),
      );
      return;
    }
    unawaited(widget.appRouter.push(AcceptTransferRoute(code: code)));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
