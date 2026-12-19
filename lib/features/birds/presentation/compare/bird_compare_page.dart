import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/inbreeding_presentation.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';

/// One row of the comparison: its label and the value per bird.
typedef CompareRow = ({String label, List<String> values});

/// Several birds side by side, one column each (B-47).
///
/// Rows whose values differ are highlighted, so the differences between
/// birds that look alike in the list stand out. The birds are read again
/// from the [BirdBreederCubit], so edits made from here show up on return.
@RoutePage()
class BirdComparePage extends StatelessWidget {
  /// Compares the birds with [birdIds], in this order.
  const BirdComparePage({required this.birdIds, super.key});

  /// Ids of the birds to compare.
  final List<String> birdIds;

  /// The rows of the comparison for [birds].
  static List<CompareRow> rows(BuildContext context, List<Bird> birds) {
    final tr = context.tr;
    String ring(Bird? bird) => bird?.ringNumber ?? '';
    String status(Bird b) => [
          if (b.diedAt != null) '† ${b.diedAt.toDateFormat(context)}',
          if (b.saleStatus != SaleStatus.notForSale)
            b.saleStatus.getDisplayName(context),
        ].join(' · ');
    String inbreeding(Bird b) {
      final result = b.inbreedingResult;
      return result.hasInbreeding
          ? formatInbreedingPercent(result.percent)
          : '0 %';
    }

    CompareRow row(String label, String Function(Bird) value) =>
        (label: label, values: [for (final b in birds) value(b)]);
    return [
      row(tr.common.gender, (b) => b.sex.symbol),
      row(tr.common.species, (b) => b.speciesResolved?.name ?? ''),
      row(tr.common.color, (b) => b.colorResolved?.name ?? ''),
      row(tr.common.hatched, (b) => b.effectiveBornAt.toDateFormat(context)),
      row(tr.common.cage, (b) => b.cageResolved?.name ?? ''),
      row(tr.common.father, (b) => ring(b.fatherResolved)),
      row(tr.common.mother, (b) => ring(b.motherResolved)),
      row(
        tr.bird.profile.rows.breeder,
        (b) => b.breederResolved?.fullName ?? '',
      ),
      row(tr.common.owner, (b) => b.ownerResolved?.fullName ?? ''),
      row(tr.birds.table.status, status),
      row(tr.inbreeding.coefficient, inbreeding),
      row(
        tr.bird.profile.rows.offspring,
        (b) => b.childrenResolved.length.toString(),
      ),
      row(tr.common.notes, (b) => b.notes ?? ''),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final all = context.select(
      (BirdBreederCubit cubit) => cubit.state.birdBreederResources.birds,
    );
    final birds = [
      for (final id in birdIds)
        if (all.findById(id) case final bird?) bird,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr.birds.compare.title(N: birds.length)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: _CompareTable(birds: birds, rows: rows(context, birds)),
        ),
      ),
    );
  }
}

class _CompareTable extends StatelessWidget {
  const _CompareTable({required this.birds, required this.rows});

  final List<Bird> birds;
  final List<CompareRow> rows;

  static const _labelWidth = 150.0;
  static const _columnWidth = 200.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Table(
      defaultColumnWidth: const FixedColumnWidth(_columnWidth),
      columnWidths: const {0: FixedColumnWidth(_labelWidth)},
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      border: TableBorder(
        horizontalInside: BorderSide(color: scheme.outlineVariant),
      ),
      children: [
        TableRow(
          children: [
            const SizedBox.shrink(),
            for (final bird in birds) _BirdHeader(bird: bird),
          ],
        ),
        for (final row in rows)
          TableRow(
            decoration: row.values.toSet().length > 1
                ? BoxDecoration(color: scheme.secondaryContainer)
                : null,
            children: [
              _Cell(
                Text(
                  row.label,
                  style: text.labelLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              for (final value in row.values)
                _Cell(Text(value.isEmpty ? '—' : value)),
            ],
          ),
      ],
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell(this.child);

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: child,
      );
}

/// The bird's photo and ring number; tapping opens the bird.
class _BirdHeader extends StatelessWidget {
  const _BirdHeader({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final images = bird.imagesResolved;
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => context.router.push(BirdRoute(bird: bird)),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox.square(
                dimension: 96,
                child: images.isEmpty
                    ? ColoredBox(
                        color: scheme.surfaceContainerHighest,
                        child: Icon(
                          AppIcons.birdAvatar,
                          size: 40,
                          color: scheme.onSurfaceVariant,
                        ),
                      )
                    : HashImage(hash: images.first.hash, thumbnail: true),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              bird.ringNumber ?? '—',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
