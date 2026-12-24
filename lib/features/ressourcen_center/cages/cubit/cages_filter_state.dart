import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cages_filter_state.freezed.dart';

/// How a cage is used at the moment.
enum CageUse { empty, occupied, breeding }

enum CageSortField { name, created, capacity }

@freezed
abstract class CagesFilterState with _$CagesFilterState {
  const factory CagesFilterState({
    @Default([]) List<CageType> types,
    @Default([]) List<CageUse> uses,
    @Default('') String query,
    @Default(CageSortField.name) CageSortField sortField,
    @Default(true) bool sortAsc,
  }) = _CagesFilterState;
}
