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
    final sections = context.tr.menu.sections;
    return Scaffold(
      body: FloatingHeaderScrollView(
        header: SharedAppBarWithDrawer(title: context.tr.menu.more.title),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverList.list(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () =>
                      context.read<MenuCubit>().emitMenuState(MenuPage.account),
                  child: const AppUserCard(),
                ),
                const SizedBox(height: 20),
                _Section(
                  icon: AppIcons.storage,
                  label: sections.data,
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
                  pages: const [MenuPage.account],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A labelled card listing [pages] as tappable rows.
class _Section extends StatelessWidget {
  const _Section({
    required this.icon,
    required this.label,
    required this.pages,
  });

  final IconData icon;
  final String label;
  final List<MenuPage> pages;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccountSectionLabel(icon: icon, label: label),
          AccountCard(
            child: Column(
              children: [
                for (final (index, page) in pages.indexed)
                  AccountRow(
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
