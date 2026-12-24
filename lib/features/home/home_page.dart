import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/breedings/breeding_pair_details/egg_lifecycle_sheet.dart';
import 'package:birdbreeder/features/finances/widgets/add_finances_sheet.dart';
import 'package:birdbreeder/features/foreign_birds/foreign_birds_offers.dart';
import 'package:birdbreeder/features/home/domain/breeding_calendar.dart';
import 'package:birdbreeder/features/home/domain/home_summary.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/reminders/cubit/reminder_settings_cubit.dart';
import 'package:birdbreeder/features/reminders/domain/breeding_reminders.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/breakpoints.dart';
import 'package:birdbreeder/shared/widgets/bird_tag.dart';
import 'package:birdbreeder/shared/widgets/floating_header_scroll_view.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';
import 'package:birdbreeder/theme/app_colors.dart';
import 'package:birdbreeder/theme/app_surfaces.dart';
import 'package:intl/intl.dart';

/// The start page: what hatches next, the running broods and the stock.
@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final resources =
        context.watch<BirdBreederCubit>().state.birdBreederResources;
    final summary = HomeSummary.from(
      resources,
      appUserId: resources.contacts.appUser?.id,
      now: DateTime.now(),
      reminderSettings: context.watch<ReminderSettingsCubit>().state,
    );
    return Scaffold(
      body: FloatingHeaderScrollView(
        header: SharedAppBarWithDrawer(
          title: context.tr.menu.home.title,
          actions: [
            IconButton(
              tooltip: context.tr.calendar.title,
              icon: const Icon(AppIcons.eventOutlined),
              onPressed: () => _openCalendar(context),
            ),
          ],
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Hero(
                    firstName: resources.contacts.appUser?.firstName,
                    hatchesThisWeek: summary.hatchesThisWeek,
                    taskCount: summary.tasks.length,
                  ),
                  const ForeignBirdsHomeCard(),
                  const SizedBox(height: 20),
                  _HomeSections(summary: summary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The sections below the headline: one column on a phone, and on a wide
/// screen the daily work (tasks, broods) beside the overview (figures,
/// hatches, shortcuts).
class _HomeSections extends StatelessWidget {
  const _HomeSections({required this.summary});

  /// Narrowest width that shows two columns.
  static const double twoColumnsFrom = 820;

  static const double _gap = 20;

  final HomeSummary summary;

  @override
  Widget build(BuildContext context) {
    final hasBroods =
        summary.expectedHatches.isNotEmpty || summary.runningBroods.isNotEmpty;
    final tasks = summary.tasks.isEmpty
        ? null
        : _Section(
            header: _SectionHeader(
              icon: AppIcons.reminders,
              label: context.tr.home.tasks.title,
            ),
            child: _TaskList(tasks: summary.tasks),
          );
    final noBroods = hasBroods ? null : const _NoBroodsCard();
    final hatches = summary.expectedHatches.isEmpty
        ? null
        : _Section(
            header: _SectionHeader(
              icon: AppIcons.hatchExpected,
              label: context.tr.home.hatches.title,
              action: context.tr.home.hatches.calendar,
              onAction: () => _openCalendar(context),
            ),
            child: _HatchStrip(hatches: summary.expectedHatches),
          );
    final broods = summary.runningBroods.isEmpty
        ? null
        : _Section(
            header: _SectionHeader(
              icon: AppIcons.menuBreedings,
              label: context.tr.home.broods.title,
            ),
            child: _BroodList(broods: summary.runningBroods),
          );
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < twoColumnsFrom) {
          return _column([
            tasks,
            noBroods,
            hatches,
            broods,
            const _QuickActions(),
            _StatGrid(summary: summary),
          ]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: _gap,
          children: [
            Expanded(child: _column([tasks, noBroods, broods])),
            Expanded(
              child: _column([
                _StatGrid(summary: summary, maxColumns: 2),
                hatches,
                const _QuickActions(),
              ]),
            ),
          ],
        );
      },
    );
  }

  static Widget _column(List<Widget?> sections) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _gap,
        children: [
          for (final section in sections)
            if (section != null) section,
        ],
      );
}

/// A section header over its content.
class _Section extends StatelessWidget {
  const _Section({required this.header, required this.child});

  final Widget header;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [header, child],
      );
}

