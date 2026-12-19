import 'dart:math' as math;

import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';

/// Width of one generation column in the pedigree, in logical pixels.
const double pedigreeColumnWidth = 180;

/// Gap between two generation columns that holds the connector lines.
const double pedigreeConnectorWidth = 28;

/// Horizontal distance from one generation column to the next.
const double pedigreeColumnStride =
    pedigreeColumnWidth + pedigreeConnectorWidth;

/// Height of one vertical slot; every leaf of the tree gets one.
const double pedigreeRowSlot = 86;

/// One card placed in a pedigree layout.
///
/// Either a real [bird], or an empty slot (bird is null) that stands for the
/// missing father ([assignSide] 0) or mother (1) of [assignChild].
class PedigreePlacement {
  /// Creates a placement at [depth] (generation column) and [center] (slot).
  const PedigreePlacement({
    required this.index,
    required this.depth,
    required this.center,
    this.towardFocal,
    this.bird,
    this.focal = false,
    this.commonAncestor = false,
    this.assignChild,
    this.assignSide,
  });

  /// Position of this placement in [PedigreeLayout.nodes].
  final int index;

  /// Index of the neighbouring placement one step closer to the focal bird,
  /// null for the focal bird itself.
  final int? towardFocal;

  final int depth;
  final double center;
  final Bird? bird;
  final bool focal;

  /// Whether the bird contributes to the focal bird's inbreeding.
  final bool commonAncestor;

  final Bird? assignChild;
  final int? assignSide;
}

/// A connector between two placements, given by their indices.
typedef PedigreeEdge = ({int from, int to});

/// Tidy layered layout of a pedigree: leaves get sequential slots and every
/// inner card is centered over its branches.
///
/// The same bird can appear several times (that is what inbreeding looks
/// like), so placements, not birds, form the tree.
abstract class PedigreeLayout {
  final List<PedigreePlacement> nodes = [];
  int maxDepth = 0;
  double totalLeaves = 0;

  /// Connectors from each placement to the one closer to the focal bird.
  List<PedigreeEdge> get edges => [
        for (final node in nodes)
          if (node.towardFocal case final from?) (from: from, to: node.index),
      ];

  /// Size of the laid-out tree in logical pixels.
  double get width =>
      (maxDepth + 1) * pedigreeColumnStride - pedigreeConnectorWidth;
  double get height => math.max(pedigreeRowSlot, totalLeaves * pedigreeRowSlot);

  /// Indices of every placement of [birdId] and of all placements on the way
  /// from there to the focal bird. Empty when the bird is not in the tree.
  Set<int> pathTo(String birdId) {
    final path = <int>{};
    for (final node in nodes) {
      if (node.bird?.id != birdId) continue;
      int? at = node.index;
      while (at != null && path.add(at)) {
        at = nodes[at].towardFocal;
      }
    }
    return path;
  }

  /// Reserves the slot for a placement that is filled in after its branches.
  int reserve() {
    nodes.add(const PedigreePlacement(index: -1, depth: 0, center: 0));
    return nodes.length - 1;
  }

  double nextLeaf() {
    final center = totalLeaves + 0.5;
    totalLeaves += 1;
    return center;
  }
}

/// Ancestors of the focal bird: father branch on top, mother below. A missing
/// parent becomes an empty slot that ends the branch.
class AncestorLayout extends PedigreeLayout {
  /// Lays out up to `maxGenerations` generations above [focal].
  AncestorLayout(
    Bird focal,
    this._maxGenerations, {
    Set<String> commonAncestorIds = const {},
  }) : _common = commonAncestorIds {
    _place(focal, 0, null, const {});
  }

  final int _maxGenerations;
  final Set<String> _common;

  double _place(Bird bird, int depth, int? towardFocal, Set<String> seen) {
    maxDepth = math.max(maxDepth, depth);
    final index = reserve();
    final centers = <double>[];
    // The seen set guards against cycles in faulty data.
    if (depth < _maxGenerations && !seen.contains(bird.id)) {
      final next = {...seen, bird.id};
      for (var side = 0; side < 2; side++) {
        final parent = side == 0 ? bird.fatherResolved : bird.motherResolved;
        centers.add(
          parent != null && !seen.contains(parent.id)
              ? _place(parent, depth + 1, index, next)
              : _placeEmpty(bird, side, depth + 1, index),
        );
      }
    }
    final center =
        centers.isEmpty ? nextLeaf() : (centers.first + centers.last) / 2;
    nodes[index] = PedigreePlacement(
      index: index,
      towardFocal: towardFocal,
      depth: depth,
      center: center,
      bird: bird,
      focal: towardFocal == null,
      commonAncestor: _common.contains(bird.id),
    );
    return center;
  }

  double _placeEmpty(Bird child, int side, int depth, int towardFocal) {
    maxDepth = math.max(maxDepth, depth);
    final index = reserve();
    final center = nextLeaf();
    nodes[index] = PedigreePlacement(
      index: index,
      towardFocal: towardFocal,
      depth: depth,
      center: center,
      assignChild: child,
      assignSide: side,
    );
    return center;
  }
}

/// Descendants of the focal bird; a bird may have any number of children.
class DescendantLayout extends PedigreeLayout {
  /// Lays out up to `maxGenerations` generations below [focal].
  DescendantLayout(Bird focal, this._maxGenerations) {
    _place(focal, 0, null, const {});
  }

  final int _maxGenerations;

  double _place(Bird bird, int depth, int? towardFocal, Set<String> seen) {
    maxDepth = math.max(maxDepth, depth);
    final index = reserve();
    final next = {...seen, bird.id};
    final children = depth >= _maxGenerations
        ? const <Bird>[]
        : bird.childrenResolved.where((c) => !next.contains(c.id)).toList();
    final centers = [
      for (final child in children) _place(child, depth + 1, index, next),
    ];
    final center =
        centers.isEmpty ? nextLeaf() : (centers.first + centers.last) / 2;
    nodes[index] = PedigreePlacement(
      index: index,
      towardFocal: towardFocal,
      depth: depth,
      center: center,
      bird: bird,
      focal: towardFocal == null,
    );
    return center;
  }
}
