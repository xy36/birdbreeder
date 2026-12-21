import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/health/domain/bird_health.dart';
import 'package:birdbreeder/features/health/widgets/health_kind_style.dart';
import 'package:birdbreeder/features/health/widgets/health_record_sheet.dart';
import 'package:birdbreeder/features/health/widgets/weight_chart.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/app_filter_chip.dart';
import 'package:birdbreeder/shared/widgets/buttons/detail_add_action.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';
import 'package:intl/intl.dart';

/// A bird's health history: the weight curve, running treatments and every
/// entry, newest first.
@RoutePage()
class BirdHealthPage extends StatefulWidget {
  /// Creates the health page of [bird].
  const BirdHealthPage({required this.bird, super.key});

  /// The bird whose history is shown.
  final Bird bird;

  @override
  State<BirdHealthPage> createState() => _BirdHealthPageState();
}

class _BirdHealthPageState extends State<BirdHealthPage> {
  HealthRecordKind? _filter;

  void _add([HealthRecordKind? kind]) => showHealthRecordSheet(
        context,
        birdId: widget.bird.id,
        kind: kind ?? _filter ?? HealthRecordKind.weight,
      );

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.health;
    final records = context.select(
      (BirdBreederCubit c) => c.state.birdBreederResources.healthRecords,
    );
    final health = BirdHealth.of(widget.bird.id, records);
    final kinds = {for (final r in health.records) r.kind};
    final filter = kinds.contains(_filter) ? _filter : null;
    final ring = widget.bird.ringNumber;
    final add =
        health.isEmpty ? null : DetailAddAction(label: tr.add, onPressed: _add);
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tr.title),
            if (ring != null && ring.isNotEmpty)
              Text(ring, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        actions: [
          if (add?.header(context) case final header?) header,
        ],
      ),
      floatingActionButton: add?.floating(context),
      body: health.isEmpty
          ? EmptyState(
              icon: AppIcons.health,
              title: tr.empty.title,
              message: tr.empty.body,
              actionLabel: tr.add,
              onAction: _add,
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              children: [
                if (health.weights.length >= 2) ...[
                  _WeightCard(health: health),
                  const SizedBox(height: 12),
                ],
                for (final course in health.activeMedication(DateTime.now()))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ActiveCourse(record: course),
                  ),
                if (kinds.length > 1) ...[
                  _KindFilter(
                    kinds: [
                      for (final k in HealthRecordKind.values)
                        if (kinds.contains(k)) k,
                    ],
                    selected: filter,
                    onSelected: (k) => setState(() => _filter = k),
                  ),
                  const SizedBox(height: 8),
                ],
                for (final record in health.ofKind(filter))
                  HealthRecordTile(record: record),
              ],
            ),
    );
  }
}

/// Latest weight, its change and the curve.
class _WeightCard extends StatelessWidget {
  const _WeightCard({required this.health});

  final BirdHealth health;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.health;
    final latest = health.latestWeight!;
    final change = health.weightChange;
    final format = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toLanguageTag(),
      decimalDigits: 1,
    );
    return Container(
      decoration: AppSurfaces.card(context),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            tr.chart_title.toUpperCase(),
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                tr.grams(Value: format.format(latest.grams)),
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 10),
              if (change != null)
                Text(
                  tr.change(
                    Value: '${change > 0 ? '+' : ''}'
                        '${format.format(change)}',
                  ),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          WeightChart(points: health.weights),
        ],
      ),
    );
  }
}

/// A medication course running today, highlighted above the history.
class _ActiveCourse extends StatelessWidget {
  const _ActiveCourse({required this.record});

  final HealthRecord record;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tr = context.tr.health;
    final end = record.endsAt;
    final until = end == null
        ? null
        : tr.until(
            Date: DateFormat.yMMMd(
              Localizations.localeOf(context).toLanguageTag(),
            ).format(end),
          );
    return Container(
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(AppIcons.healthMedication, color: scheme.onTertiaryContainer),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr.active_course,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: scheme.onTertiaryContainer,
                  ),
                ),
                Text(
                  [record.name, record.dose, until].nonNulls.join(' · '),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: scheme.onTertiaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "All" plus one chip per kind that has entries.
class _KindFilter extends StatelessWidget {
  const _KindFilter({
    required this.kinds,
    required this.selected,
    required this.onSelected,
  });

  final List<HealthRecordKind> kinds;
  final HealthRecordKind? selected;
  final ValueChanged<HealthRecordKind?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: AppFilterChip(
              label: context.tr.health.all,
              selected: selected == null,
              onTap: () => onSelected(null),
            ),
          ),
          for (final kind in kinds)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: AppFilterChip(
                label: kind.label(context),
                selected: selected == kind,
                onTap: () => onSelected(kind),
              ),
            ),
        ],
      ),
    );
  }
}

/// One entry of the history; opens the form to edit it.
class HealthRecordTile extends StatelessWidget {
  /// Shows [record].
  const HealthRecordTile({required this.record, super.key});

  /// The entry shown.
  final HealthRecord record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.health;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dates = DateFormat.yMMMd(locale);
    final accent = record.kind.accent(theme.colorScheme);
    final grams = record.weightGrams;
    final title = grams != null
        ? tr.grams(
            Value: NumberFormat.decimalPatternDigits(
              locale: locale,
              decimalDigits: 1,
            ).format(grams),
          )
        : record.name ?? record.kind.label(context);
    final end = record.endsAt;
    final subtitle = [
      dates.format(record.date),
      record.kind.label(context),
      record.dose,
      if (end != null) tr.until(Date: dates.format(end)),
    ].nonNulls.join(' · ');
    final notes = record.notes;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: CircleAvatar(
        backgroundColor: accent.withValues(alpha: 0.14),
        foregroundColor: accent,
        child: Icon(record.kind.icon, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(
        notes == null ? subtitle : '$subtitle\n$notes',
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
      isThreeLine: notes != null,
      onTap: () => showHealthRecordSheet(
        context,
        birdId: record.birdId,
        record: record,
      ),
    );
  }
}
