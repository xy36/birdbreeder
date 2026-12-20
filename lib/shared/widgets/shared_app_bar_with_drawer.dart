import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:birdbreeder/features/menu/presentation/master_detail/master_detail_frame.dart';
import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/shared/icons.dart';

/// App bar of the pages the navigation shell shows directly.
///
/// Primary destinations have no leading button; the bottom bar or the rail
/// is the way out. Pages reached through "More" get a back button to it.
class SharedAppBarWithDrawer extends StatelessWidget
    implements PreferredSizeWidget {
  const SharedAppBarWithDrawer({
    super.key,
    this.title,
    this.actions,
    this.hideMenuButton = false,
    this.titleWidget,
    this.bottom,
  });

  final String? title;

  final Widget? titleWidget;

  final List<Widget>? actions;

  /// Suppresses the back-to-"More" button, e.g. when the page is shown as a
  /// picker inside a sheet.
  final bool hideMenuButton;

  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    final page = context.watch<MenuCubit?>()?.state.page;
    final showBack = !hideMenuButton &&
        (page?.isUnderMore ?? false) &&
        !BesideMenu.contains(context);
    return AppBar(
      title: titleWidget ?? Text(title ?? ''),
      actions: actions,
      bottom: bottom,
      automaticallyImplyLeading: false,
      leading: showBack
          ? IconButton(
              icon: const Icon(AppIcons.arrowBack),
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: () =>
                  context.read<MenuCubit>().emitMenuState(MenuPage.more),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );
}