void _openCalendar(BuildContext context) =>
    context.router.push(const BreedingCalendarRoute());

void _openPair(BuildContext context, BreedingPair? pair) {
  if (pair == null) return;
  context.router.push(BreedingPairDetailsRoute(breedingPairId: pair.id));
}

/// Today's date over the one headline that matters most: how many chicks
/// are due this week, else how many nest tasks are open, else a greeting.
class _Hero extends StatelessWidget {
  const _Hero({
    required this.firstName,
    required this.hatchesThisWeek,
    required this.taskCount,
  });

  final String? firstName;
  final int hatchesThisWeek;
  final int taskCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final name = firstName?.trim() ?? '';
    final tr = context.tr.home;
    final headline = switch ((hatchesThisWeek, taskCount)) {
      (> 0, _) => tr.hero.hatches_week(
          count: hatchesThisWeek,
          Count: hatchesThisWeek,
        ),
      (_, > 0) => tr.hero.tasks(count: taskCount, Count: taskCount),
      _ when name.isEmpty => tr.greeting_anonymous,
      _ => tr.greeting(Name: name),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DateFormat.MMMMEEEEd(locale).format(DateTime.now()).toUpperCase(),
          style: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          headline,
          style: theme.textTheme.displaySmall?.copyWith(height: 1.1),
        ),
      ],
    );
  }
}

/// Section title with an optional text action on the right.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.icon,
    required this.label,
    this.action,
    this.onAction,
  });

  final IconData icon;
  final String label;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final action = this.action;
    return Row(
      children: [
        Expanded(child: AccountSectionLabel(icon: icon, label: label)),
        if (action != null && onAction != null)
          TextButton(onPressed: onAction, child: Text(action)),
      ],
    );
  }
}

/// Open nest tasks, one row per task, pair and due day.
class _TaskList extends StatelessWidget {
  const _TaskList({required this.tasks});

  final List<HomeTask> tasks;

  @override
  Widget build(BuildContext context) {
    return AccountCard(
      child: Column(
        children: [
          for (final (index, task) in tasks.indexed) ...[
            if (index > 0) const Divider(indent: 16, endIndent: 16),
            _TaskRow(task: task),
          ],
        ],
      ),
    );
  }
}

/// What to do, for which eggs of which pair, and how late it is. Tapping
/// opens the pair; a single egg also gets a shortcut to its status sheet,
/// where status and ring number are recorded.
class _TaskRow extends StatelessWidget {
  const _TaskRow({required this.task});

  final HomeTask task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tr = context.tr;
    final (label, icon) = switch (task.kind) {
      ReminderKind.candling => (
          tr.reminders.kind.candling,
          AppIcons.reminderCandling,
        ),
      ReminderKind.hatch => (tr.reminders.kind.hatch, AppIcons.hatchExpected),
      ReminderKind.ringing => (tr.reminders.kind.ringing, AppIcons.ringNumber),
      ReminderKind.fledge => (tr.reminders.kind.fledge, AppIcons.fledged),
    };
    final overdue = _today().difference(task.date).inDays;
    final due = overdue == 0
        ? tr.home.hatches.today
        : tr.home.hatches.overdue(count: overdue, Count: overdue);
    final eggs = tr.reminders.eggs(
      count: task.eggs.length,
      Numbers: task.eggs.map((e) => e.number).join(', '),
    );
    final singleEgg = task.eggs.length == 1 ? task.eggs.single : null;
    return InkWell(
      onTap: () => _openPair(context, task.pair),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 12, singleEgg == null ? 16 : 4, 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: scheme.tertiaryContainer,
              child: Icon(icon, size: 18, color: scheme.onTertiaryContainer),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: Text(
                          '$label · $eggs',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        due,
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: overdue > 0
                              ? context.appColors.statusWarning
                              : context.appColors.statusSuccess,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  PairTag(
                    pair: task.pair,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            if (singleEgg != null)
              IconButton(
                tooltip: tr.calendar.set_status,
                visualDensity: VisualDensity.compact,
                icon: Icon(AppIcons.edit, size: 20, color: scheme.primary),
                onPressed: () => showEggLifecycleSheet(context, singleEgg),
              ),
          ],
        ),
      ),
    );
  }
}

