import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/breedings/breeding_pair_details/egg_lifecycle_sheet.dart';
import 'package:birdbreeder/features/home/domain/breeding_calendar.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';
import 'package:intl/intl.dart';

/// Upcoming hatch and fledge dates of all eggs, day by day.
///
/// Answers "what is due when?" instead of listing pairs: a week strip on top
/// marks the days with events and narrows the list to one day when tapped.
@RoutePage()
class BreedingCalendarPage extends StatefulWidget {
  const BreedingCalendarPage({super.key});

  @override
  State<BreedingCalendarPage> createState() => _BreedingCalendarPageState();
}

class _BreedingCalendarPageState extends State<BreedingCalendarPage> {
  /// The day the list is narrowed to; null shows every event.
  DateTime? _selectedDay;

  void _toggleDay(DateTime day) => setState(
        () => _selectedDay = _selectedDay == day ? null : day,
      );

  @override
  Widget build(BuildContext context) {
    final resources =
        context.watch<BirdBreederCubit>().state.birdBreederResources;
    final now = DateTime.now();
    final today = BreedingCalendar.dateOnly(now);
    final calendar = BreedingCalendar.from(resources, now: now);
    final selected = _selectedDay;
    final events = selected == null ? calendar.events : calendar.on(selected);

    return Scaffold(
      appBar: AppBar(
        leading: const AutoLeadingButton(),
        title: Text(context.tr.calendar.title),
      ),
      body: calendar.events.isEmpty
          ? EmptyState(
              icon: AppIcons.eventOutlined,
              title: context.tr.calendar.empty.title,
              message: context.tr.calendar.empty.body,
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                _WeekStrip(
                  today: today,
                  selected: selected,
                  hasEvents: (day) => calendar.on(day).isNotEmpty,
                  onTap: _toggleDay,
                ),
                const SizedBox(height: 20),
                if (events.isEmpty)
                  _DayEmpty(
                    onShowAll: () => setState(() => _selectedDay = null),
                  )
                else
                  for (final group in _groupByDay(events, today)) ...[
                    _DayHeader(label: group.label),
                    for (final event in group.events) _EventCard(event: event),
                    const SizedBox(height: 12),
                  ],
              ],
            ),
    );
  }

  /// Groups [events] into one section per day; everything before [today]
  /// goes into a single "overdue" section.
  List<({String label, List<BreedingEvent> events})> _groupByDay(
    List<BreedingEvent> events,
    DateTime today,
  ) {
    final tr = context.tr.calendar;
    final locale = Localizations.localeOf(context).toLanguageTag();
    String labelOf(DateTime date) => switch (date.difference(today).inDays) {
          < 0 => tr.overdue,
          0 => tr.today,
          1 => tr.tomorrow,
          _ => DateFormat.MMMMEEEEd(locale).format(date),
        };
    final groups = <String, List<BreedingEvent>>{};
    for (final event in events) {
      groups.putIfAbsent(labelOf(event.date), () => []).add(event);
    }
    return [
      for (final MapEntry(:key, :value) in groups.entries)
        (label: key, events: value),
    ];
  }
}

/// Seven tappable days starting today, dotted where something is due.
class _WeekStrip extends StatelessWidget {
  const _WeekStrip({
    required this.today,
    required this.selected,
    required this.hasEvents,
    required this.onTap,
  });

  final DateTime today;
  final DateTime? selected;
  final bool Function(DateTime day) hasEvents;
  final ValueChanged<DateTime> onTap;

  @override
  Widget build(BuildContext context) {
    final days = [
      for (var i = 0; i < 7; i++)
        DateTime(today.year, today.month, today.day + i),
    ];
    return Row(
      children: [
        for (final (index, day) in days.indexed) ...[
          if (index > 0) const SizedBox(width: 6),
          Expanded(
            child: _DayButton(
              day: day,
              selected: day == selected,
              marked: hasEvents(day),
              onTap: () => onTap(day),
            ),
          ),
        ],
      ],
    );
  }
}

class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.day,
    required this.selected,
    required this.marked,
    required this.onTap,
  });

  final DateTime day;
  final bool selected;
  final bool marked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final foreground = selected ? scheme.surface : scheme.onSurface;
    return Semantics(
      button: true,
      selected: selected,
      label: DateFormat.MMMMEEEEd(locale).format(day),
      excludeSemantics: true,
      child: Material(
        color: selected ? scheme.onSurface : scheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: selected
              ? BorderSide.none
              : BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 68,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  DateFormat.E(locale).format(day),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${day.day}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: marked ? scheme.tertiary : Colors.transparent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label.toUpperCase(),
        style: theme.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// One hatch or fledge date: what is due, for which egg and pair, and a
/// shortcut to record what actually happened.
class _EventCard extends StatelessWidget {
  const _EventCard({required this.event});

  final BreedingEvent event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tr = context.tr.calendar;
    final (title, icon, tint, ink) = switch (event.kind) {
      BreedingEventKind.hatch => (
          tr.hatch,
          AppIcons.hatchExpected,
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer,
        ),
      BreedingEventKind.fledge => (
          tr.fledge,
          AppIcons.fledged,
          scheme.secondaryContainer,
          scheme.onSecondaryContainer,
        ),
    };
    final pair = event.pair;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: AppSurfaces.card(context, radius: 16),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: pair == null
                ? null
                : () => context.router.push(
                      BreedingPairDetailsRoute(breedingPairId: pair.id),
                    ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: tint,
                    child: Icon(icon, size: 20, color: ink),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        DefaultTextStyle.merge(
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr.home.hatches
                                    .egg(Number: event.egg.number),
                              ),
                              PairTag(pair: pair),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => showEggLifecycleSheet(context, event.egg),
                    child: Text(tr.set_status),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DayEmpty extends StatelessWidget {
  const _DayEmpty({required this.onShowAll});

  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        const SizedBox(height: 24),
        Text(
          context.tr.calendar.day_empty,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        TextButton(
          onPressed: onShowAll,
          child: Text(context.tr.calendar.show_all),
        ),
      ],
    );
  }
}
