import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Shown when the data on this device belongs to another account than the
/// one that signed in, so the two never mix.
class ForeignDataPage extends StatefulWidget {
  /// Creates the page.
  const ForeignDataPage({
    required this.signOut,
    required this.removeData,
    super.key,
  });

  /// Signs out again and leaves the data as it is.
  final Future<void> Function() signOut;

  /// Removes the data and goes on with the signed-in account.
  final Future<void> Function() removeData;

  @override
  State<ForeignDataPage> createState() => _ForeignDataPageState();
}

class _ForeignDataPageState extends State<ForeignDataPage> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } on Object {
      if (mounted) context.snackError(context.tr.error.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.gate;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(tr.foreign_title)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Icon(AppIcons.warning, size: 48, color: scheme.error),
                const SizedBox(height: 16),
                Text(tr.foreign_body),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _busy ? null : () => _run(widget.signOut),
                  child: Text(tr.foreign_sign_out),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: _busy ? null : () => _run(widget.removeData),
                  child: Text(tr.foreign_remove),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
