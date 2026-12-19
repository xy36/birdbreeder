import 'dart:math' as math;

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_node.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/services.dart';

/// Pan and zoom area for a pedigree, with buttons and keyboard shortcuts to
/// zoom and to fit the whole tree on screen.
///
/// The content sits in a [RepaintBoundary] keyed by [repaintKey], which is
/// also used to measure it and to export it as an image. The tree is fitted
/// on the first frame and again whenever [fitKey] changes. [builder] gets
/// the detail level for the current zoom and only reruns when it changes.
class PedigreeViewport extends StatefulWidget {
  /// Creates the viewport.
  const PedigreeViewport({
    required this.repaintKey,
    required this.fitKey,
    required this.builder,
    this.onEscape,
    super.key,
  });

  final GlobalKey repaintKey;
  final Object fitKey;
  final Widget Function(BuildContext context, PedigreeDetail detail) builder;

  /// Called when the user presses Escape.
  final VoidCallback? onEscape;

  /// Smallest and largest zoom factor.
  static const double minScale = 0.15;
  static const double maxScale = 3;

  @override
  State<PedigreeViewport> createState() => _PedigreeViewportState();
}

class _PedigreeViewportState extends State<PedigreeViewport> {
  final _controller = TransformationController();
  final ValueNotifier<PedigreeDetail> _detail =
      ValueNotifier(PedigreeDetail.normal);
  Size _viewport = Size.zero;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateDetail);
    _fitAfterLayout();
  }

  @override
  void didUpdateWidget(PedigreeViewport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.fitKey != widget.fitKey) _fitAfterLayout();
  }

  @override
  void dispose() {
    _controller.dispose();
    _detail.dispose();
    super.dispose();
  }

  void _updateDetail() => _detail.value =
      PedigreeDetail.forScale(_controller.value.getMaxScaleOnAxis());

  void _fitAfterLayout() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _fit());

  /// Scales the tree to fit the viewport (never above 100 %) and centers it.
  void _fit() {
    final content = widget.repaintKey.currentContext?.size;
    if (!mounted || content == null || _viewport.isEmpty) return;
    final scale = math
        .min(
          math.min(
            _viewport.width / content.width,
            _viewport.height / content.height,
          ),
          1,
        )
        .clamp(PedigreeViewport.minScale, 1)
        .toDouble();
    final dx = math.max(0, _viewport.width - content.width * scale) / 2;
    final dy = math.max(0, _viewport.height - content.height * scale) / 2;
    _controller.value = Matrix4.translationValues(dx, dy, 0)
      ..multiply(Matrix4.diagonal3Values(scale, scale, scale));
  }

  /// Zooms by [factor] around the middle of the viewport.
  void _zoom(double factor) {
    final current = _controller.value.getMaxScaleOnAxis();
    final target = (current * factor)
        .clamp(PedigreeViewport.minScale, PedigreeViewport.maxScale);
    final applied = target / current;
    final cx = _viewport.width / 2;
    final cy = _viewport.height / 2;
    _controller.value = Matrix4.translationValues(cx, cy, 0)
      ..multiply(Matrix4.diagonal3Values(applied, applied, applied))
      ..multiply(Matrix4.translationValues(-cx, -cy, 0))
      ..multiply(_controller.value);
  }

  void _pan(double dx, double dy) => _controller.value =
      Matrix4.translationValues(dx, dy, 0)..multiply(_controller.value);

  @override
  Widget build(BuildContext context) {
    void zoomIn() => _zoom(1.25);
    void zoomOut() => _zoom(0.8);
    return CallbackShortcuts(
      bindings: {
        const CharacterActivator('+'): zoomIn,
        const SingleActivator(LogicalKeyboardKey.numpadAdd): zoomIn,
        const CharacterActivator('-'): zoomOut,
        const SingleActivator(LogicalKeyboardKey.numpadSubtract): zoomOut,
        const CharacterActivator('0'): _fit,
        const SingleActivator(LogicalKeyboardKey.numpad0): _fit,
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _pan(80, 0),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () =>
            _pan(-80, 0),
        const SingleActivator(LogicalKeyboardKey.arrowUp): () => _pan(0, 80),
        const SingleActivator(LogicalKeyboardKey.arrowDown): () => _pan(0, -80),
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            widget.onEscape?.call(),
      },
      child: Focus(
        autofocus: true,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.biggest;
            // A new width (rotation, resized window) refits; a new height
            // alone comes from the selection card and keeps the zoom.
            if (_viewport.width != size.width && !_viewport.isEmpty) {
              _fitAfterLayout();
            }
            _viewport = size;
            final background =
                Theme.of(context).colorScheme.surfaceContainerLowest;
            return Stack(
              children: [
                Positioned.fill(child: ColoredBox(color: background)),
                Positioned.fill(
                  child: InteractiveViewer(
                    transformationController: _controller,
                    constrained: false,
                    minScale: PedigreeViewport.minScale,
                    maxScale: PedigreeViewport.maxScale,
                    boundaryMargin: const EdgeInsets.all(400),
                    child: RepaintBoundary(
                      key: widget.repaintKey,
                      child: ColoredBox(
                        color: background,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
                          child: ValueListenableBuilder(
                            valueListenable: _detail,
                            builder: (context, detail, _) =>
                                widget.builder(context, detail),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 12,
                  bottom: 12,
                  child: _ZoomControls(
                    onZoomIn: zoomIn,
                    onZoomOut: zoomOut,
                    onFit: _fit,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Floating buttons to zoom in, zoom out and fit the tree.
class _ZoomControls extends StatelessWidget {
  const _ZoomControls({
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onFit,
  });

  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onFit;

  @override
  Widget build(BuildContext context) {
    final p = context.tr.pedigree;
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surfaceContainer,
      elevation: 3,
      shadowColor: cs.shadow,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: '${p.zoom_in} (+)',
              icon: const Icon(AppIcons.zoomIn),
              onPressed: onZoomIn,
            ),
            IconButton(
              tooltip: '${p.zoom_out} (−)',
              icon: const Icon(AppIcons.zoomOut),
              onPressed: onZoomOut,
            ),
            IconButton(
              tooltip: '${p.fit} (0)',
              icon: const Icon(AppIcons.fitScreen),
              onPressed: onFit,
            ),
          ],
        ),
      ),
    );
  }
}
