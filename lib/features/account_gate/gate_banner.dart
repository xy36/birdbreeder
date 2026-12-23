import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';

/// A bar below the app that says what is special about the shown data, with
/// the way to an own account.
class GateBanner extends StatelessWidget {
  /// Creates the bar.
  const GateBanner({
    required this.message,
    required this.action,
    required this.onAction,
    this.onClose,
    super.key,
  });

  /// What the user should know.
  final String message;

  /// The label of the button.
  final String action;

  /// Runs when the button is tapped; without it there is no button.
  final VoidCallback? onAction;

  /// Hides the bar; without it the bar stays.
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final onClose = this.onClose;
    return Material(
      color: scheme.tertiaryContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(color: scheme.onTertiaryContainer),
                ),
              ),
              if (onAction != null) ...[
                const SizedBox(width: 8),
                FilledButton(onPressed: onAction, child: Text(action)),
              ],
              if (onClose != null)
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  color: scheme.onTertiaryContainer,
                  icon: const Icon(AppIcons.close),
                  onPressed: onClose,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
