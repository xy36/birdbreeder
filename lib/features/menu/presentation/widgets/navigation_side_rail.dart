import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/online/sync_status_row.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/rail_extended_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/widgets/destination_icon.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/server/client_version.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/breakpoints.dart';

/// The primary navigation on the left of a wide screen.
///
/// With [extendable], as in the browser, the user can switch between icons
/// with short labels and a wider rail with full names. Until they choose,
/// a large window starts with the wide one.
class NavigationSideRail extends StatelessWidget {
  /// Creates the rail.
  const NavigationSideRail({
    required this.destinations,
    required this.selected,
    required this.onSelect,
    this.extendable = false,
    super.key,
  });

  /// The pages it links, in order.
  final List<MenuPage> destinations;

  /// The highlighted page; none if it is not in [destinations].
  final MenuPage? selected;

  /// Called with the tapped page.
  final ValueChanged<MenuPage> onSelect;

  /// Whether the rail can be widened.
  final bool extendable;

  @override
  Widget build(BuildContext context) {
    if (!extendable) return _build(context);
    return BlocProvider(
      create: (_) => RailExtendedCubit(),
      child: BlocBuilder<RailExtendedCubit, bool?>(
        builder: (context, choice) {
          final width = MediaQuery.sizeOf(context).width;
          // Below this the wide rail would squeeze the page.
          final possible = width >= Breakpoints.expanded;
          final extended = possible && (choice ?? width >= Breakpoints.large);
          return _build(
            context,
            extended: extended,
            onToggle: possible
                ? () => context
                    .read<RailExtendedCubit>()
                    .setExtended(extended: !extended)
                : null,
          );
        },
      ),
    );
  }

  Widget _build(
    BuildContext context, {
    bool extended = false,
    VoidCallback? onToggle,
  }) {
    final index = destinations.indexWhere((page) => page == selected);
    // Paints the rail color behind the status bar too.
    return ColoredBox(
      color: Theme.of(context).navigationRailTheme.backgroundColor ??
          Theme.of(context).colorScheme.surface,
      child: SafeArea(
        right: false,
        child: NavigationRail(
          selectedIndex: index < 0 ? null : index,
          onDestinationSelected: (index) => onSelect(destinations[index]),
          extended: extended,
          minExtendedWidth: _extendedWidth,
          labelType: extended
              ? NavigationRailLabelType.none
              : NavigationRailLabelType.all,
          groupAlignment: extendable ? -1 : -0.85,
          scrollable: true,
          leading: _Brand(extended: extended, onToggle: onToggle),
          trailingAtBottom: true,
          trailing: _SyncStatus(extended: extended),
          destinations: [
            for (final page in destinations)
              NavigationRailDestination(
                icon: Icon(page.icon),
                selectedIcon: SelectedDestinationIcon(page),
                label: Text(
                  extended
                      ? page.getLabel(context)
                      : page.getShortLabel(context),
                  style: extended ? const TextStyle(fontSize: 14) : null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  static const _extendedWidth = 264.0;
}

/// The app's logo and name at the top of the rail, with the button that
/// widens it.
class _Brand extends StatelessWidget {
  const _Brand({required this.extended, this.onToggle});

  final bool extended;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final text = Theme.of(context).textTheme;
    final logo = ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        'assets/branding/launcher_icon_1024.png',
        width: 40,
        height: 40,
        cacheWidth: 120,
      ),
    );
    final toggle = onToggle == null
        ? null
        : IconButton(
            tooltip: extended ? tr.menu.rail.collapse : tr.menu.rail.extend,
            icon: const Icon(AppIcons.navigationRail),
            onPressed: onToggle,
          );
    if (extended) {
      return SizedBox(
        width: NavigationSideRail._extendedWidth,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 8, 12),
          child: Row(
            children: [
              Expanded(
                child: _named(
                  context,
                  Row(
                    children: [
                      logo,
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tr.app.title,
                          overflow: TextOverflow.ellipsis,
                          style: text.titleMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (toggle != null) toggle,
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 12, 0, toggle == null ? 16 : 0),
      child: Column(
        children: [
          _named(
            context,
            Column(
              children: [
                logo,
                const SizedBox(height: 6),
                // The rail is only as wide as its destinations; the full
                // name would be clipped at the default size.
                SizedBox(
                  width: 72,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(tr.app.title, style: text.labelMedium),
                  ),
                ),
              ],
            ),
          ),
          if (toggle != null) toggle,
        ],
      ),
    );
  }

  Widget _named(BuildContext context, Widget child) => Semantics(
        header: true,
        label: context.tr.app.title,
        excludeSemantics: true,
        child: child,
      );
}

/// Where the sync of this device stands, at the foot of the rail.
///
/// A phone shows it in Account; on a wide screen it stays in view, so a
/// failed sync does not go unnoticed. Tapping it opens Account. Without an
/// online account it is left out.
class _SyncStatus extends StatelessWidget {
  const _SyncStatus({required this.extended});

  final bool extended;

  @override
  Widget build(BuildContext context) {
    if (!s1.isRegistered<SyncCubit>()) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, top: 4),
      child: BlocBuilder<SyncCubit, SyncState>(
        bloc: s1<SyncCubit>(),
        builder: (context, state) {
          if (state is SyncOff || state is SyncNotLinked && !state.gone) {
            return const SizedBox.shrink();
          }
          final (icon, text, failed) = SyncStatusRow.describe(
            context,
            state,
            web: !s1.isRegistered<ClientVersion>() ||
                s1<ClientVersion>().storeUrl == null,
          );
          final color = failed
              ? Theme.of(context).colorScheme.error
              : Theme.of(context).colorScheme.onSurfaceVariant;
          void open() =>
              context.read<MenuCubit>().emitMenuState(MenuPage.account);
          if (!extended) {
            return IconButton(
              tooltip: text,
              icon: Icon(icon, color: color),
              onPressed: open,
            );
          }
          return SizedBox(
            width: NavigationSideRail._extendedWidth,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: color,
                  alignment: Alignment.centerLeft,
                ),
                icon: Icon(icon),
                label: Text(text, maxLines: 2, overflow: TextOverflow.ellipsis),
                onPressed: open,
              ),
            ),
          );
        },
      ),
    );
  }
}
