import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/core/genetics/inbreeding_calculator.dart';
import 'package:birdbreeder/core/routing/app_router.dart';
import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_detail_panel.dart';
import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_layout.dart';
import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_node.dart';
import 'package:birdbreeder/features/birds/presentation/pedigree/pedigree_viewport.dart';
import 'package:birdbreeder/features/export/data/export_file_writer.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/services/platform/files/shareable_file.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/layout/breakpoints.dart';
import 'package:birdbreeder/shared/widgets/bottom_sheet/bottom_sheet_header.dart';
import 'package:birdbreeder/shared/widgets/inbreeding_banner.dart';
import 'package:birdbreeder/shared/widgets/inbreeding_details_sheet.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';
import 'package:flutter/rendering.dart';

/// Pedigree ("Stammbaum") of a focal bird: its ancestors or descendants.
///
/// Tapping a bird selects it: its details show beside the tree on wide
/// screens and in a card at the bottom on narrow ones, and the lines from it
/// to the focal bird are highlighted. "Center here" makes the selected bird
/// the new focal bird; a trail above the tree leads back.
@RoutePage()
class PedigreePage extends StatefulWidget {
  const PedigreePage({required this.bird, super.key});

  final Bird bird;

  /// From this width on the details sit in a panel next to the tree.
  static const double widePanelBreakpoint = Breakpoints.expanded;

  @override
  State<PedigreePage> createState() => _PedigreePageState();
}

class _PedigreePageState extends State<PedigreePage> {
  /// Depth cap representing "Alle" — generation g holds 2^g slots, so an
  /// unbounded depth could explode the layout on cyclic or very deep data.
  static const int _allCap = 8;

  /// Selectable view depths; [_allCap] is shown as "Alle".
  static const List<int> _options = [2, 3, 4, _allCap];

  /// Current ancestor/descendant depth cap.
  int _depthLimit = 4;

  /// Selected section: 0 = ancestors, 1 = descendants.
  int _tab = 0;

  /// Ids of the birds the user centered on, the current focal bird last.
  late List<String> _trail = <String>[widget.bird.id];

  /// Bird the user tapped; null means the focal bird.
  String? _selectedId;

  final GlobalKey _treeKey = GlobalKey();

  /// Opens a sheet to choose the displayed pedigree depth.
  Future<void> _pickDepth(BuildContext button) async {
    final picked = await openSheet<int>(
      button,
      _DepthSheet(
        options: _options,
        allCap: _allCap,
        selected: _depthLimit,
      ),
      anchored: true,
    );
    if (picked != null) setState(() => _depthLimit = picked);
  }

  /// Makes [bird] the focal bird; a bird already on the trail cuts it back.
  void _center(Bird bird) => setState(() {
        final at = _trail.indexOf(bird.id);
        _trail = at < 0 ? [..._trail, bird.id] : _trail.sublist(0, at + 1);
        _selectedId = null;
      });

  void _back() => setState(() {
        _trail = _trail.sublist(0, _trail.length - 1);
        _selectedId = null;
      });

