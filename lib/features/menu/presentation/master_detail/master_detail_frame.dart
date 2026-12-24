import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/birds_overview_screen.dart';
import 'package:birdbreeder/features/birds/presentation/birds_overview/cubit/birds_table_view_cubit.dart';
import 'package:birdbreeder/features/breedings/breeding_pairs/breeding_pairs_page.dart';
import 'package:birdbreeder/features/contacts/contacts_page.dart';
import 'package:birdbreeder/features/master_data/master_data_page.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/master_detail/master_pane.dart';
import 'package:birdbreeder/features/menu/presentation/menu_layout.dart';
import 'package:birdbreeder/features/more/more_page.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/breakpoints.dart';
import 'package:birdbreeder/shared/widgets/empty_state.dart';

/// A list page that keeps its list beside the detail on wide screens, and
/// the icon of its "nothing selected" hint.
typedef MasterList = ({Widget list, IconData icon});

/// Lays out the shell's nested router (B-45).
///
/// On wide screens the birds, breeding pairs and contacts keep their list on
/// the left while the routed detail fills the rest of the window; until a
/// detail is open, the right side says to pick one. Every other page, and
/// every page on narrower screens, gets a single centred column.
///
/// When the birds are shown as a table, their page takes the full width
/// instead, and a bird opens above it in a column wide enough for its two
/// columns of cards.
///
/// Details stay ordinary routes on the same stack, so saving, deleting and
/// the back button behave as on the phone: popping a detail just empties the
/// right side again.
class MasterDetailFrame extends StatelessWidget {
  /// Frames [navigator], the nested router's navigator.
  const MasterDetailFrame({required this.navigator, super.key});

  /// The nested router's navigator.
  final Widget navigator;

  /// Narrowest content width that shows list and detail side by side.
  static const double minWidth = Breakpoints.besideDetail;

  /// Width of the list on the left.
  static const listWidth = 380.0;

  /// Width of the list on the left from [wideListFrom] on.
  static const wideListWidth = 440.0;

  /// Frame width from which the list gets [wideListWidth].
  static const double wideListFrom = Breakpoints.extraLarge;

  /// The list width for a frame [width] wide.
  static double listWidthFor(double width) =>
      width >= wideListFrom ? wideListWidth : listWidth;

  /// Widest a single-column page may grow, so forms do not stretch.
  static const maxColumnWidth = 840.0;

  /// Widest a detail opened above a full-width page may grow.
  static const maxDetailWidth = 1280.0;

  /// Widest both panes together may grow, so that cards do not stretch
  /// endlessly on ultra-wide monitors.
  static const maxFrameWidth = 2400.0;

  static MasterList? _masterFor(String rootRoute) => switch (rootRoute) {
        BirdsOverviewRoute.name => (
            list: const BirdsOverviewScreen(),
            icon: AppIcons.menuBirds,
          ),
        BreedingPairsRoute.name => (
            list: const BreedingPairsPage(),
            icon: AppIcons.menuBreedings,
          ),
        ContactsRoute.name => (
            list: const ContactsPage(),
            icon: AppIcons.menuContacts,
          ),
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final direct = MenuLayout.isDirect(context);
    void open(MenuPage page) => context.read<MenuCubit>().emitMenuState(page);
    final birdsAsTable = context.watch<BirdsTableViewCubit>().state;
    return MasterDetailLayout(
      routes: [for (final route in context.watchRouter.stackData) route.name],
      masterFor: (root) => birdsAsTable && root == BirdsOverviewRoute.name
          ? null
          : _masterFor(root),
      fullWidthRoots: {if (birdsAsTable) BirdsOverviewRoute.name},
      dashboardRoots: const {HomeRoute.name, FinancesRoute.name},
      menu: direct ? const MasterDataPane() : const MoreMenuPane(),
      menuHub: direct ? MasterDataRoute.name : MoreRoute.name,
      onMenuHub: () => open(direct ? MenuPage.species : MenuPage.account),
      menuRoots: {
        MasterDataRoute.name,
        SpeciesTabRoute.name,
        CagesTabRoute.name,
        ColorsTabRoute.name,
        CategoriesTabRoute.name,
        if (!direct) ...{
          TrashRoute.name,
          MoreRoute.name,
          PassportImportRoute.name,
          DashboardRoute.name,
          AccountRoute.name,
        },
      },
      navigator: navigator,
    );
  }
}

/// The layout of [MasterDetailFrame], given the names of the routes on the
/// stack, root first.
@visibleForTesting
class MasterDetailLayout extends StatelessWidget {
  /// Lays out [navigator] for [routes].
  const MasterDetailLayout({
    required this.routes,
    required this.masterFor,
    required this.navigator,
    this.fullWidthRoots = const {},
    this.dashboardRoots = const {},
    this.menu,
    this.menuHub,
    this.onMenuHub,
    this.menuRoots = const {},
    super.key,
  });

  /// Names of the routes on the stack, root first.
  final List<String> routes;

  /// The list shown beside the detail when [routes] starts with its page.
  final MasterList? Function(String rootRoute) masterFor;

  /// The nested router's navigator.
  final Widget navigator;

