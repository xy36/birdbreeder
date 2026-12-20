import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/dashboard/domain/yearly_report.dart';
import 'package:birdbreeder/features/dashboard/widgets/year_columns.dart';
import 'package:birdbreeder/features/dashboard/widgets/year_table.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';
import 'package:birdbreeder/theme/app_colors.dart';
import 'package:intl/intl.dart';

/// Breeding success, stock and finances year by year, each as a chart of
/// the recent years over a table of every year.
@RoutePage()
class DashboardPage extends StatelessWidget {
  /// Creates the dashboard.
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.dashboard;
    return Scaffold(
      appBar: SharedAppBarWithDrawer(title: tr.title),
      body: BlocBuilder<BirdBreederCubit, BirdBreederState>(
        builder: (context, state) {
          final report = YearlyReport.from(
            state.birdBreederResources,
            now: DateTime.now(),
          );
          if (report.isEmpty) {
            return EmptyState(
              icon: AppIcons.menuDashboard,
              title: tr.empty.title,
              message: tr.empty.body,
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
            children: [
              _BreedingSection(report: report),
              const SizedBox(height: 16),
              _StockSection(report: report),
              const SizedBox(height: 16),
              _MoneySection(report: report),
            ],
          );
        },
      ),
    );
  }
}

/// How many years the charts show; the tables list them all.
const int _chartYears = 10;

List<int> _recent(YearlyReport report) => report.years.length > _chartYears
    ? report.years.sublist(report.years.length - _chartYears)
    : report.years;

/// Young fledged per year, then the counts and rates of every season.
class _BreedingSection extends StatelessWidget {
  const _BreedingSection({required this.report});

  final YearlyReport report;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final color = Theme.of(context).colorScheme.primary;
    final percent = NumberFormat.percentPattern(
      Localizations.localeOf(context).toString(),
    );
    String rate(double? value) => value == null ? '–' : percent.format(value);
    return _Section(
      icon: AppIcons.stats,
      title: tr.dashboard.breeding,
      chartTitle: tr.dashboard.breeding_chart,
      report: report,
      columns: [
        for (final year in _recent(report))
          if (report.breeding(year).fledged case final fledged)
            (
              year: year,
              value: fledged.toDouble(),
              label: '$fledged',
              color: color,
            ),
      ],
      table: YearTable(
        headers: [
          tr.dashboard.column.year,
          tr.stats.kpi.clutches,
          tr.stats.kpi.laid,
          tr.stats.kpi.hatched,
          tr.stats.kpi.fledged,
          tr.stats.rate.fertility,
          tr.stats.rate.hatch,
          tr.stats.rate.rearing,
        ],
        rows: [
          for (final year in report.years.reversed)
            if (report.breeding(year) case final t when !t.isEmpty)
              [
                '$year',
                '${t.clutches}',
                '${t.laid}',
                '${t.hatched}',
                '${t.fledged}',
                rate(t.fertilityRate),
                rate(t.hatchRate),
                rate(t.rearingRate),
              ],
        ],
      ),
    );
  }
}

/// Stock at each year's end, then arrivals and departures per year.
class _StockSection extends StatelessWidget {
  const _StockSection({required this.report});

  final YearlyReport report;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.dashboard;
    final color = Theme.of(context).colorScheme.primary;
    final years = [for (final year in report.years) report.stock(year)];
    return _Section(
      icon: AppIcons.menuBirds,
      title: tr.stock,
      chartTitle: tr.stock_chart,
      note: tr.stock_note,
      report: report,
      columns: [
        for (final s in years)
          if (_recent(report).contains(s.year))
            (
              year: s.year,
              value: s.stockAtEnd.toDouble(),
              label: '${s.stockAtEnd}',
              color: color,
            ),
      ],
      table: YearTable(
        headers: [
          tr.column.year,
          tr.column.bred,
          tr.column.bought,
          tr.column.sold,
          tr.column.died,
          tr.column.stock,
        ],
        rows: [
          for (final s in years.reversed)
            [
              '${s.year}',
              '${s.bred}',
              '${s.bought}',
              '${s.sold}',
              '${s.died}',
              '${s.stockAtEnd}',
            ],
        ],
      ),
    );
  }
}

/// The balance of each year, then income, expenses and balance per year.
class _MoneySection extends StatelessWidget {
  const _MoneySection({required this.report});

  final YearlyReport report;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.dashboard;
    final money = context.money;
    final colors = context.appColors;
    return _Section(
      icon: AppIcons.menuFinances,
      title: tr.money,
      chartTitle: tr.money_chart,
      report: report,
      columns: [
        for (final year in _recent(report))
          if (report.money(year) case final m)
            (
              year: year,
              value: m.income - m.expense,
              label: money.signed(m.income - m.expense, decimals: false),
              color: m.income >= m.expense ? colors.income : colors.expense,
            ),
      ],
      table: YearTable(
        headers: [
          tr.column.year,
          tr.column.income,
          tr.column.expense,
          tr.column.balance,
        ],
        rows: [
          for (final year in report.years.reversed)
            if (report.money(year) case final m
                when m.income != 0 || m.expense != 0)
              [
                '$year',
                money.format(m.income),
                money.format(m.expense),
                money.signed(m.income - m.expense),
              ],
        ],
      ),
    );
  }
}

/// A card with a heading, the chart of the recent years, an optional note
/// and the table of every year.
class _Section extends StatelessWidget {
  const _Section({
    required this.icon,
    required this.title,
    required this.chartTitle,
    required this.report,
    required this.columns,
    required this.table,
    this.note,
  });

  final IconData icon;
  final String title;
  final String chartTitle;
  final YearlyReport report;
  final List<YearColumn> columns;
  final YearTable table;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final caption = report.years.length > _chartYears
        ? '$chartTitle · '
            '${context.tr.dashboard.chart_years(Count: _chartYears)}'
        : chartTitle;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: cs.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              caption,
              style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            YearColumns(columns: columns),
            const SizedBox(height: 12),
            table,
            if (note case final note?) ...[
              const SizedBox(height: 8),
              Text(
                note,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
