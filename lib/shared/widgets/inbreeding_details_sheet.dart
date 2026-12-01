import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/bird_color_extension.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/inbreeding_presentation.dart';

/// Opens the sheet that lists the shared ancestors behind [result].
Future<void> showInbreedingDetails(
  BuildContext context,
  InbreedingResult result,
) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => InbreedingDetailsSheet(result: result),
    );

/// Name of the pedigree column [generation] steps above a bird (0 = the
/// bird, 1 = parents, …), shared by the pedigree header and this sheet.
String pedigreeGenerationLabel(BuildContext context, int generation) {
  final p = context.tr.pedigree;
  final labels = [
    p.col_bird,
    p.col_parents,
    p.col_grandparents,
    p.col_greatgrandparents,
  ];
  return generation < labels.length ? labels[generation] : p.col_ancestors;
}

/// Shows the inbreeding coefficient and the shared ancestors that produce it.
class InbreedingDetailsSheet extends StatelessWidget {
  /// Creates the sheet for [result].
  const InbreedingDetailsSheet({required this.result, super.key});

  final InbreedingResult result;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final p = context.tr.pedigree;
    final tr = context.tr.inbreeding;
    final severityColor = result.severity.colorOf(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(AppIcons.warning, size: 18, color: severityColor),
                const SizedBox(width: 8),
                Text(
                  '${tr.coefficient}: '
                  '${formatInbreedingPercent(result.percent)}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(width: 8),
                Text(
                  result.severity.label(context),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: severityColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              p.inbreeding_explainer,
              style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Column(
              spacing: 4,
              children: [
                for (final path in result.paths) _InbreedingRow(path: path),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InbreedingRow extends StatelessWidget {
  const _InbreedingRow({required this.path});

  final InbreedingPath path;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final p = context.tr.pedigree;
    final tr = context.tr.inbreeding;
    final bird = path.ancestor;
    final sexColor = bird.sex.colorOf(context);
    final color = bird.colorResolved;
    final contributionPercent =
        formatInbreedingPercent(path.contribution * 100);

    return InkWell(
      onTap: () => context.router.push(BirdRoute(bird: bird)),
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 4,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              bird.sex.symbol,
              style: TextStyle(
                color: sexColor,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        bird.ringNumber ?? '—',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (color != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: color.swatch ?? Colors.transparent,
                            shape: BoxShape.circle,
                            border: Border.all(color: cs.outline),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          color.name ?? '—',
                          style: TextStyle(
                            fontSize: 11,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${p.via_father}: '
                    '${pedigreeGenerationLabel(context, path.sireGenerations + 1)}',
                    style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
                  ),
                  Text(
                    '${p.via_mother}: '
                    '${pedigreeGenerationLabel(context, path.damGenerations + 1)}',
                    style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  contributionPercent,
                  style: TextStyle(
                    fontFeatures: const [FontFeature.tabularFigures()],
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface,
                  ),
                ),
                Text(
                  tr.path_contribution,
                  style: TextStyle(fontSize: 9, color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