  /// Root pages that use the whole frame width while nothing is open above
  /// them, such as the birds table.
  final Set<String> fullWidthRoots;

  /// Root pages laid out in columns, such as today's overview: they get
  /// [MasterDetailFrame.maxDetailWidth] while nothing is open above them.
  final Set<String> dashboardRoots;

  /// The menu of a hub such as "More", kept on the left while one of [menuRoots] is shown.
  final Widget? menu;

  /// The root that is the menu itself; beside the menu it shows a hint.
  final String? menuHub;

  /// Opens a page beside the menu when the menu itself is shown, so a wide
  /// screen does not keep half of itself empty; without it, a hint says to
  /// pick an entry.
  final VoidCallback? onMenuHub;

  /// Root pages reached through [menu].
  final Set<String> menuRoots;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final menu = this.menu;
          if (menu != null &&
              constraints.maxWidth >= MasterDetailFrame.minWidth &&
              menuRoots.contains(routes.firstOrNull)) {
            return _BesideMenu(
              menu: menu,
              showHint: routes.length == 1 && routes.first == menuHub,
              onHub: onMenuHub,
              navigator: navigator,
            );
          }
          final master = routes.isEmpty ||
                  constraints.maxWidth < MasterDetailFrame.minWidth
              ? null
              : masterFor(routes.first);
          if (master == null) {
            final root = routes.firstOrNull;
            final overFullWidth = fullWidthRoots.contains(root);
            final dashboard = dashboardRoots.contains(root);
            return _Centered(
              maxWidth: switch (routes.length) {
                1 when overFullWidth => MasterDetailFrame.maxFrameWidth,
                > 1 when overFullWidth => MasterDetailFrame.maxDetailWidth,
                1 when dashboard => MasterDetailFrame.maxDetailWidth,
                _ => MasterDetailFrame.maxColumnWidth,
              },
              child: navigator,
            );
          }
          final frame = constraints.maxWidth
              .clamp(0, MasterDetailFrame.maxFrameWidth)
              .toDouble();
          return _Centered(
            maxWidth: MasterDetailFrame.maxFrameWidth,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: MasterDetailFrame.listWidthFor(frame),
                  child: MasterPane(child: master.list),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: Stack(
                    children: [
                      // Stays mounted under the hint so the router keeps its
                      // state; its root page is the list, shown on the left.
                      // While only that hidden copy is there, it is muted, so
                      // its keyboard shortcuts leave the visible list alone.
                      _RoutedPane(
                        visible: routes.length > 1,
                        child: DetailPane(child: navigator),
                      ),
                      if (routes.length == 1)
                        _NothingSelected(icon: master.icon),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
}

/// The menu on the left and the page chosen from it on the right, as one
/// centred block no wider than a list beside a single-column page.
class _BesideMenu extends StatelessWidget {
  const _BesideMenu({
    required this.menu,
    required this.showHint,
    required this.navigator,
    this.onHub,
  });

  final Widget menu;
  final bool showHint;
  final VoidCallback? onHub;
  final Widget navigator;

  @override
  Widget build(BuildContext context) {
    final onHub = this.onHub;
    if (showHint && onHub != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => onHub());
    }
    return _layout(context);
  }

  Widget _layout(BuildContext context) => _Centered(
        maxWidth:
            MasterDetailFrame.listWidth + 1 + MasterDetailFrame.maxColumnWidth,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: MasterDetailFrame.listWidth, child: menu),
            const VerticalDivider(width: 1),
            Expanded(
              child: Stack(
                children: [
                  BesideMenu(
                    child: _RoutedPane(visible: !showHint, child: navigator),
                  ),
                  if (showHint) const _NothingSelected(icon: AppIcons.menuMore),
                ],
              ),
            ),
          ],
        ),
      );
}

/// The nested navigator beside a list or menu.
///
/// Its routes hide everything painted before them from screen readers, which
/// would include the list; the container keeps that inside. While it is not
/// [visible] it is muted for them as well.
class _RoutedPane extends StatelessWidget {
  const _RoutedPane({required this.visible, required this.child});

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) => Semantics(
        container: true,
        explicitChildNodes: true,
        child: ExcludeSemantics(
          excluding: !visible,
          child: TickerMode(enabled: visible, child: child),
        ),
      );
}

/// Marks a page shown beside the menu it is reached through, so it needs no way back to it.
class BesideMenu extends InheritedWidget {
  /// Marks [child].
  const BesideMenu({required super.child, super.key});

  /// Whether [context] lies beside the menu.
  static bool contains(BuildContext context) =>
      context.getInheritedWidgetOfExactType<BesideMenu>() != null;

  @override
  bool updateShouldNotify(BesideMenu oldWidget) => false;
}

class _Centered extends StatelessWidget {
  const _Centered({required this.maxWidth, required this.child});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      );
}

class _NothingSelected extends StatelessWidget {
  const _NothingSelected({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Center(
          child: EmptyState(
            icon: icon,
            title: context.tr.menu.detail_pane.title,
            message: context.tr.menu.detail_pane.message,
          ),
        ),
      );
}