  void _select(Bird? bird) => setState(() => _selectedId = bird?.id);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BirdBreederCubit, BirdBreederState>(
      builder: (context, state) {
        final birds = state.birdBreederResources.birds;
        Bird? find(String? id) =>
            id == null ? null : birds.firstOrNullWhere((b) => b.id == id);
        final focal = find(_trail.last) ?? widget.bird;
        final selected = find(_selectedId) ?? focal;
        final isFocal = selected.id == focal.id;
        final stats = _PedigreeStats.of(
          focal,
          generationCap: _allCap,
          descendantCap: _allCap,
        );
        final actions = PedigreeSelectionActions(
          onCenter: () => _center(selected),
          onOpenProfile: () => context.router.push(BirdRoute(bird: selected)),
          onSelect: _select,
          onClose: () => _select(null),
        );
        final tree = PedigreeViewport(
          key: ValueKey(_tab),
          repaintKey: _treeKey,
          fitKey: (focal.id, _depthLimit, _tab),
          onEscape: () => _select(null),
          builder: (context, detail) => _TreeCanvas(
            layout: _tab == 0
                ? AncestorLayout(
                    focal,
                    _depthLimit,
                    commonAncestorIds: stats.commonAncestorIds,
                  )
                : DescendantLayout(focal, _depthLimit),
            showHeader: _tab == 0,
            detail: detail,
            selectedId: isFocal ? null : selected.id,
            onSelect: _select,
          ),
        );

        return PopScope(
          canPop: _trail.length == 1,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _back();
          },
          child: Scaffold(
            appBar: _PedigreeAppBar(
              focal: focal,
              depthLabel: _depthLimit == _allCap ? '∞' : '$_depthLimit',
              onPickDepth: _pickDepth,
              onShare: () => _shareTree(
                context,
                _treeKey,
                context.tr.pedigree.share_filename(
                  Ring: focal.ringNumber ?? 'vogel',
                ),
              ),
            ),
            body: LayoutBuilder(
              builder: (context, constraints) {
                final wide =
                    constraints.maxWidth >= PedigreePage.widePanelBreakpoint;
                final main = Column(
                  children: [
                    _StatsStrip(stats: stats),
                    if (_trail.length > 1)
                      _TrailBar(
                        birds: [for (final id in _trail) find(id)],
                        onTap: _center,
                      ),
                    Expanded(child: tree),
                    if (!wide && _selectedId != null)
                      PedigreeSelectionCard(
                        bird: selected,
                        isFocal: isFocal,
                        actions: actions,
                      ),
                  ],
                );
                if (!wide) return main;
                return Row(
                  children: [
                    Expanded(child: main),
                    const VerticalDivider(width: 1),
                    SizedBox(
                      width: 340,
                      child: PedigreeDetailPanel(
                        bird: selected,
                        isFocal: isFocal,
                        actions: actions,
                      ),
                    ),
                  ],
                );
              },
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (index) => setState(() => _tab = index),
              destinations: [
                NavigationDestination(
                  icon: const Icon(AppIcons.arrowUp),
                  label: context.tr.pedigree.section_ancestors,
                ),
                NavigationDestination(
                  icon: const Icon(AppIcons.arrowDown),
                  label: context.tr.pedigree.section_descendants,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PedigreeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _PedigreeAppBar({
    required this.focal,
    required this.depthLabel,
    required this.onPickDepth,
    required this.onShare,
  });

  final Bird focal;
  final String depthLabel;
  final ValueChanged<BuildContext> onPickDepth;
  final VoidCallback onShare;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final theme = Theme.of(context);
    return AppBar(
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(tr.pedigree.title),
          Text(
            focal.ringNumber ?? '',
            style: theme.textTheme.bodySmall?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        Builder(
          builder: (button) => IconButton(
            tooltip: tr.pedigree.depth,
            icon: Badge(
              label: Text(depthLabel),
              child: const Icon(AppIcons.depth),
            ),
            onPressed: () => onPickDepth(button),
          ),
        ),
        IconButton(
          icon: const Icon(AppIcons.iosShare),
          tooltip: tr.pedigree.share,
          onPressed: onShare,
        ),
      ],
    );
  }
}

/// Trail of the birds the user centered on; tapping one goes back to it.
class _TrailBar extends StatelessWidget {
  const _TrailBar({required this.birds, required this.onTap});

  final List<Bird?> birds;
  final ValueChanged<Bird> onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        border: Border(bottom: BorderSide(color: cs.outlineVariant)),
      ),
      child: Semantics(
        label: context.tr.pedigree.trail,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          reverse: true,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Row(
            children: [
              for (final (index, bird) in birds.indexed) ...[
                if (index > 0)
                  Icon(
                    AppIcons.chevronRight,
                    size: 16,
                    color: cs.onSurfaceVariant,
                  ),
                TextButton(
                  onPressed: bird == null || index == birds.length - 1
                      ? null
                      : () => onTap(bird),
                  child: Text(bird?.ringNumber ?? '—'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The laid-out tree: generation headers, connector lines and cards.
class _TreeCanvas extends StatelessWidget {
  const _TreeCanvas({
    required this.layout,
    required this.showHeader,
    required this.detail,
    required this.selectedId,
    required this.onSelect,
  });

  final PedigreeLayout layout;
  final bool showHeader;
  final PedigreeDetail detail;
  final String? selectedId;
  final ValueChanged<Bird> onSelect;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final selected = selectedId;
    final path = selected == null ? const <int>{} : layout.pathTo(selected);
    bool dimmed(PedigreePlacement node) =>
        path.isNotEmpty && !path.contains(node.index);

    return SizedBox(
      width: layout.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showHeader) ...[
            _HeaderRow(depth: layout.maxDepth),
            const SizedBox(height: 6),
          ],
          SizedBox(
            height: layout.height,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _EdgePainter(
                      nodes: layout.nodes,
                      edges: layout.edges,
                      path: path,
                      color: cs.outline,
                      highlight: cs.primary,
                    ),
                  ),
                ),
                for (final node in layout.nodes)
                  Positioned(
                    left: node.depth * pedigreeColumnStride,
                    top: node.center * pedigreeRowSlot - pedigreeRowSlot / 2,
                    width: pedigreeColumnWidth,
                    height: pedigreeRowSlot,
                    child: Center(
                      child: switch (node.bird) {
                        final bird? => PedigreeNodeCard(
                            bird: bird,
                            detail: detail,
                            focal: node.focal,
                            commonAncestor: node.commonAncestor,
                            selected: bird.id == selected,
                            dimmed: dimmed(node),
                            onTap: () => onSelect(bird),
                          ),
                        null => PedigreeUnknownCard(
                            assignChild: node.assignChild,
                            assignSide: node.assignSide,
                            dimmed: dimmed(node),
                          ),
                      },
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Draws the connectors; those on the highlighted path stand out.
class _EdgePainter extends CustomPainter {
  const _EdgePainter({
    required this.nodes,
    required this.edges,
    required this.path,
    required this.color,
    required this.highlight,
  });

  final List<PedigreePlacement> nodes;
  final List<PedigreeEdge> edges;
  final Set<int> path;
  final Color color;
  final Color highlight;

  @override
  void paint(Canvas canvas, Size size) {
    final normal = Paint()
      ..color = path.isEmpty ? color : color.withValues(alpha: 0.3)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final marked = Paint()
      ..color = highlight
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    bool onPath(PedigreeEdge edge) =>
        path.contains(edge.from) && path.contains(edge.to);
    // Marked lines go last so shared segments show the highlight.
    final ordered = [
      ...edges.where((edge) => !onPath(edge)),
      ...edges.where(onPath),
    ];
    for (final edge in ordered) {
      final from = nodes[edge.from];
      final to = nodes[edge.to];
      final fromX = from.depth * pedigreeColumnStride + pedigreeColumnWidth;
      final toX = to.depth * pedigreeColumnStride;
      final midX = (fromX + toX) / 2;
      final fromY = from.center * pedigreeRowSlot;
      final toY = to.center * pedigreeRowSlot;
      canvas.drawPath(
        Path()
          ..moveTo(fromX, fromY)
          ..lineTo(midX, fromY)
          ..lineTo(midX, toY)
          ..lineTo(toX, toY),
        onPath(edge) ? marked : normal,
      );
    }
  }

  @override
  bool shouldRepaint(_EdgePainter oldDelegate) => true;
}

/// Bottom sheet to pick how many generations of the pedigree are shown.
class _DepthSheet extends StatelessWidget {
  const _DepthSheet({
    required this.options,
    required this.allCap,
    required this.selected,
  });

  final List<int> options;
  final int allCap;
  final int selected;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.pedigree;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(title: tr.depth),
            for (final option in options)
              ListTile(
                title: Text(option == allCap ? tr.depth_all : '$option'),
                trailing: option == selected
                    ? Icon(
                        AppIcons.check,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () => Navigator.of(context).pop(option),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

/// Number of known ancestor generations above [bird], bounded by [limit].
int _ancestorDepth(Bird bird, int limit) {
  if (limit <= 0) return 0;
  final father = bird.fatherResolved;
  final mother = bird.motherResolved;
  if (father == null && mother == null) return 0;
  final fatherDepth = father == null ? 0 : _ancestorDepth(father, limit - 1);
  final motherDepth = mother == null ? 0 : _ancestorDepth(mother, limit - 1);
  return 1 + math.max(fatherDepth, motherDepth);
}

/// Aggregate pedigree metrics for the header strip and inbreeding display.
class _PedigreeStats {
  const _PedigreeStats({
    required this.generations,
    required this.ancestorsKnown,
    required this.descendants,
    required this.inbreeding,
  });

  factory _PedigreeStats.of(
    Bird focal, {
    int generationCap = 4,
    int descendantCap = 5,
  }) {
    final ancestorIds = <String>{};

    /// Collects ancestor ids of [root] up to [generationCap].
    void walkUp(Bird? bird, int depth) {
      if (bird == null ||
          depth > generationCap ||
          ancestorIds.contains(bird.id)) {
        return;
      }
      ancestorIds.add(bird.id);
      walkUp(bird.fatherResolved, depth + 1);
      walkUp(bird.motherResolved, depth + 1);
    }

    walkUp(focal.fatherResolved, 1);
    walkUp(focal.motherResolved, 1);

    final descendantIds = <String>{};
    void walkDown(Bird bird, int depth, Set<String> path) {
      if (depth >= descendantCap) return;
      for (final child in bird.childrenResolved) {
        if (path.contains(child.id)) continue;
        descendantIds.add(child.id);
        walkDown(child, depth + 1, {...path, child.id});
      }
    }

    walkDown(focal, 0, {focal.id});

    return _PedigreeStats(
      generations: _ancestorDepth(focal, generationCap),
      ancestorsKnown: ancestorIds.length,
      descendants: descendantIds.length,
      inbreeding: focal.inbreedingResult,
    );
  }

  final int generations;
  final int ancestorsKnown;
  final int descendants;

  /// Wright inbreeding coefficient of the focal bird and its contributing loops.
  final InbreedingResult inbreeding;

  /// Common ancestors contributing to the coefficient, used to mark nodes.
  Set<String> get commonAncestorIds => inbreeding.commonAncestorIds;

  bool get hasInbreeding => inbreeding.hasInbreeding;
}

/// Captures the tree behind [repaintKey] as a PNG and shares it, or
/// downloads it in the browser.
Future<void> _shareTree(
  BuildContext context,
  GlobalKey repaintKey,
  String filename,
) async {
  final boundary =
      repaintKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
  if (boundary == null) return;
  final image = await boundary.toImage(pixelRatio: 2.5);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  if (bytes == null) return;
  final file = await createShareableFile(
    bytes.buffer.asUint8List(),
    name: '$filename.png',
    mimeType: 'image/png',
  );
  await ExportFileWriter.share(file);
}

class _StatsStrip extends StatelessWidget {
  const _StatsStrip({required this.stats});

  final _PedigreeStats stats;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final p = context.tr.pedigree;
    final result = stats.inbreeding;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        border: Border(bottom: BorderSide(color: cs.outlineVariant)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _StatChip(
                label: p.stats.generations,
                value: '${stats.generations}',
              ),
              _StatChip(
                label: p.stats.ancestors,
                value: '${stats.ancestorsKnown}',
              ),
              _StatChip(
                label: p.stats.descendants,
                value: '${stats.descendants}',
              ),
            ],
          ),
          if (stats.hasInbreeding)
            InbreedingBanner(
              result: result,
              onTap: () => showInbreedingDetails(context, result),
            ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final accent = cs.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontFeatures: const [FontFeature.tabularFigures()],
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: accent,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Generation labels above the ancestor columns (Vogel, Eltern, Großeltern, …).
class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.depth});

  final int depth;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var g = 0; g <= depth; g++)
          SizedBox(
            width: g == depth ? pedigreeColumnWidth : pedigreeColumnStride,
            child: Text(
              pedigreeGenerationLabel(context, g).toUpperCase(),
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}
