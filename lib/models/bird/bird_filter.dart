import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bird_filter.freezed.dart';

/// What the birds overview can be filtered by.
enum BirdFilterDimension {
  species,
  sex,
  color,
  cage,
  owner,

  /// Sale status and the filters that are only on or off.
  more;

  /// The name of this filter.
  String labelOf(BuildContext context) => switch (this) {
        species => context.tr.common.species,
        sex => context.tr.common.sex.name,
        color => context.tr.common.color,
        cage => context.tr.common.cage,
        owner => context.tr.common.owner,
        more => context.tr.birds.filter.more_title,
      };
}

enum BirdSort {
  updated,
  age,
  ring;

  String getDisplayName(BuildContext context) {
    switch (this) {
      case BirdSort.updated:
        return context.tr.common.sorting.updated;
      case BirdSort.age:
        return context.tr.common.sorting.age;
      case BirdSort.ring:
        return context.tr.common.sorting.ringnumber;
    }
  }
}

@freezed
abstract class BirdFilter with _$BirdFilter {
  const factory BirdFilter({
    @Default([]) List<String> speciesIds,
    String? speciesName,
    @Default([]) List<String> cageIds,
    String? cageName,
    @Default([]) List<String> colorIds,
    String? colorName,
    @Default([]) List<String> ownerIds,
    @Default([]) List<Sex> sexes,
    @Default([SaleStatus.notForSale, SaleStatus.listed, SaleStatus.reserved])
    List<SaleStatus> saleStatus,
    @Default(false) bool showDeceased,

    /// Shows ancestors that arrived with a bird passport. They are kept for
    /// pedigrees only, so lists hide them unless asked.
    @Default(false) bool showExternal,

    /// Narrow to birds whose species carries the corresponding flag. Both
    /// live on the species, not the bird, so they resolve through
    /// `speciesResolved`.
    @Default(false) bool endangeredOnly,
    @Default(false) bool reportableOnly,
    @Default(BirdSort.updated) BirdSort? sort,
    @Default(false) bool sortAscending,
  }) = _BirdFilter;

  const BirdFilter._();

  /// This filter with [dimension] set as in [baseline].
  BirdFilter cleared(BirdFilterDimension dimension, BirdFilter baseline) =>
      switch (dimension) {
        BirdFilterDimension.species => copyWith(
            speciesIds: baseline.speciesIds,
            speciesName: baseline.speciesName,
          ),
        BirdFilterDimension.color => copyWith(
            colorIds: baseline.colorIds,
            colorName: baseline.colorName,
          ),
        BirdFilterDimension.cage => copyWith(
            cageIds: baseline.cageIds,
            cageName: baseline.cageName,
          ),
        BirdFilterDimension.owner => copyWith(ownerIds: baseline.ownerIds),
        BirdFilterDimension.sex => copyWith(sexes: baseline.sexes),
        BirdFilterDimension.more => copyWith(
            saleStatus: baseline.saleStatus,
            showDeceased: baseline.showDeceased,
            showExternal: baseline.showExternal,
            endangeredOnly: baseline.endangeredOnly,
            reportableOnly: baseline.reportableOnly,
          ),
      };

  /// Whether [dimension] is set differently than in [baseline].
  ///
  /// The order in which values were chosen does not matter.
  bool differsIn(BirdFilterDimension dimension, BirdFilter baseline) =>
      switch (dimension) {
        BirdFilterDimension.species =>
          !_sameValues(speciesIds, baseline.speciesIds),
        BirdFilterDimension.color => !_sameValues(colorIds, baseline.colorIds),
        BirdFilterDimension.cage => !_sameValues(cageIds, baseline.cageIds),
        BirdFilterDimension.owner => !_sameValues(ownerIds, baseline.ownerIds),
        BirdFilterDimension.sex => !_sameValues(sexes, baseline.sexes),
        BirdFilterDimension.more =>
          !_sameValues(saleStatus, baseline.saleStatus) ||
              showDeceased != baseline.showDeceased ||
              showExternal != baseline.showExternal ||
              endangeredOnly != baseline.endangeredOnly ||
              reportableOnly != baseline.reportableOnly,
      };

  static bool _sameValues<T>(List<T> a, List<T> b) =>
      a.length == b.length && a.toSet().containsAll(b);
}
