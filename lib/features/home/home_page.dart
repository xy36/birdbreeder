import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/finances/widgets/add_finances_sheet.dart';
import 'package:birdbreeder/features/home/domain/home_summary.dart';
import 'package:birdbreeder/features/home/widgets/pair_label.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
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
    );
    final hasBroods =
        summary.expectedHatches.isNotEmpty || summary.runningBroods.isNotEmpty;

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
            sliver: SliverList.list(
              children: [
                _Hero(
                  firstName: resources.contacts.appUser?.firstName,
                  hatchesThisWeek: summary.hatchesThisWeek,
                ),
                const SizedBox(height: 20),
                if (!hasBroods) ...[
                  const _NoBroodsCard(),
                  const SizedBox(height: 20),
                ],
                if (summary.expectedHatches.isNotEmpty) ...[
                  _SectionHeader(
                    icon: AppIcons.hatchExpected,
                    label: context.tr.home.hatches.title,
                    action: context.tr.home.hatches.calendar,
                    onAction: () => _openCalendar(context),
                  ),
                  _HatchStrip(hatches: summary.expectedHatches),
                  const SizedBox(height: 20),
                ],
                if (summary.runningBroods.isNotEmpty) ...[
                  _SectionHeader(
                    icon: AppIcons.menuBreedings,
                    label: context.tr.home.broods.title,
                  ),
                  _BroodList(broods: summary.runningBroods),
                  const SizedBox(height: 20),
                ],
                const _QuickActions(),
                const SizedBox(height: 20),
                _StatGrid(summary: summary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _openCalendar(BuildContext context) =>
    context.router.push(const BreedingCalendarRoute());

void _openPair(BuildContext context, BreedingPair? pair) {
  if (pair == null) return;
  context.router.push(BreedingPairDetailsRoute(breedingPairId: pair.id));
}

/// Today's date over the one headline that matters most: how many chicks
/// are due this week, or a greeting while nothing is incubating.
class _Hero extends StatelessWidget {
  const _Hero({required this.firstName, required this.hatchesThisWeek});

  final String? firstName;
  final int hatchesThisWeek;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final name = firstName?.trim() ?? '';
    final headline = hatchesThisWeek > 0
        ? context.tr.home.hero.hatches_week(
            count: hatchesThisWeek,
            Count: hatchesThisWeek,
          )
        : name.isEmpty
            ? context.tr.home.greeting_anonymous
            : context.tr.home.greeting(Name: name);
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

/// The next hatches as egg-shaped countdown cards, soonest first.
class _HatchStrip extends StatelessWidget {
  const _HatchStrip({required this.hatches});

  final List<ExpectedHatch> hatches;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final shown = hatches.take(8).toList();
    return SizedBox(
      height: 140,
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
    final tr = context.tr.home.hatches;
    final colors = context.appColors;
    final (due, dueColor) = switch (days) {
      < 0 => (tr.overdue(count: -days, Count: -days), colors.statusWarning),
      0 => (tr.today, colors.statusSuccess),
      1 => (tr.tomorrow, scheme.onSurfaceVariant),
      _ => (tr.in_days(count: days, Count: days), scheme.onSurfaceVariant),
    };
    // Closer hatches get a fuller apricot so the eye lands on them first.
    final warmth = (1 - days.clamp(0, 10) / 10) * 0.7 + 0.3;
    final fill = Color.lerp(
      scheme.surfaceContainerLowest,
      scheme.tertiaryContainer,
      warmth,
    )!;
    final egg = tr.egg(Number: hatch.egg.number);
    return Semantics(
      button: true,
      label: '$egg, $due',
      excludeSemantics: true,
      child: Container(
        width: 116,
        clipBehavior: Clip.antiAlias,
        decoration: AppSurfaces.card(context),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () => _openPair(context, hatch.pair),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 14, 8, 12),
              child: Column(
                children: [
                  CustomPaint(
                    painter: _EggPainter(fill: fill, stroke: scheme.tertiary),
                    child: SizedBox(
                      width: 56,
                      height: 68,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 18),
                        child: Text(
                          '${days < 0 ? 0 : days}',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall
                              ?.copyWith(color: scheme.onTertiaryContainer),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    due,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: dueColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    egg,
                    style: theme.textTheme.labelLarge
                        ?.copyWith(fontWeight: FontWeight.w700),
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

/// An upright egg outline, wider at the bottom.
class _EggPainter extends CustomPainter {
  const _EggPainter({required this.fill, required this.stroke});

  final Color fill;
  final Color stroke;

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
      ..drawPath(path, Paint()..color = fill)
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
      oldDelegate.fill != fill || oldDelegate.stroke != stroke;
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

/// A running brood with its day count, drawn as progress through the
/// incubation period when the species has one.
class _BroodRow extends StatelessWidget {
  const _BroodRow({required this.brood});

  final RunningBrood brood;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tr = context.tr.home.broods;
    final total = brood.incubationDays;
    final hasProgress = total != null && total > 0;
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
                  child: Text(
                    pairLabel(brood.pair),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  tr.eggs(count: brood.eggCount, Count: brood.eggCount),
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (hasProgress) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (brood.day / total).clamp(0.0, 1.0),
                  minHeight: 8,
                  backgroundColor: scheme.surfaceContainerHigh,
                ),
              ),
              const SizedBox(height: 6),
            ],
            Text(
              hasProgress
                  ? tr.progress(Day: brood.day, Total: total)
                  : tr.day(Day: brood.day),
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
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
  const _StatGrid({required this.summary});

  final HomeSummary summary;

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
        value: context.money.signed(net),
        valueColor: net < 0 ? colors.expense : colors.income,
        label: tr.month_net,
        page: MenuPage.finances,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 600 ? 4 : 2;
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
