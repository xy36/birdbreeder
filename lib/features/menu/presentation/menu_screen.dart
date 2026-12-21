import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/core/extensions/build_context_extensions.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/account/online/sync_status_row.dart';
import 'package:birdbreeder/features/backup/backup_reminder_dialog.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/utils/utils.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_manager.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/services/server/client_version.dart';
import 'package:birdbreeder/services/sync/sync_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/duotone_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The app shell: the current page plus the primary navigation.
///
/// Phones get a bottom [NavigationBar]; wider screens get a
/// [NavigationRail]. How the page itself is laid out beside it is up to
/// [child], see `MasterDetailFrame`.
class MenuScreen extends StatefulWidget {
  const MenuScreen({
    required this.child,
    super.key,
  });
  final Widget child;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  bool _reminderChecked = false;

  /// Keeps the nested router alive when the layout switches between phone
  /// and rail, e.g. on rotation. Without it the router is rebuilt at its
  /// initial route while the selected destination stays where it was.
  final GlobalKey _contentKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Backups are file-based and absent from the web app.
      if (!mounted || _reminderChecked || AppPlatform.isWeb) return;
      _reminderChecked = true;
      // Cloud backup mirrors every snapshot automatically, so nagging to save an
      // external copy only makes sense when it is off (manual backups only).
      if (await CloudBackupManager.isEnabled()) return;
      if (await BackupService.shouldShowReminder()) {
        if (!mounted) return;
        await showBackupReminderDialog(context);
      }
    });
  }

  /// Shows [page] as the only route of the shell's stack.
  ///
  /// Replacing the whole nested stack, not just its top, means a tab never
  /// keeps a detail page of another tab underneath it.
  void _show(MenuPage page) {
    final inner = context.router.innerRouterOf<StackRouter>(MenuRoute.name);
    (inner ?? context.router).replaceAll([page.routeName]);
  }

  void _select(MenuPage current, MenuPage page) {
    // Re-selecting the active destination returns to its root page.
    if (current == page) return _show(page);
    context.read<MenuCubit>().emitMenuState(page);
  }

  @override
  Widget build(BuildContext context) {
    final compact = useCompactNavigation(context);
    return BlocConsumer<MenuCubit, MenuState>(
      listener: (context, state) => _show(state.page),
      builder: (context, state) {
        final selected = MenuPage.destinations.indexOf(state.page.destination);
        void onSelect(int index) =>
            _select(state.page, MenuPage.destinations[index]);

        if (compact) {
          // The top inset is left to each page's AppBar, which paints its own
          // background behind the status bar.
          return Scaffold(
            body: KeyedSubtree(key: _contentKey, child: widget.child),
            bottomNavigationBar: NavigationBar(
              selectedIndex: selected,
              onDestinationSelected: onSelect,
              destinations: [
                for (final page in MenuPage.destinations)
                  NavigationDestination(
                    icon: Icon(page.icon),
                    selectedIcon: _SelectedIcon(page),
                    label: page.getShortLabel(context),
                  ),
              ],
            ),
          );
        }

        return Scaffold(
          body: Row(
            children: [
              // Paints the rail color behind the status bar too.
              ColoredBox(
                color: Theme.of(context).navigationRailTheme.backgroundColor ??
                    Theme.of(context).colorScheme.surface,
                child: SafeArea(
                  right: false,
                  child: NavigationRail(
                    selectedIndex: selected,
                    onDestinationSelected: onSelect,
                    labelType: NavigationRailLabelType.all,
                    groupAlignment: -0.85,
                    leading: const _RailBrand(),
                    trailing: const Expanded(child: _RailSyncStatus()),
                    destinations: [
                      for (final page in MenuPage.destinations)
                        NavigationRailDestination(
                          icon: Icon(page.icon),
                          selectedIcon: _SelectedIcon(page),
                          label: Text(page.getShortLabel(context)),
                        ),
                    ],
                  ),
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(
                // The page's route paints a modal barrier, which hides
                // everything painted before it, the rail included, from
                // screen readers. Its own container keeps that to the page.
                child: Semantics(
                  container: true,
                  child: KeyedSubtree(key: _contentKey, child: widget.child),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// The app's logo and name at the top of the rail.
class _RailBrand extends StatelessWidget {
  const _RailBrand();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(0, 12, 0, 16),
        child: Semantics(
          header: true,
          label: context.tr.app.title,
          excludeSemantics: true,
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/branding/launcher_icon_1024.png',
                  width: 40,
                  height: 40,
                  cacheWidth: 120,
                ),
              ),
              const SizedBox(height: 6),
              // The rail is only as wide as its destinations; the full name
              // would be clipped at the default size.
              SizedBox(
                width: 72,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    context.tr.app.title,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}

/// Where the sync of this device stands, at the foot of the rail.
///
/// A phone shows it in Account; on a wide screen it stays in view, so a
/// failed sync does not go unnoticed. Tapping it opens Account. Without an
/// online account it is left out.
class _RailSyncStatus extends StatelessWidget {
  const _RailSyncStatus();

  @override
  Widget build(BuildContext context) {
    if (!s1.isRegistered<SyncCubit>()) return const SizedBox.shrink();
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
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
            return IconButton(
              tooltip: text,
              icon: Icon(icon, color: color),
              onPressed: () =>
                  context.read<MenuCubit>().emitMenuState(MenuPage.account),
            );
          },
        ),
      ),
    );
  }
}

/// The duotone glyph of a selected destination, or its plain icon.
class _SelectedIcon extends StatelessWidget {
  const _SelectedIcon(this.page);

  final MenuPage page;

  @override
  Widget build(BuildContext context) => switch (page.selectedIcon) {
        final DuotoneIconData icon => DuotoneIcon(icon),
        null => Icon(page.icon),
      };
}
