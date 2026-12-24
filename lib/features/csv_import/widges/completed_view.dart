import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/csv_import/models/csv_import_result.dart';
import 'package:birdbreeder/features/csv_import/widges/failed_imports_list.dart';
import 'package:birdbreeder/features/csv_import/widges/summary_card.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds_offers.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/theme/app_colors.dart';

class CompletedView extends StatelessWidget {
  const CompletedView({
    required this.summary,
    required this.onReset,
    required this.showResourceStats,
    super.key,
  });

  final CsvImportSummary summary;
  final VoidCallback onReset;
  final bool showResourceStats;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final failedResults = summary.results
        .where((r) => !r.success && !r.skipped && r.errorMessage != null)
        .toList();
    final skippedResults = summary.results.where((r) => r.skipped).toList();

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(
              summary.failedImports == 0 ? AppIcons.checkCircle : AppIcons.info,
              size: 80,
              color: summary.failedImports == 0
                  ? c.statusSuccess
                  : c.statusWarning,
            ),
            const SizedBox(height: 24),
            Text(
              t.csv_import.completed,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            SummaryCard(
              summary: summary,
              showResourceStats: showResourceStats,
            ),
            ForeignBirdsImportCard(
              ids: {
                for (final result in summary.results)
                  if (result.createdBirdId case final id?) id,
              },
            ),
            if (failedResults.isNotEmpty) ...[
              const SizedBox(height: 24),
              FailedImportsList(
                title: t.csv_import.summary.failed_imports,
                results: failedResults,
                icon: AppIcons.errorIcon,
                iconColor: c.statusError,
              ),
            ],
            if (skippedResults.isNotEmpty) ...[
              const SizedBox(height: 16),
              FailedImportsList(
                title: t.csv_import.summary.skipped_entries,
                results: skippedResults,
                icon: AppIcons.warning,
                iconColor: c.statusWarning,
              ),
            ],
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: onReset,
              icon: const Icon(AppIcons.refresh),
              label: Text(t.csv_import.new_import),
            ),
          ],
        ),
      ),
    );
  }
}
