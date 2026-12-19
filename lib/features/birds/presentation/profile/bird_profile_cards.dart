import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/birds/domain/bird_profile_facts.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/breeding/breeder_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/breeding/parent_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/identification_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/keeping_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/general/notes_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/purchase_and_sale/purchase_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/purchase_and_sale/sale_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/purchase_and_sale/sale_status_section.dart';
import 'package:birdbreeder/features/birds/presentation/add_or_edit/widgets/status_and_life_cycle/life_stage_section.dart';
import 'package:birdbreeder/features/birds/presentation/profile/bird_edit_sheet.dart';
import 'package:birdbreeder/features/health/domain/bird_health.dart';
import 'package:birdbreeder/features/health/widgets/health_record_sheet.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/adaptive_columns.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';
import 'package:intl/intl.dart';

/// Opens the trade fields (sale status, purchase, sale) in an edit sheet.
///
/// Shared by the trade card and the "Sell" quick action.
Future<void> openTradeSheet(BuildContext context) => openBirdEditSheet(
      context,
      title: context.tr.bird.profile.cards.trade,
      fields: (bird) => [
        SaleStatusSection(bird),
        if (bird.saleStatus != SaleStatus.notForSale) SaleSection(bird),
        PurchaseSection(bird),
      ],
    );

/// The topic cards of the bird profile, each with its own edit sheet; two
/// columns on wide screens.
class BirdProfileCards extends StatelessWidget {
  const BirdProfileCards({required this.bird, required this.facts, super.key});

  final Bird bird;
  final BirdProfileFacts facts;

  @override
  Widget build(BuildContext context) {
    return AdaptiveColumns(
      start: [
        _ProfileCard(bird: bird),
        _LineageCard(bird: bird, facts: facts),
        _BreedingCard(facts: facts),
        _LifeCard(bird: bird),
      ],
      end: [
        _HealthCard(bird: bird),
        _TradeCard(bird: bird, facts: facts),
        _NotesCard(bird: bird),
        _TimelineCard(facts: facts),
      ],
    );
  }
}

String _date(BuildContext context, DateTime? date) => date == null
    ? '—'
    : DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
        .format(date);

void _openBird(BuildContext context, Bird bird) =>
    context.router.push(BirdRoute(bird: bird));

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.children,
    this.onEdit,
    this.onAdd,
    this.addTooltip,
  });

  final String title;
  final List<Widget> children;
  final VoidCallback? onEdit;

  /// Adds an entry to the card's topic, shown as a plus next to the title.
  final VoidCallback? onAdd;
  final String? addTooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: AppSurfaces.card(context),
      padding: const EdgeInsets.fromLTRB(16, 6, 6, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    title.toUpperCase(),
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              if (onAdd != null)
                IconButton(
                  tooltip: addTooltip,
                  icon: const Icon(AppIcons.add, size: 20),
                  color: theme.colorScheme.primary,
                  onPressed: onAdd,
                ),
              if (onEdit != null)
                IconButton(
                  tooltip: context.tr.bird.profile.edit,
                  icon: const Icon(AppIcons.editOutlined, size: 20),
                  color: theme.colorScheme.primary,
                  onPressed: onEdit,
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value, {this.valueColor, this.onTap})
      : bird = null,
        sex = null;

  /// A row whose value is [bird] as a [BirdTag]; a tap opens the bird.
  _InfoRow.bird(BuildContext context, this.label, Bird this.bird, {this.sex})
      : value = '',
        valueColor = null,
        onTap = (() => _openBird(context, bird));

  final String label;
  final String value;
  final Color? valueColor;
  final VoidCallback? onTap;
  final Bird? bird;
  final Sex? sex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final row = Container(
      constraints: BoxConstraints(minHeight: onTap == null ? 36 : 44),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: scheme.surfaceContainer)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: bird == null
                ? Text(
                    value,
                    textAlign: TextAlign.end,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color:
                          valueColor ?? (onTap == null ? null : scheme.primary),
                    ),
                  )
                : Align(
                    alignment: Alignment.centerRight,
                    child: BirdTag(
                      bird: bird,
                      sex: sex,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: scheme.onSurface),
                    ),
                  ),
          ),
          if (onTap != null)
            Icon(AppIcons.chevronRight, size: 18, color: scheme.primary),
        ],
      ),
    );
    return onTap == null ? row : InkWell(onTap: onTap, child: row);
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bird.profile.rows;
    return _InfoCard(
      title: context.tr.bird.profile.cards.profile,
      onEdit: () => openBirdEditSheet(
        context,
        title: context.tr.bird.profile.cards.profile,
        fields: (bird) => [IdentificationSection(bird), KeepingSection(bird)],
      ),
      children: [
        _InfoRow(tr.ring, bird.ringNumber ?? '—'),
        _InfoRow(tr.species, bird.speciesResolved?.name ?? '—'),
        _InfoRow(tr.color, bird.colorResolved?.name ?? '—'),
        _InfoRow(
          tr.sex,
          '${bird.sex.symbol} ${bird.sex.getDisplayName(context)}',
          valueColor: bird.sex.colorOf(context),
        ),
        _InfoRow(tr.owner, bird.ownerResolved?.fullName ?? '—'),
        _InfoRow(tr.cage, bird.cageResolved?.name ?? '—'),
      ],
    );
  }
}

