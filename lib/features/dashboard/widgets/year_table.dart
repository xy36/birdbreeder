import 'package:birdbreeder/common_imports.dart';

/// The numbers behind a chart, one row per year, latest first.
///
/// The first column is the year; every other column is right-aligned so
/// digits line up. On a narrow screen the table scrolls sideways.
class YearTable extends StatelessWidget {
  /// Creates a table with [headers] over [rows] of the same length.
  const YearTable({required this.headers, required this.rows, super.key});

  /// Column titles, the year first.
  final List<String> headers;

  /// Cell texts, one list per year.
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (rows.isEmpty) {
      return Text(
        context.tr.dashboard.no_rows,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }
    final numbers = theme.textTheme.bodyMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowHeight: 36,
        dataRowMinHeight: 34,
        dataRowMaxHeight: 34,
        horizontalMargin: 4,
        columnSpacing: 20,
        headingTextStyle: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w700,
        ),
        columns: [
          for (final (index, header) in headers.indexed)
            DataColumn(label: Text(header), numeric: index > 0),
        ],
        rows: [
          for (final row in rows)
            DataRow(
              cells: [
                for (final (index, cell) in row.indexed)
                  DataCell(
                    Text(
                      cell,
                      style: index == 0
                          ? numbers?.copyWith(fontWeight: FontWeight.w700)
                          : numbers,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