DateTime _today() => BreedingCalendar.dateOnly(DateTime.now());

/// The next hatches as egg-shaped countdown cards, soonest first.
class _HatchStrip extends StatelessWidget {
  const _HatchStrip({required this.hatches});

  final List<ExpectedHatch> hatches;

  @override
  Widget build(BuildContext context) {
    final today = _today();
    final shown = hatches.take(8).toList();
    return SizedBox(
      height: 206,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: shown.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) => _EggCountdownCard(
          hatch: shown[index],
          days: shown[index].date.difference(today).inDays,
        ),
      ),
    );
  }
}

class _EggCountdownCard extends StatelessWidget {
  const _EggCountdownCard({required this.hatch, required this.days});

  final ExpectedHatch hatch;
  final int days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tr = context.tr.home;
    // Hatches due today or overdue are listed as tasks, so days is at least 1.
    final due = days == 1
        ? tr.hatches.tomorrow
        : tr.hatches.in_days(count: days, Count: days);
    final total = hatch.date
        .difference(BreedingCalendar.dateOnly(hatch.egg.laidAt))
        .inDays;
    final day = (total - days).clamp(0, total);
    final progress = tr.broods.progress(Day: day, Total: total);
    final egg = tr.hatches.egg(Number: hatch.egg.number);
    final clutch = hatch.clutchSize;
    final ofClutch = clutch > 1 ? tr.hatches.of_clutch(Count: clutch) : null;
    final labelStyle =
        theme.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant);
    return Semantics(
      button: true,
      label: [egg, if (ofClutch != null) ofClutch, due, progress].join(', '),
      child: Container(
        width: 148,
        clipBehavior: Clip.antiAlias,
        decoration: AppSurfaces.card(context),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () => _openPair(context, hatch.pair),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
              child: Column(
                children: [
                  ExcludeSemantics(
                    child: _IncubationEgg(
                      label: egg,
                      ofClutch: ofClutch,
                      progress: total == 0 ? 1 : day / total,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ExcludeSemantics(child: _DueChip(label: due)),
                  const SizedBox(height: 4),
                  ExcludeSemantics(child: Text(progress, style: labelStyle)),
                  const SizedBox(height: 10),
                  Divider(height: 1, color: scheme.outlineVariant),
                  const SizedBox(height: 8),
                  PairTag(pair: hatch.pair, style: labelStyle),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// When the egg should hatch, as a small tinted pill.
class _DueChip extends StatelessWidget {
  const _DueChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            Icon(
              AppIcons.hatchExpected,
              size: 14,
              color: scheme.onTertiaryContainer,
            ),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.onTertiaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The egg of a countdown card, filled from the bottom as far as
/// incubation has come, with the egg's name ("Egg 1") inside.
class _IncubationEgg extends StatelessWidget {
  const _IncubationEgg({
    required this.label,
    required this.progress,
    this.ofClutch,
  });

  /// Spelled out, as a bare number inside an egg reads as a countdown.
  final String label;

  /// How many eggs the clutch has ("of 4"), left out for a single egg.
  final String? ofClutch;

  /// Share of the incubation period that has passed, from 0 to 1.
  final double progress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return CustomPaint(
      painter: _EggPainter(
        shell: scheme.surfaceContainerLowest,
        fill: scheme.tertiaryContainer,
        stroke: scheme.tertiary,
        progress: progress.clamp(0, 1),
      ),
      child: SizedBox(
        width: 58,
        height: 70,
        child: Padding(
          // The text sits in the wide lower half, clear of the narrow tip.
          padding: const EdgeInsets.fromLTRB(8, 30, 8, 0),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                Text(
                  label,
                  maxLines: 1,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: scheme.onTertiaryContainer,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),
                if (ofClutch case final ofClutch?)
                  Text(
                    ofClutch,
                    maxLines: 1,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onTertiaryContainer,
                      height: 1.1,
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

/// An upright egg outline, wider at the bottom, filled up to [progress].
class _EggPainter extends CustomPainter {
  const _EggPainter({
    required this.shell,
    required this.fill,
    required this.stroke,
    required this.progress,
  });

  final Color shell;
  final Color fill;
  final Color stroke;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w / 2, 2)
      ..cubicTo(w * 0.12, 2, 2, h * 0.42, 2, h * 0.62)
      ..cubicTo(2, h * 0.86, w * 0.24, h - 2, w / 2, h - 2)
      ..cubicTo(w * 0.76, h - 2, w - 2, h * 0.86, w - 2, h * 0.62)
      ..cubicTo(w - 2, h * 0.42, w * 0.88, 2, w / 2, 2)
      ..close();
    canvas
      ..drawPath(path, Paint()..color = shell)
      ..save()
      ..clipPath(path)
      ..drawRect(
        Rect.fromLTRB(0, h * (1 - progress), w, h),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [fill, Color.lerp(fill, stroke, 0.25)!],
          ).createShader(Rect.fromLTWH(0, 0, w, h)),
      )
      ..restore()
      ..drawPath(
        path,
        Paint()
          ..color = stroke.withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
  }

  @override
  bool shouldRepaint(_EggPainter oldDelegate) =>
      oldDelegate.shell != shell ||
      oldDelegate.fill != fill ||
      oldDelegate.stroke != stroke ||
      oldDelegate.progress != progress;
}

class _BroodList extends StatelessWidget {
  const _BroodList({required this.broods});

  final List<RunningBrood> broods;

  @override
  Widget build(BuildContext context) {
    return AccountCard(
      child: Column(
        children: [
          for (final (index, brood) in broods.indexed) ...[
            if (index > 0) const Divider(indent: 16, endIndent: 16),
            _BroodRow(brood: brood),
          ],
        ],
      ),
    );
  }
}

/// A running brood with where it stands: progress through incubation, a
/// late hatch, the chicks' days in the nest, or a hint that it is done.
class _BroodRow extends StatelessWidget {
  const _BroodRow({required this.brood});

  final RunningBrood brood;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tr = context.tr.home.broods;
    final warning = context.appColors.statusWarning;
    final muted = scheme.onSurfaceVariant;
    final day = brood.day;
    final incubation = brood.incubationDays;
    final rearingDay = brood.rearingDay;
    final fledgeDays = brood.fledgeDays;
    final (progress, barColor, status, statusColor) = switch (brood.phase) {
      BroodPhase.hatchOverdue => (
          1.0,
          warning,
          tr.hatch_overdue(
            count: brood.hatchOverdueDays,
            Count: brood.hatchOverdueDays,
          ),
          warning,
        ),
      BroodPhase.rearing
          when rearingDay != null && fledgeDays != null && fledgeDays > 0 =>
        (
          rearingDay / fledgeDays,
          scheme.secondary,
          tr.rearing(Day: rearingDay, Total: fledgeDays),
          muted,
        ),
      BroodPhase.rearing when rearingDay != null => (
          null,
          null,
          tr.rearing_day(Day: rearingDay),
          muted
        ),
      BroodPhase.finished => (null, null, tr.finished, muted),
      _ when incubation != null && incubation > 0 => (
          day / incubation,
          scheme.primary,
          tr.progress(Day: day, Total: incubation),
          muted,
        ),
      _ => (null, null, tr.day(Day: day), muted),
    };
    final counts = [
      if (brood.incubatingEggs > 0)
        tr.eggs(count: brood.incubatingEggs, Count: brood.incubatingEggs),
      if (brood.chicks > 0) tr.chicks(count: brood.chicks, Count: brood.chicks),
    ].join(' · ');
    return InkWell(
      onTap: () => _openPair(context, brood.pair),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: PairTag(
                    pair: brood.pair,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  counts,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (progress != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  minHeight: 8,
                  color: barColor,
                  backgroundColor: scheme.surfaceContainerHigh,
                ),
              ),
              const SizedBox(height: 6),
            ],
            Text(
              status,
              style: theme.textTheme.bodySmall?.copyWith(
                color: statusColor,
                fontWeight: statusColor == warning ? FontWeight.w600 : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tighter than the theme default so both labels fit on one line at half
/// the width of a phone.
const _quickActionStyle = ButtonStyle(
  padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 12)),
);

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.home.actions;
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            style: _quickActionStyle,
            onPressed: () => context.router.push(BirdRoute(bird: null)),
            icon: const Icon(AppIcons.add),
            label: Text(tr.add_bird),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            style: _quickActionStyle,
            onPressed: () => openSheet<void>(
              context,
              const AddFinancesSheet(finances: null),
            ),
            icon: const Icon(AppIcons.receiptLongOutlined),
            label: Text(tr.add_booking),
          ),
        ),
      ],
    );
  }
}

class _StatGrid extends StatelessWidget {
  const _StatGrid({required this.summary, this.maxColumns = 4});

  final HomeSummary summary;

  /// Most tiles in a row; the side column of a wide screen keeps two.
  final int maxColumns;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.home.stats;
    final net = summary.monthNet;
    final colors = context.appColors;
    final tiles = [
      _StatTile(
        icon: AppIcons.menuBirds,
        value: '${summary.birdsInStock}',
        label: tr.birds,
        hint: summary.birdsForSale == 0
            ? null
            : tr.for_sale(Count: summary.birdsForSale),
        page: MenuPage.birds,
      ),
      _StatTile(
        icon: AppIcons.menuBreedings,
        value: '${summary.activePairs}',
        label: tr.pairs,
        page: MenuPage.breedings,
      ),
      _StatTile(
        icon: AppIcons.hatchExpected,
        value: '${summary.eggsIncubating}',
        label: tr.eggs,
        page: MenuPage.breedings,
      ),
      _StatTile(
        icon: AppIcons.menuFinances,
        value: net == 0 ? context.money.format(0) : context.money.signed(net),
        valueColor: switch (net) {
          < 0 => colors.expense,
          > 0 => colors.income,
          _ => null,
        },
        label: tr.month_net,
        page: MenuPage.finances,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns =
            constraints.maxWidth >= Breakpoints.medium ? maxColumns : 2;
        const gap = 12.0;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final tile in tiles) SizedBox(width: width, child: tile),
          ],
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.page,
    this.hint,
    this.valueColor,
  });

  final IconData icon;
  final String value;
  final String label;
  final String? hint;
  final Color? valueColor;
  final MenuPage page;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Semantics(
      button: true,
      label: '$label: $value',
      excludeSemantics: true,
      child: AccountCard(
        child: InkWell(
          onTap: () => context.read<MenuCubit>().emitMenuState(page),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 20, color: scheme.primary),
                const SizedBox(height: 10),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: valueColor,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                Text(
                  label,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
                if (hint != null)
                  Text(
                    hint!,
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: scheme.primary),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shown instead of the brood sections while nothing is incubating.
class _NoBroodsCard extends StatelessWidget {
  const _NoBroodsCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.home.empty;
    return AccountCard(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              AppIcons.hatchExpected,
              size: 40,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              tr.title,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              tr.body,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () =>
                  context.read<MenuCubit>().emitMenuState(MenuPage.breedings),
              child: Text(tr.action),
            ),
          ],
        ),
      ),
    );
  }
}