class _LineageCard extends StatelessWidget {
  const _LineageCard({required this.bird, required this.facts});

  final Bird bird;
  final BirdProfileFacts facts;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bird.profile.rows;
    final father = facts.father;
    final mother = facts.mother;
    return _InfoCard(
      title: context.tr.bird.profile.cards.lineage,
      onEdit: () => openBirdEditSheet(
        context,
        title: context.tr.bird.profile.cards.lineage,
        fields: (bird) => [ParentSection(bird), BreederSection(bird)],
      ),
      children: [
        if (father == null)
          _InfoRow(tr.father, '—')
        else
          _InfoRow.bird(context, tr.father, father, sex: Sex.male),
        if (mother == null)
          _InfoRow(tr.mother, '—')
        else
          _InfoRow.bird(context, tr.mother, mother, sex: Sex.female),
        _InfoRow(
          tr.grandparents,
          tr.grandparents_known(Known: facts.knownGrandparents),
        ),
        _InfoRow(tr.breeder, bird.breederResolved?.fullName ?? '—'),
        _InfoRow(
          context.tr.bird.sections.parent.full_pedigree,
          '',
          onTap: () => context.router.push(PedigreeRoute(bird: bird)),
        ),
      ],
    );
  }
}

class _BreedingCard extends StatelessWidget {
  const _BreedingCard({required this.facts});

