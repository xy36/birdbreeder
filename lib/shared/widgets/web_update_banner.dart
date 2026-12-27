import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/services/platform/reload/page_reload.dart';
import 'package:birdbreeder/services/web_update/web_update_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Shows "new version available – reload" above the web app (B-82).
///
/// Without [updates] (native apps) the child is returned unchanged.
class WebUpdateBanner extends StatelessWidget {
  /// Wraps [child].
  const WebUpdateBanner({
    required this.child,
    this.updates,
    this.onReload = reloadPage,
    super.key,
  });

  /// The app.
  final Widget child;

  /// Notices new deployments; `null` outside the browser.
  final WebUpdateCubit? updates;

  /// Loads the new version.
  final VoidCallback onReload;

  @override
  Widget build(BuildContext context) {
    final updates = this.updates;
    if (updates == null) return child;
    // The app stays the first child of the same column, so it keeps its
    // state when the bar appears. Painted after the app, the bar also stays
    // audible: a page hides everything painted before it from screen readers.
    return Column(
      verticalDirection: VerticalDirection.up,
      children: [
        Expanded(child: child),
        BlocBuilder<WebUpdateCubit, bool>(
          bloc: updates,
          builder: (context, available) =>
              available ? _Bar(onReload: onReload) : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.onReload});

  final VoidCallback onReload;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tr = context.tr.web_update;
    return Material(
      color: scheme.primaryContainer,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: [
              Icon(AppIcons.refresh, color: scheme.onPrimaryContainer),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  tr.available,
                  style: TextStyle(color: scheme.onPrimaryContainer),
                ),
              ),
              TextButton(onPressed: onReload, child: Text(tr.reload)),
            ],
          ),
        ),
      ),
    );
  }
}
