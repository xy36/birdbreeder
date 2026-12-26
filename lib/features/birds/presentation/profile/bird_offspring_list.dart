import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';

/// The offspring of a bird as compact rows: ring number on the left, color
/// and birth year on the right.
///
/// Shows the first few and the rest on request, so a prolific
/// bird does not push the other cards off the screen.
class BirdOffspringList extends StatefulWidget {
  /// Creates the list; a tap on a row calls [onOpen].
  const BirdOffspringList({
    required this.offspring,
    required this.onOpen,
    super.key,
  });

  /// The birds in the order they are shown.
  final List<Bird> offspring;

  /// Opens a bird.
  final ValueChanged<Bird> onOpen;

  @override
  State<BirdOffspringList> createState() => _BirdOffspringListState();
}

class _BirdOffspringListState extends State<BirdOffspringList> {
  static const _collapsedCount = 5;

  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bird.profile;
    final count = widget.offspring.length;
    // Hiding a single bird would save no room over the button.
    final collapsible = count > _collapsedCount + 1;
    final shown = collapsible && !_expanded
        ? widget.offspring.take(_collapsedCount)
        : widget.offspring;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final bird in shown)
          _OffspringRow(bird: bird, onTap: () => widget.onOpen(bird)),
        if (collapsible)
          TextButton(
            onPressed: () => setState(() => _expanded = !_expanded),
            child: Text(
              _expanded
                  ? tr.offspring_show_less
                  : tr.offspring_show_all(Count: count),
            ),
          ),
      ],
    );
  }
}

class _OffspringRow extends StatelessWidget {
  const _OffspringRow({required this.bird, required this.onTap});

  final Bird bird;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final details = [
      bird.colorResolved?.name,
      bird.effectiveBornAt?.year.toString(),
    ].nonNulls.where((part) => part.isNotEmpty).join(' · ');
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 44),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: scheme.surfaceContainer)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Flexible(
              flex: 3,
              fit: FlexFit.tight,
              child: BirdTag(bird: bird, style: theme.textTheme.bodyMedium),
            ),
            const SizedBox(width: 8),
            Flexible(
              flex: 2,
              fit: FlexFit.tight,
              child: Text(
                details,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ),
            Icon(AppIcons.chevronRight, size: 18, color: scheme.primary),
          ],
        ),
      ),
    );
  }
}