  final BirdProfileFacts facts;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.bird.profile;
    final partner = facts.partner;
    final day = facts.runningBroodDay;
    return _InfoCard(
      title: tr.cards.breeding,
      children: [
        if (partner != null && day != null)
          _InfoRow.bird(context, tr.rows.partner, partner),
        _InfoRow(tr.broods, '${facts.broodCount}'),
        _InfoRow(tr.rows.offspring, '${facts.children.length}'),
        if (facts.children.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              tr.no_offspring,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final child in facts.children)
                  ActionChip(
                    label: BirdTag(
                      bird: child,
                      style: theme.textTheme.labelMedium,
                    ),
                    onPressed: () => _openBird(context, child),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _LifeCard extends StatelessWidget {
  const _LifeCard({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bird.profile;
    return _InfoCard(
      title: tr.cards.life,
      onEdit: () => openBirdEditSheet(
        context,
        title: tr.cards.life,
        fields: (bird) => [LifeStageSection(bird)],
      ),
      children: [
        _InfoRow(tr.rows.hatched, _date(context, bird.effectiveBornAt)),
        _InfoRow(tr.rows.fledged, _date(context, bird.fledgedAt)),
        if (bird.diedAt != null)
          _InfoRow(tr.rows.died, _date(context, bird.diedAt)),
        if (bird.diedAt != null && (bird.deathCause?.isNotEmpty ?? false))
          _InfoRow(context.tr.health.death_cause, bird.deathCause!),
      ],
    );
  }
}

class _TradeCard extends StatelessWidget {
  const _TradeCard({required this.bird, required this.facts});

  final Bird bird;
  final BirdProfileFacts facts;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.bird.profile;
    final money = context.money;
    String deal(String? who, DateTime? when, double? price) => [
          if (who != null) who,
          if (when != null) _date(context, when),
          if (price != null) money.format(price),
        ].join(' · ');
    return _InfoCard(
      title: tr.cards.trade,
      onEdit: () => openTradeSheet(context),
      children: [
        _InfoRow(tr.rows.status, bird.saleStatus.getDisplayName(context)),
        if (bird.saleStatus == SaleStatus.listed ||
            bird.saleStatus == SaleStatus.reserved)
          if (bird.askingPrice case final price?)
            _InfoRow(tr.rows.price, money.format(price)),
        if (bird.boughtAt != null || bird.boughtFromId != null)
          _InfoRow(
            tr.rows.bought,
            deal(
              bird.boughtFromResolved?.fullName,
              bird.boughtAt,
              bird.boughtPrice,
            ),
          ),
        if (bird.isSold)
          _InfoRow(
            tr.rows.sold,
            deal(bird.soldToResolved?.fullName, bird.soldAt, bird.finalPrice),
          ),
        _InfoRow(tr.rows.bookings, '${facts.bookings.length}'),
        if (facts.bookings.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              tr.no_bookings,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          )
        else
          for (final booking in facts.bookings)
            _InfoRow(
              '${_date(context, booking.date)} · ${booking.title}',
              money.format(booking.amount),
            ),
      ],
    );
  }
}

/// The latest weight, running treatments and last vaccination, with the
/// way into the full history.
class _HealthCard extends StatelessWidget {
  const _HealthCard({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.health;
    final records = context.select(
      (BirdBreederCubit c) => c.state.birdBreederResources.healthRecords,
    );
    final health = BirdHealth.of(bird.id, records);
    final latest = health.latestWeight;
    final change = health.weightChange;
    final vaccination = health.lastVaccination;
    final grams = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toLanguageTag(),
      decimalDigits: 1,
    );
    return _InfoCard(
      title: tr.title,
      onAdd: () => showHealthRecordSheet(context, birdId: bird.id),
      addTooltip: tr.add,
      children: [
        if (health.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              tr.card.none,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        if (latest != null)
          _InfoRow(
            tr.card.weight,
            [
              tr.grams(Value: grams.format(latest.grams)),
              if (change != null && change != 0)
                '(${change > 0 ? '+' : ''}${grams.format(change)})',
            ].join(' '),
          ),
        for (final course in health.activeMedication(DateTime.now()))
          _InfoRow(
            tr.active_course,
            [course.name, course.dose].nonNulls.join(' · '),
            valueColor: theme.colorScheme.tertiary,
          ),
        if (vaccination != null)
          _InfoRow(
            tr.card.vaccination,
            '${vaccination.name ?? ''} · ${_date(context, vaccination.date)}',
          ),
        if (!health.isEmpty)
          _InfoRow(
            tr.card.history,
            tr.entries(
              count: health.records.length,
              Count: health.records.length,
            ),
            onTap: () => context.router.push(BirdHealthRoute(bird: bird)),
          ),
      ],
    );
  }
}

class _NotesCard extends StatelessWidget {
  const _NotesCard({required this.bird});

  final Bird bird;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.bird.profile;
    final notes = bird.notes?.trim() ?? '';
    return _InfoCard(
      title: tr.cards.notes,
      onEdit: () => openBirdEditSheet(
        context,
        title: tr.cards.notes,
        fields: (bird) => [NotesSection(bird)],
      ),
      children: [
        Text(
          notes.isEmpty ? tr.no_notes : notes,
          style: notes.isEmpty
              ? theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant)
              : theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _TimelineCard extends StatelessWidget {
  const _TimelineCard({required this.facts});

  final BirdProfileFacts facts;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.bird.profile;
    return _InfoCard(
      title: tr.cards.timeline,
      children: [
        if (facts.timeline.isEmpty)
          Text(
            tr.timeline_empty,
            style: theme.textTheme.bodySmall
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        for (final (index, event) in facts.timeline.indexed)
          _TimelineEntry(
            event: event,
            last: index == facts.timeline.length - 1,
          ),
      ],
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({required this.event, required this.last});

  final BirdEvent event;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tr = context.tr.bird.profile.events;
    final other = event.other;
    final (title, dot) = switch (event.kind) {
      BirdEventKind.laid => (tr.laid, scheme.outline),
      BirdEventKind.hatched => (tr.hatched, scheme.tertiary),
      BirdEventKind.fledged => (tr.fledged, scheme.outline),
      BirdEventKind.bought => (
          other == null ? tr.bought : tr.bought_from(Name: other),
          scheme.primary,
        ),
      BirdEventKind.listed => (tr.listed, scheme.primary),
      BirdEventKind.sold => (
          other == null ? tr.sold : tr.sold_to(Name: other),
          scheme.primary,
        ),
      BirdEventKind.broodStarted => (
          other == null ? tr.brood : tr.brood_with(Partner: other),
          scheme.tertiary,
        ),
      BirdEventKind.died => (tr.died, scheme.error),
    };
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 16,
            child: Column(
              children: [
                const SizedBox(height: 5),
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
                ),
                if (!last)
                  Expanded(
                    child:
                        Container(width: 2, color: scheme.surfaceContainerHigh),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    _date(context, event.date),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
