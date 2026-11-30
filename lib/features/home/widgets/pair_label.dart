import 'package:birdbreeder/core/extensions/breeding_pairs_extension.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';

/// "♂ ring × ♀ ring" for a pair, or a dash when it cannot be resolved.
String pairLabel(BreedingPair? pair) {
  if (pair == null) return '—';
  final father = pair.fatherResolved?.ringNumber ?? '?';
  final mother = pair.motherResolved?.ringNumber ?? '?';
  return '${Sex.male.symbol} $father  ×  ${Sex.female.symbol} $mother';
}
