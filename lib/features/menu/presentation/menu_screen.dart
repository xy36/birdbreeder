import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/backup/backup_reminder_dialog.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/menu_layout.dart';
import 'package:birdbreeder/features/menu/presentation/utils/utils.dart';
import 'package:birdbreeder/features/menu/presentation/widgets/destination_icon.dart';
import 'package:birdbreeder/features/menu/presentation/widgets/navigation_side_rail.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/backup/cloud/cloud_backup_manager.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The app shell: the current page plus the primary navigation.
///
/// Phones get a bottom [NavigationBar]; wider screens get a
/// [NavigationSideRail]. How the page itself is laid out beside it is up to
/// [child], see `MasterDetailFrame`.
class MenuScreen extends StatefulWidget {
  const MenuScreen({
    required this.child,
    this.web = kIsWeb,
    super.key,
  });
  final Widget child;

  /// Whether the rail links every page directly instead of through "More",
  /// as in the browser.
  final bool web;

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
    final direct = widget.web && !compact;
    return BlocConsumer<MenuCubit, MenuState>(
      listener: (context, state) => _show(state.page),
      builder: (context, state) {
        final destinations =
            direct ? MenuPage.directDestinations : MenuPage.destinations;
        final selected = state.page.destinationIn(direct: direct);
        void onSelect(MenuPage page) => _select(state.page, page);
        final content = KeyedSubtree(
          key: _contentKey,
          child: MenuLayout(direct: direct, child: widget.child),
        );

        if (compact) {
          // The top inset is left to each page's AppBar, which paints its own
          // background behind the status bar.
          return Scaffold(
            body: content,
            bottomNavigationBar: NavigationBar(
              selectedIndex: destinations.indexOf(selected ?? MenuPage.more),
              onDestinationSelected: (index) => onSelect(destinations[index]),
              destinations: [
                for (final page in destinations)
                  NavigationDestination(
                    icon: Icon(page.icon),
                    selectedIcon: SelectedDestinationIcon(page),
                    label: page.getShortLabel(context),
                  ),
              ],
            ),
          );
        }

        return Scaffold(
          body: Row(
            children: [
              NavigationSideRail(
                destinations: destinations,
                selected: selected,
                onSelect: onSelect,
                extendable: direct,
              ),
              const VerticalDivider(width: 1),
              Expanded(
                // The page's route paints a modal barrier, which hides
                // everything painted before it, the rail included, from
                // screen readers. Its own container keeps that to the page.
                child: Semantics(
                  container: true,
                  child: content,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
