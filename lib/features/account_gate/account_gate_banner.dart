import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account_gate/account_gate_cubit.dart';
import 'package:birdbreeder/features/account_gate/gate_banner.dart';
import 'package:birdbreeder/services/write_lock.dart';

/// Shows below the app that the example Bestand is open or how long the
/// data can still be edited without an account, and explains refused
/// changes once that time is over.
class AccountGateBanner extends StatefulWidget {
  /// Creates the banner below [child].
  const AccountGateBanner({
    required this.gate,
    required this.lock,
    required this.onLeaveDemo,
    required this.onRegister,
    required this.child,
    super.key,
  });

  /// What the gate decided.
  final AccountGateOpen gate;

  /// Reports refused changes.
  final WriteLock lock;

  /// Ends the demo.
  final VoidCallback onLeaveDemo;

  /// Opens the registration.
  final VoidCallback onRegister;

  /// The app.
  final Widget child;

  @override
  State<AccountGateBanner> createState() => _AccountGateBannerState();
}

class _AccountGateBannerState extends State<AccountGateBanner> {
  late final StreamSubscription<void> _refusals;

  /// Hidden until the next start; the lock always shows.
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    _refusals = widget.lock.refusals.listen((_) {
      if (mounted) context.snackError(context.tr.gate.locked_refused);
    });
  }

  @override
  void dispose() {
    unawaited(_refusals.cancel());
    super.dispose();
  }

  Widget? _banner(BuildContext context) {
    final tr = context.tr.gate;
    if (widget.gate.demo) {
      return GateBanner(
        message: tr.demo_banner,
        action: tr.demo_leave,
        onAction: widget.onLeaveDemo,
      );
    }
    return switch (widget.gate.daysLeft) {
      null => null,
      0 => GateBanner(
          message: tr.locked_banner,
          action: tr.grace_register,
          onAction: widget.onRegister,
        ),
      _ when _closed => null,
      final days => GateBanner(
          message: tr.grace_banner(count: days, Count: days),
          action: tr.grace_register,
          onAction: widget.onRegister,
          onClose: () => setState(() => _closed = true),
        ),
    };
  }

  // The app stays the first child of the same column, so it keeps its state
  // when the banner comes or goes.
  @override
  Widget build(BuildContext context) => Column(
        children: [
          Expanded(child: widget.child),
          _banner(context) ?? const SizedBox.shrink(),
        ],
      );
}
