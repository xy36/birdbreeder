import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/breakpoints.dart';

/// The one way a detail page offers to add to itself, such as a new brood
/// to a pair or a health record to a bird.
///
/// On a phone it is a floating button within thumb reach. On wide screens a
/// floating button would sit in the far corner, away from the content, so
/// the action moves into the page header instead. Lists add through the
/// plus beside their search bar, and an empty section offers its action in
/// its empty state.
class DetailAddAction {
  /// An action labelled [label] that runs [onPressed].
  const DetailAddAction({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  /// Whether the action belongs in the header for [context].
  static bool inHeader(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= Breakpoints.expanded;

  /// The header button, or null where the floating button is used.
  Widget? header(BuildContext context) => inHeader(context)
      ? Padding(
          padding: const EdgeInsetsDirectional.only(end: 4),
          child: FilledButton.tonalIcon(
            onPressed: onPressed,
            icon: const Icon(AppIcons.add),
            label: Text(label),
          ),
        )
      : null;

  /// The floating button, or null where the header button is used.
  Widget? floating(BuildContext context) => inHeader(context)
      ? null
      : FloatingActionButton.extended(
          onPressed: onPressed,
          icon: const Icon(AppIcons.add),
          label: Text(label),
        );
}
