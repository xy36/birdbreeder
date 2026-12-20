import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/inbreeding_presentation.dart';

/// What the planning board shows, worked out once per build of the page.
class PlannerBoardData {
  /// Bundles the board's inputs.
  const PlannerBoardData({
    required this.stock,
    required this.byId,
    required this.paired,
    required this.inbreedingOf,
  });

  /// Own living birds of known sex that are not sold, by ring number.
  final List<Bird> stock;

  /// Every bird by id, to show the birds placed in a draft.
  final Map<String, Bird> byId;

  /// Ids of birds in an active breeding pair.
  final Set<String> paired;

  /// The inbreeding coefficient of offspring of a male and a female.
  final InbreedingResult Function(Bird male, Bird female) inbreedingOf;
}

/// The inbreeding coefficient as a small coloured pill.
class PlannerInbreedingChip extends StatelessWidget {
  /// Shows [result].
  const PlannerInbreedingChip({
    required this.result,
    this.large = false,
    super.key,
  });

  final InbreedingResult result;

  /// Whether to show the severity next to the percentage.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final color = result.severity.colorOf(context);
    final percent = formatInbreedingPercent(result.percent);
    final text =
        large ? '$percent · ${result.severity.label(context)}' : percent;
    return Semantics(
      label: context.tr.breeding_planner.inbreeding(Value: text),
      excludeSemantics: true,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: large ? 10 : 7,
          vertical: large ? 4 : 2,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: color.withValues(alpha: 0.5)),
        ),
        child: Text(
          text,
          style: (large
                  ? Theme.of(context).textTheme.labelLarge
                  : Theme.of(context).textTheme.labelSmall)
              ?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
    );
  }
}
