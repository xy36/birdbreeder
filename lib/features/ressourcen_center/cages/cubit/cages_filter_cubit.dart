import 'package:birdbreeder/features/ressourcen_center/cages/cubit/cages_filter_state.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/shared/utils/natural_compare.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CagesFilterCubit extends Cubit<CagesFilterState> {
  CagesFilterCubit() : super(const CagesFilterState());

  /// Whether the user set any filter; searching and sorting are none.
  bool get isFiltered => state.types.isNotEmpty || state.uses.isNotEmpty;

  /// Shows only cages of these types, or all if empty.
  void setTypes(List<CageType> types) => emit(state.copyWith(types: types));

  /// Shows only cages used in one of these ways, or all if empty.
  void setUses(List<CageUse> uses) => emit(state.copyWith(uses: uses));

  void setQuery(String q) => emit(state.copyWith(query: q));

  void setSort(CageSortField field, bool ascending) =>
      emit(state.copyWith(sortField: field, sortAsc: ascending));

  /// Takes back all filters and keeps the search and the sorting.
  void reset() => emit(state.copyWith(types: const [], uses: const []));

  /// Filter cages by current state. `occupiedByCage` maps cage id → count;
  /// [breedingCageIds] are the cages with a running brood. Pass [filter] to
  /// see what another filter would leave.
  List<Cage> filterCages(
    List<Cage> cages,
    Map<String, int> occupiedByCage, {
    Set<String> breedingCageIds = const {},
    CagesFilterState? filter,
  }) {
    final f = filter ?? state;
    final q = f.query.trim().toLowerCase();
    final filtered = cages.where((c) {
      if (f.types.isNotEmpty && !f.types.contains(c.type)) return false;
      final isEmpty = (occupiedByCage[c.id] ?? 0) == 0;
      final matchesUse = f.uses.isEmpty ||
          f.uses.any(
            (use) => switch (use) {
              CageUse.empty => isEmpty,
              CageUse.occupied => !isEmpty,
              CageUse.breeding => breedingCageIds.contains(c.id),
            },
          );
      if (!matchesUse) return false;
      if (q.isEmpty) return true;
      return (c.name ?? '').toLowerCase().contains(q) ||
          (c.location ?? '').toLowerCase().contains(q);
    }).toList();
    _sort(filtered);
    return filtered;
  }

  void _sort(List<Cage> list) {
    final dir = state.sortAsc ? 1 : -1;
    list.sort((a, b) {
      switch (state.sortField) {
        case CageSortField.name:
          return dir * naturalCompare(a.name ?? '', b.name ?? '');
        case CageSortField.created:
          final ac = a.created ?? DateTime(1970);
          final bc = b.created ?? DateTime(1970);
          return dir * ac.compareTo(bc);
        case CageSortField.capacity:
          return dir * (a.capacity ?? 0).compareTo(b.capacity ?? 0);
      }
    });
  }

  /// Group cages by location, `''` for those without one. Preserves
  /// insertion order.
  Map<String, List<Cage>> groupByLocation(List<Cage> cages) {
    final map = <String, List<Cage>>{};
    for (final c in cages) {
      final loc = (c.location?.trim().isNotEmpty ?? false) ? c.location! : '';
      (map[loc] ??= []).add(c);
    }
    return map;
  }
}
