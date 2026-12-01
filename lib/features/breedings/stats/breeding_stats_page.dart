import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/breedings/stats/domain/breeding_stats.dart';
import 'package:birdbreeder/features/breedings/stats/widgets/tally_rates.dart';
import 'package:birdbreeder/features/home/widgets/pair_label.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/app_filter_chip.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';
import 'package:birdbreeder/shared/widgets/floating_header_scroll_view.dart';
import 'package:intl/intl.dart';

/// How successful the pairs are: totals and rates of a season, then every
/// pair ranked by the young it raised.
@RoutePage()
class BreedingStatsPage extends StatefulWidget {
  /// Creates the statistics page.
  const BreedingStatsPage({super.key});

  @override
  State<BreedingStatsPage> createState() => _BreedingStatsPageState();
}

class _BreedingStatsPageState extends State<BreedingStatsPage> {
  /// The season shown, or null for every season. Starts on the latest
  /// season with clutches, since that is what a breeder checks most.
  int? _year;
  bool _yearChosen = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BirdBreederCubit, BirdBreederState>(
      builder: (context, state) {
        final stats = BreedingStats.from(state.birdBreederResources);
        final years = stats.years;
        final year = _yearChosen ? _year : years.firstOrNull;
        return Scaffold(
          body: FloatingHeaderScrollView(
            header: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  title: Text(context.tr.stats.title),
                  centerTitle: false,
                ),
                if (years.isNotEmpty)
                  _SeasonChips(
                    years: years,
                    selected: year,
                    onSelected: (y) => setState(() {
                      _year = y;
                      _yearChosen = true;
                    }),
                  ),
              ],
            ),
            slivers: [
              if (stats.isEmpty)
                SliverToBoxAdapter(
                  child: EmptyState(
                    icon: AppIcons.stats,
                    title: context.tr.stats.empty.title,
                    message: context.tr.stats.empty.body,
                  ),
                )
              else
                _Results(stats: stats, year: year),
            ],
          ),
        );
      },
    );
  }
}

/// Season filter: one chip per year with clutches, then "all".
class _SeasonChips extends StatelessWidget {
  const _SeasonChips({
    required this.years,
    required this.selected,
    required this.onSelected,
  });

  final List<int> years;
  final int? selected;
  final ValueChanged<int?> onSelected;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tr = context.tr.breeding_pairs.year_filter;
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 6, top: 7),
            child: Text(
              tr.label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
                color: cs.onSurfaceVariant,
              ),
            ),
          ),
          for (final year in years)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: AppFilterChip(
                label: '$year',
                selected: selected == year,
                onTap: () => onSelected(year),
              ),
            ),
          AppFilterChip(
            label: tr.all,
            selected: selected == null,
            onTap: () => onSelected(null),
          ),
        ],
      ),
    );
  }
}

/// Summary card, ranked pairs and the note on how rates are counted.
class _Results extends StatelessWidget {
  const _Results({required this.stats, required this.year});

  final BreedingStats stats;
  final int? year;

  @override
  Widget build(BuildContext context) {
    final pairs = stats.pairs(year: year);
    final cs = Theme.of(context).colorScheme;
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
      sliver: SliverList.list(
        children: [
          _SummaryCard(tally: stats.total(year: year)),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              context.tr.stats.pairs.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
                color: cs.onSurfaceVariant,
              ),
            ),
          ),
          for (final (index, result) in pairs.indexed) ...[
            _PairCard(rank: index + 1, result: result),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              context.tr.stats.explainer,
              style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

/// The season at a glance: clutches, eggs, hatched and fledged, the three
/// rates and the young raised per clutch.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.tally});

  final BreedingTally tally;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.stats;
    final perClutch = tally.fledgedPerClutch;
    final locale = Localizations.localeOf(context).toString();
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Figure(value: tally.clutches, label: tr.kpi.clutches),
                _Figure(value: tally.laid, label: tr.kpi.laid),
                _Figure(value: tally.hatched, label: tr.kpi.hatched),
                _Figure(value: tally.fledged, label: tr.kpi.fledged),
              ],
            ),
            const SizedBox(height: 16),
            TallyRates(tally: tally),
            if (perClutch != null) ...[
              const SizedBox(height: 14),
              Text(
                tr.per_clutch(
                  Value: NumberFormat.decimalPatternDigits(
                    locale: locale,
                    decimalDigits: 1,
                  ).format(perClutch),
                ),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A large number over its label.
class _Figure extends StatelessWidget {
  const _Figure({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$value',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// One pair's season: rank, birds, clutches and eggs, young fledged and the
/// rates. Opens the pair.
class _PairCard extends StatelessWidget {
  const _PairCard({required this.rank, required this.result});

  final int rank;
  final PairResult result;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tr = context.tr.stats;
    final tally = result.tally;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.router.push(
          BreedingPairDetailsRoute(breedingPairId: result.pair.id),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    '$rank.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pairLabel(result.pair),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${tr.clutches(count: tally.clutches, Count: tally.clutches)}'
                          ' · ${tr.eggs(count: tally.laid, Count: tally.laid)}',
                          style: TextStyle(
                            fontSize: 12,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    tr.fledged(count: tally.fledged, Count: tally.fledged),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: cs.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TallyRates(tally: tally),
            ],
          ),
        ),
      ),
    );
  }
}
