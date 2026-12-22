import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/more/more_page.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';

/// The lists that birds and bookings refer to, and the trash, as one page
/// of the browser's navigation.
@RoutePage()
class MasterDataPage extends StatelessWidget {
  /// Creates the page.
  const MasterDataPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: SharedAppBarWithDrawer(
          title: MenuPage.masterData.getLabel(context),
        ),
        body: const _MasterDataMenu(),
      );
}

/// The master data lists as a menu on the left of a wide screen, beside the
/// one chosen from it.
class MasterDataPane extends StatelessWidget {
  /// Creates the pane.
  const MasterDataPane({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text(MenuPage.masterData.getLabel(context)),
          automaticallyImplyLeading: false,
        ),
        body: _MasterDataMenu(
          selected: context.watch<MenuCubit>().state.page,
        ),
      );
}

class _MasterDataMenu extends StatelessWidget {
  const _MasterDataMenu({this.selected});

  final MenuPage? selected;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          MenuPageCard(pages: MenuPage.masterDataPages, selected: selected),
        ],
      );
}
