import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/widgets/app_user_card.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/floating_header_scroll_view.dart';

/// Hub for every page that is not a primary destination.
@RoutePage()
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FloatingHeaderScrollView(
        header: SharedAppBarWithDrawer(title: context.tr.menu.more.title),
        slivers: const [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverToBoxAdapter(child: MoreMenu()),
          ),
        ],
      ),
    );
  }
}

/// The "More" hub as a menu on the left of a wide screen, beside the page
/// chosen from it.
class MoreMenuPane extends StatelessWidget {
  /// Creates the pane.
  const MoreMenuPane({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr.menu.more.title),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          MoreMenu(selected: context.watch<MenuCubit>().state.page),
        ],
      ),
    );
  }
}

/// The user card and the sections of the "More" hub.
class MoreMenu extends StatelessWidget {
  /// Creates the menu; [selected] is highlighted.
  const MoreMenu({this.selected, super.key});

  /// The page shown beside the menu, if any.
  final MenuPage? selected;

  @override
  Widget build(BuildContext context) {
    final sections = context.tr.menu.sections;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () =>
              context.read<MenuCubit>().emitMenuState(MenuPage.account),
          child: const AppUserCard(),
        ),
        const SizedBox(height: 20),
        _Section(
          icon: AppIcons.menuDashboard,
          label: sections.insights,
          selected: selected,
          pages: const [MenuPage.dashboard],
        ),
        _Section(
          icon: AppIcons.storage,
          label: sections.data,
          selected: selected,
          pages: const [
            MenuPage.contacts,
            MenuPage.species,
            MenuPage.cages,
            MenuPage.colors,
            MenuPage.financesCategories,
            MenuPage.passportImport,
            MenuPage.trash,
          ],
        ),
        _Section(
          icon: AppIcons.menuAccount,
          label: sections.settings,
          selected: selected,
          pages: const [MenuPage.account],
        ),
      ],
    );
  }
}

/// A labelled card listing [pages] as tappable rows.
class _Section extends StatelessWidget {
  const _Section({
    required this.icon,
    required this.label,
    required this.pages,
    this.selected,
  });

  final IconData icon;
  final String label;
  final List<MenuPage> pages;
  final MenuPage? selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccountSectionLabel(icon: icon, label: label),
          MenuPageCard(pages: pages, selected: selected),
        ],
      ),
    );
  }
}

/// A card listing [pages] as rows that open them.
class MenuPageCard extends StatelessWidget {
  /// Creates the card; [selected] is highlighted.
  const MenuPageCard({required this.pages, this.selected, super.key});

  /// The pages, in order.
  final List<MenuPage> pages;

  /// The page shown beside the menu, if any.
  final MenuPage? selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AccountCard(
      child: Column(
        children: [
          for (final (index, page) in pages.indexed)
            _Highlighted(
              selected: page == selected,
              child: AccountRow(
                badge: AccountIconBadge(
                  icon: page.icon,
                  background: scheme.primaryContainer,
                  foreground: scheme.onPrimaryContainer,
                ),
                title: page.getLabel(context),
                subtitle: Text(page.getSubtitle(context)),
                trailing: const Icon(AppIcons.chevronRight),
                showDivider: index < pages.length - 1,
                onTap: () => context.read<MenuCubit>().emitMenuState(page),
              ),
            ),
        ],
      ),
    );
  }
}

/// Tints the row of the page shown beside the menu.
class _Highlighted extends StatelessWidget {
  const _Highlighted({required this.selected, required this.child});

  final bool selected;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!selected) return child;
    return Semantics(
      selected: true,
      child: ColoredBox(
        color: Theme.of(context).colorScheme.secondaryContainer,
        child: child,
      ),
    );
  }
}
