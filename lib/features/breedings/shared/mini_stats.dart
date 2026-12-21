import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';

class MiniStats extends StatelessWidget {
  const MiniStats({
    required this.laid,
    required this.fertilized,
    required this.hatched,
    required this.fledged,
    super.key,
    this.expanded = false,
    this.boxed = true,
  });

  final int laid;
  final int fertilized;
  final int hatched;
  final int fledged;
  final bool expanded;

  /// Whether each count sits on its own tinted box; left off inside a card
  /// that already sits in a group, so boxes do not nest three deep.
  final bool boxed;

  /// Width per cell from which the full stage names fit.
  static const _fullLabelWidth = 80.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final full = expanded &&
            constraints.hasBoundedWidth &&
            constraints.maxWidth / 4 >= _fullLabelWidth;
        final names = context.tr.breeding_pairs.stats;
        String pick(String abbr, String label) => full ? label : abbr;
        final stats = [
          MiniStat(
            label: pick(names.abbr.laid, names.label.laid),
            tooltip: names.label.laid,
            value: laid,
            boxed: boxed,
            color: stageColor(context, EggStatus.laid),
          ),
          MiniStat(
            label: pick(names.abbr.fertilized, names.label.fertilized),
            tooltip: names.label.fertilized,
            value: fertilized,
            boxed: boxed,
            color: stageColor(context, EggStatus.fertilized),
          ),
          MiniStat(
            label: pick(names.abbr.hatched, names.label.hatched),
            tooltip: names.label.hatched,
            value: hatched,
            boxed: boxed,
            color: stageColor(context, EggStatus.hatched),
          ),
          MiniStat(
            label: pick(names.abbr.fledged, names.label.fledged),
            tooltip: names.label.fledged,
            value: fledged,
            boxed: boxed,
            color: stageColor(context, EggStatus.fledged),
          ),
        ];
        return Row(
          mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
          spacing: 4,
          children:
              expanded ? [for (final s in stats) Expanded(child: s)] : stats,
        );
      },
    );
  }
}

/// Color of a brood stage count, shared by every LG/BF/GS/AF display so the
/// stages read the same everywhere: neutral, then blue, green, dark green.
Color stageColor(BuildContext context, EggStatus stage) =>
    stage == EggStatus.laid
        ? Theme.of(context).colorScheme.onSurface
        : stage.chipColor(context);

class MiniStat extends StatelessWidget {
  const MiniStat({
    required this.label,
    required this.value,
    required this.color,
    super.key,
    this.tooltip,
    this.boxed = true,
  });

  final String label;
  final int value;
  final Color color;

  /// Full stage name, read by screen readers and shown on long press.
  final String? tooltip;

  /// Whether the count sits on a tinted box.
  final bool boxed;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isZero = value == 0;
    final cell = Container(
      constraints: const BoxConstraints(minWidth: 30),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
      decoration: boxed
          ? BoxDecoration(
              color: cs.surfaceContainer,
              borderRadius: BorderRadius.circular(6),
            )
          : null,
      child: Column(
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: cs.onSurfaceVariant,
              letterSpacing: 0.5,
            ),
          ),
          Text(
            '$value',
            style: TextStyle(
              fontFeatures: const [FontFeature.tabularFigures()],
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isZero ? cs.onSurfaceVariant : color,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
    if (tooltip == null) return cell;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        label: '$tooltip: $value',
        excludeSemantics: true,
        child: cell,
      ),
    );
  }
}
