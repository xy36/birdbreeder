import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/shared/widgets/dialogs/discard_changes_dialog.dart';

/// Marks a list shown beside its detail on a wide screen.
///
/// Lists open details through [openDetail], which asks this widget whether
/// the new detail replaces the open one or is pushed on top, as on a phone.
class MasterPane extends InheritedWidget {
  /// Marks [child] as the list pane.
  const MasterPane({required super.child, super.key});

  /// Whether [context] lies inside a list pane.
  static bool contains(BuildContext context) =>
      context.getInheritedWidgetOfExactType<MasterPane>() != null;

  @override
  bool updateShouldNotify(MasterPane oldWidget) => false;
}

/// Marks the detail side of a list shown beside its detail.
class DetailPane extends InheritedWidget {
  /// Marks [child], the nested navigator, as the detail side.
  const DetailPane({required super.child, super.key});

  /// Whether the page of [context] is the first detail opened beside its
  /// list.
  ///
  /// Such a page needs no back button: the list it would return to is
  /// already on screen, and picking another entry there replaces it. A page
  /// opened on top of it, such as a pedigree, keeps its back button.
  static bool isFirstDetail(BuildContext context) {
    if (context.getInheritedWidgetOfExactType<DetailPane>() == null) {
      return false;
    }
    final stack = context.router.stackData;
    final mine = context.routeData;
    return stack.length > 1 && stack[1].key == mine.key;
  }

  @override
  bool updateShouldNotify(DetailPane oldWidget) => false;
}

/// Opens [route] as the detail of the list that [context] belongs to.
///
/// Beside a list, the new detail replaces the open one instead of stacking
/// on it. If the open detail is a form for a new entry, the user is asked
/// first, because replacing it would drop what they typed.
Future<T?> openDetail<T extends Object?>(
  BuildContext context,
  PageRouteInfo<dynamic> route,
) async {
  final router = context.router;
  if (MasterPane.contains(context) && router.stackData.length > 1) {
    if (_isUnsavedForm(router.topRoute) &&
        await showDialog<bool>(
              context: context,
              builder: (_) => const DiscardChangesDialog(),
            ) !=
            true) {
      return null;
    }
    router.popUntilRoot();
  }
  return router.push<T>(route);
}

/// Forms that hold input only until they are saved.
bool _isUnsavedForm(RouteData<dynamic> route) => switch (route.name) {
      BirdRoute.name => route.argsAs<BirdRouteArgs>().bird == null,
      ContactDetailsRoute.name => true,
      _ => false,
    };
