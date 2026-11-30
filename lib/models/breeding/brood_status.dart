import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';

enum BroodStatus {
  active,
  inactive,
  completed;

  IconData get iconData => switch (this) {
        inactive => AppIcons.broodStatusInactive,
        active => AppIcons.broodStatusActive,
        completed => AppIcons.broodStatusCompleted,
      };

  /// A running brood uses the brood accent; waiting and finished ones stay
  /// neutral so the running one stands out.
  Color colorOf(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return switch (this) {
      inactive => scheme.outline,
      active => scheme.tertiary,
      completed => scheme.onSurfaceVariant,
    };
  }
}
