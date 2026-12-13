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
