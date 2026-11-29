import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/breeding_pairs_extension.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/finances/widgets/add_finances_sheet.dart';
import 'package:birdbreeder/features/home/domain/home_summary.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';
import 'package:birdbreeder/theme/app_colors.dart';
import 'package:intl/intl.dart';

/// The start page: today's state of the stock and the running broods.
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
    final firstName = resources.contacts.appUser?.firstName;

    return Scaffold(
      appBar: SharedAppBarWithDrawer(title: context.tr.menu.home.title),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          _Greeting(firstName: firstName),
          const SizedBox(height: 16),
          _StatGrid(summary: summary),
          const SizedBox(height: 16),
          const _QuickActions(),
          const SizedBox(height: 24),
          if (summary.expectedHatches.isEmpty && summary.runningBroods.isEmpty)
            const _NoBroodsCard()
          else ...[
            if (summary.expectedHatches.isNotEmpty) ...[
              AccountSectionLabel(
                icon: AppIcons.hatchExpected,
                label: context.tr.home.hatches.title,
              ),
              _HatchList(hatches: summary.expectedHatches),
              const SizedBox(height: 20),
            ],
            if (summary.runningBroods.isNotEmpty) ...[
              AccountSectionLabel(
                icon: AppIcons.menuBreedings,
                label: context.tr.home.broods.title,
              ),
              _BroodList(broods: summary.runningBroods),
            ],
          ],
        ],
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.firstName});

  final String? firstName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final name = firstName?.trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name.isEmpty
              ? context.tr.home.greeting_anonymous
              : context.tr.home.greeting(Name: name),
          style: theme.textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 2),
        Text(
          DateFormat.yMMMMEEEEd(locale).format(DateTime.now()),
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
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
                      fontWeight: FontWeight.w700,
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

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.home.actions;
    return Row(
      children: [
        Expanded(
          child: FilledButton.tonalIcon(
            onPressed: () => context.router.push(BirdRoute(bird: null)),
            icon: const Icon(AppIcons.add),
            label: Text(tr.add_bird),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton.tonalIcon(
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

/// "♂ ring × ♀ ring" for a pair, or a dash when it cannot be resolved.
String _pairLabel(BreedingPair? pair) {
  if (pair == null) return '—';
  final father = pair.fatherResolved?.ringNumber ?? '?';
  final mother = pair.motherResolved?.ringNumber ?? '?';
  return '♂ $father  ×  ♀ $mother';
}

void _openPair(BuildContext context, BreedingPair? pair) {
  if (pair == null) return;
  context.router.push(BreedingPairDetailsRoute(breedingPairId: pair.id));
}

class _HatchList extends StatelessWidget {
  const _HatchList({required this.hatches});

  final List<ExpectedHatch> hatches;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return AccountCard(
      child: Column(
        children: [
          for (final (index, hatch) in hatches.take(5).indexed)
            AccountRow(
              badge: const AccountIconBadge(icon: AppIcons.hatchExpected),
              title: context.tr.home.hatches.egg(Number: hatch.egg.number),
              subtitle: Text(_pairLabel(hatch.pair)),
              trailing: _DueLabel(
                date: DateFormat.MMMd(locale).format(hatch.date),
                days: hatch.date.difference(today).inDays,
              ),
              showDivider: index < hatches.take(5).length - 1,
              onTap: () => _openPair(context, hatch.pair),
            ),
        ],
      ),
    );
  }
}

/// The hatch date and how far away it is, coloured when it is due.
class _DueLabel extends StatelessWidget {
  const _DueLabel({required this.date, required this.days});

  final String date;
  final int days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tr = context.tr.home.hatches;
    final colors = context.appColors;
    final (text, color) = switch (days) {
      < 0 => (tr.overdue(count: -days, Count: -days), colors.statusWarning),
      0 => (tr.today, colors.statusSuccess),
      _ => (tr.in_days(count: days, Count: days), null),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          date,
          style:
              theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        Text(
          text,
          style: theme.textTheme.bodySmall?.copyWith(
            color: color ?? theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _BroodList extends StatelessWidget {
  const _BroodList({required this.broods});

  final List<RunningBrood> broods;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.home.broods;
    return AccountCard(
      child: Column(
        children: [
          for (final (index, brood) in broods.indexed)
            AccountRow(
              badge: const AccountIconBadge(icon: AppIcons.menuBreedings),
              title: _pairLabel(brood.pair),
              subtitle: Text(
                tr.eggs(count: brood.eggCount, Count: brood.eggCount),
              ),
              trailing: Text(
                tr.day(Day: brood.day),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              showDivider: index < broods.length - 1,
              onTap: () => _openPair(context, brood.pair),
            ),
        ],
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
