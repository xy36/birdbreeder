import 'package:birdbreeder/common_imports.dart';

/// Says above the app that the example Bestand is shown, with the way to an
/// own account.
class DemoBanner extends StatelessWidget {
  /// Creates the banner over [child]; without [onLeave] it shows nothing.
  const DemoBanner({required this.onLeave, required this.child, super.key});

  /// Ends the demo; `null` outside of it.
  final VoidCallback? onLeave;

  /// The app.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final onLeave = this.onLeave;
    if (onLeave == null) return child;
    final tr = context.tr.gate;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Expanded(child: child),
        Material(
          color: scheme.tertiaryContainer,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      tr.demo_banner,
                      style: TextStyle(color: scheme.onTertiaryContainer),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(onPressed: onLeave, child: Text(tr.demo_leave)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
