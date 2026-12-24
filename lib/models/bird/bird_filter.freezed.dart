// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bird_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BirdFilter {
  List<String> get speciesIds;
  String? get speciesName;
  List<String> get cageIds;
  String? get cageName;
  List<String> get colorIds;
  String? get colorName;
  List<String> get ownerIds;
  List<Sex> get sexes;
  List<SaleStatus> get saleStatus;
  bool get showDeceased;

  /// Shows ancestors that arrived with a bird passport. They are kept for
  /// pedigrees only, so lists hide them unless asked.
  bool get showExternal;

  /// Narrow to birds whose species carries the corresponding flag. Both
  /// live on the species, not the bird, so they resolve through
  /// `speciesResolved`.
  bool get endangeredOnly;
  bool get reportableOnly;
  BirdSort? get sort;
  bool get sortAscending;

  /// Create a copy of BirdFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BirdFilterCopyWith<BirdFilter> get copyWith =>
      _$BirdFilterCopyWithImpl<BirdFilter>(this as BirdFilter, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BirdFilter &&
            const DeepCollectionEquality()
                .equals(other.speciesIds, speciesIds) &&
            (identical(other.speciesName, speciesName) ||
                other.speciesName == speciesName) &&
            const DeepCollectionEquality().equals(other.cageIds, cageIds) &&
            (identical(other.cageName, cageName) ||
                other.cageName == cageName) &&
            const DeepCollectionEquality().equals(other.colorIds, colorIds) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            const DeepCollectionEquality().equals(other.ownerIds, ownerIds) &&
            const DeepCollectionEquality().equals(other.sexes, sexes) &&
            const DeepCollectionEquality()
                .equals(other.saleStatus, saleStatus) &&
            (identical(other.showDeceased, showDeceased) ||
                other.showDeceased == showDeceased) &&
            (identical(other.showExternal, showExternal) ||
                other.showExternal == showExternal) &&
            (identical(other.endangeredOnly, endangeredOnly) ||
                other.endangeredOnly == endangeredOnly) &&
            (identical(other.reportableOnly, reportableOnly) ||
                other.reportableOnly == reportableOnly) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.sortAscending, sortAscending) ||
                other.sortAscending == sortAscending));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(speciesIds),
      speciesName,
      const DeepCollectionEquality().hash(cageIds),
      cageName,
      const DeepCollectionEquality().hash(colorIds),
      colorName,
      const DeepCollectionEquality().hash(ownerIds),
      const DeepCollectionEquality().hash(sexes),
      const DeepCollectionEquality().hash(saleStatus),
      showDeceased,
      showExternal,
      endangeredOnly,
      reportableOnly,
      sort,
      sortAscending);

  @override
  String toString() {
    return 'BirdFilter(speciesIds: $speciesIds, speciesName: $speciesName, cageIds: $cageIds, cageName: $cageName, colorIds: $colorIds, colorName: $colorName, ownerIds: $ownerIds, sexes: $sexes, saleStatus: $saleStatus, showDeceased: $showDeceased, showExternal: $showExternal, endangeredOnly: $endangeredOnly, reportableOnly: $reportableOnly, sort: $sort, sortAscending: $sortAscending)';
  }
}

/// @nodoc
abstract mixin class $BirdFilterCopyWith<$Res> {
  factory $BirdFilterCopyWith(
          BirdFilter value, $Res Function(BirdFilter) _then) =
      _$BirdFilterCopyWithImpl;
  @useResult
  $Res call(
      {List<String> speciesIds,
      String? speciesName,
      List<String> cageIds,
      String? cageName,
      List<String> colorIds,
      String? colorName,
      List<String> ownerIds,
      List<Sex> sexes,
      List<SaleStatus> saleStatus,
      bool showDeceased,
      bool showExternal,
      bool endangeredOnly,
      bool reportableOnly,
      BirdSort? sort,
      bool sortAscending});
}

/// @nodoc
class _$BirdFilterCopyWithImpl<$Res> implements $BirdFilterCopyWith<$Res> {
  _$BirdFilterCopyWithImpl(this._self, this._then);

  final BirdFilter _self;
  final $Res Function(BirdFilter) _then;

  /// Create a copy of BirdFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? speciesIds = null,
    Object? speciesName = freezed,
    Object? cageIds = null,
    Object? cageName = freezed,
    Object? colorIds = null,
    Object? colorName = freezed,
    Object? ownerIds = null,
    Object? sexes = null,
    Object? saleStatus = null,
    Object? showDeceased = null,
    Object? showExternal = null,
    Object? endangeredOnly = null,
    Object? reportableOnly = null,
    Object? sort = freezed,
    Object? sortAscending = null,
  }) {
    return _then(_self.copyWith(
      speciesIds: null == speciesIds
          ? _self.speciesIds
          : speciesIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      speciesName: freezed == speciesName
          ? _self.speciesName
          : speciesName // ignore: cast_nullable_to_non_nullable
              as String?,
      cageIds: null == cageIds
          ? _self.cageIds
          : cageIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      cageName: freezed == cageName
          ? _self.cageName
          : cageName // ignore: cast_nullable_to_non_nullable
              as String?,
      colorIds: null == colorIds
          ? _self.colorIds
          : colorIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      colorName: freezed == colorName
          ? _self.colorName
          : colorName // ignore: cast_nullable_to_non_nullable
              as String?,
      ownerIds: null == ownerIds
          ? _self.ownerIds
          : ownerIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sexes: null == sexes
          ? _self.sexes
          : sexes // ignore: cast_nullable_to_non_nullable
              as List<Sex>,
      saleStatus: null == saleStatus
          ? _self.saleStatus
          : saleStatus // ignore: cast_nullable_to_non_nullable
              as List<SaleStatus>,
      showDeceased: null == showDeceased
          ? _self.showDeceased
          : showDeceased // ignore: cast_nullable_to_non_nullable
              as bool,
      showExternal: null == showExternal
          ? _self.showExternal
          : showExternal // ignore: cast_nullable_to_non_nullable
              as bool,
      endangeredOnly: null == endangeredOnly
          ? _self.endangeredOnly
          : endangeredOnly // ignore: cast_nullable_to_non_nullable
              as bool,
      reportableOnly: null == reportableOnly
          ? _self.reportableOnly
          : reportableOnly // ignore: cast_nullable_to_non_nullable
              as bool,
      sort: freezed == sort
          ? _self.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as BirdSort?,
      sortAscending: null == sortAscending
          ? _self.sortAscending
          : sortAscending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [BirdFilter].
extension BirdFilterPatterns on BirdFilter {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_BirdFilter value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BirdFilter() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_BirdFilter value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BirdFilter():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_BirdFilter value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BirdFilter() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            List<String> speciesIds,
            String? speciesName,
            List<String> cageIds,
            String? cageName,
            List<String> colorIds,
            String? colorName,
            List<String> ownerIds,
            List<Sex> sexes,
            List<SaleStatus> saleStatus,
            bool showDeceased,
            bool showExternal,
            bool endangeredOnly,
            bool reportableOnly,
            BirdSort? sort,
            bool sortAscending)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BirdFilter() when $default != null:
        return $default(
            _that.speciesIds,
            _that.speciesName,
            _that.cageIds,
            _that.cageName,
            _that.colorIds,
            _that.colorName,
            _that.ownerIds,
            _that.sexes,
            _that.saleStatus,
            _that.showDeceased,
            _that.showExternal,
            _that.endangeredOnly,
            _that.reportableOnly,
            _that.sort,
            _that.sortAscending);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            List<String> speciesIds,
            String? speciesName,
            List<String> cageIds,
            String? cageName,
            List<String> colorIds,
            String? colorName,
            List<String> ownerIds,
            List<Sex> sexes,
            List<SaleStatus> saleStatus,
            bool showDeceased,
            bool showExternal,
            bool endangeredOnly,
            bool reportableOnly,
            BirdSort? sort,
            bool sortAscending)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BirdFilter():
        return $default(
            _that.speciesIds,
            _that.speciesName,
            _that.cageIds,
            _that.cageName,
            _that.colorIds,
            _that.colorName,
            _that.ownerIds,
            _that.sexes,
            _that.saleStatus,
            _that.showDeceased,
            _that.showExternal,
            _that.endangeredOnly,
            _that.reportableOnly,
            _that.sort,
            _that.sortAscending);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            List<String> speciesIds,
            String? speciesName,
            List<String> cageIds,
            String? cageName,
            List<String> colorIds,
            String? colorName,
            List<String> ownerIds,
            List<Sex> sexes,
            List<SaleStatus> saleStatus,
            bool showDeceased,
            bool showExternal,
            bool endangeredOnly,
            bool reportableOnly,
            BirdSort? sort,
            bool sortAscending)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BirdFilter() when $default != null:
        return $default(
            _that.speciesIds,
            _that.speciesName,
            _that.cageIds,
            _that.cageName,
            _that.colorIds,
            _that.colorName,
            _that.ownerIds,
            _that.sexes,
            _that.saleStatus,
            _that.showDeceased,
            _that.showExternal,
            _that.endangeredOnly,
            _that.reportableOnly,
            _that.sort,
            _that.sortAscending);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BirdFilter extends BirdFilter {
  const _BirdFilter(
      {final List<String> speciesIds = const [],
      this.speciesName,
      final List<String> cageIds = const [],
      this.cageName,
      final List<String> colorIds = const [],
      this.colorName,
      final List<String> ownerIds = const [],
      final List<Sex> sexes = const [],
      final List<SaleStatus> saleStatus = const [
        SaleStatus.notForSale,
        SaleStatus.listed,
        SaleStatus.reserved
      ],
      this.showDeceased = false,
      this.showExternal = false,
      this.endangeredOnly = false,
      this.reportableOnly = false,
      this.sort = BirdSort.updated,
      this.sortAscending = false})
      : _speciesIds = speciesIds,
        _cageIds = cageIds,
        _colorIds = colorIds,
        _ownerIds = ownerIds,
        _sexes = sexes,
        _saleStatus = saleStatus,
        super._();

  final List<String> _speciesIds;
  @override
  @JsonKey()
  List<String> get speciesIds {
    if (_speciesIds is EqualUnmodifiableListView) return _speciesIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_speciesIds);
  }

  @override
  final String? speciesName;
  final List<String> _cageIds;
  @override
  @JsonKey()
  List<String> get cageIds {
    if (_cageIds is EqualUnmodifiableListView) return _cageIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cageIds);
  }

  @override
  final String? cageName;
  final List<String> _colorIds;
  @override
  @JsonKey()
  List<String> get colorIds {
    if (_colorIds is EqualUnmodifiableListView) return _colorIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colorIds);
  }

  @override
  final String? colorName;
  final List<String> _ownerIds;
  @override
  @JsonKey()
  List<String> get ownerIds {
    if (_ownerIds is EqualUnmodifiableListView) return _ownerIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ownerIds);
  }

  final List<Sex> _sexes;
  @override
  @JsonKey()
  List<Sex> get sexes {
    if (_sexes is EqualUnmodifiableListView) return _sexes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sexes);
  }

  final List<SaleStatus> _saleStatus;
  @override
  @JsonKey()
  List<SaleStatus> get saleStatus {
    if (_saleStatus is EqualUnmodifiableListView) return _saleStatus;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_saleStatus);
  }

  @override
  @JsonKey()
  final bool showDeceased;

  /// Shows ancestors that arrived with a bird passport. They are kept for
  /// pedigrees only, so lists hide them unless asked.
  @override
  @JsonKey()
  final bool showExternal;

  /// Narrow to birds whose species carries the corresponding flag. Both
  /// live on the species, not the bird, so they resolve through
  /// `speciesResolved`.
  @override
  @JsonKey()
  final bool endangeredOnly;
  @override
  @JsonKey()
  final bool reportableOnly;
  @override
  @JsonKey()
  final BirdSort? sort;
  @override
  @JsonKey()
  final bool sortAscending;

  /// Create a copy of BirdFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BirdFilterCopyWith<_BirdFilter> get copyWith =>
      __$BirdFilterCopyWithImpl<_BirdFilter>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BirdFilter &&
            const DeepCollectionEquality()
                .equals(other._speciesIds, _speciesIds) &&
            (identical(other.speciesName, speciesName) ||
                other.speciesName == speciesName) &&
            const DeepCollectionEquality().equals(other._cageIds, _cageIds) &&
            (identical(other.cageName, cageName) ||
                other.cageName == cageName) &&
            const DeepCollectionEquality().equals(other._colorIds, _colorIds) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            const DeepCollectionEquality().equals(other._ownerIds, _ownerIds) &&
            const DeepCollectionEquality().equals(other._sexes, _sexes) &&
            const DeepCollectionEquality()
                .equals(other._saleStatus, _saleStatus) &&
            (identical(other.showDeceased, showDeceased) ||
                other.showDeceased == showDeceased) &&
            (identical(other.showExternal, showExternal) ||
                other.showExternal == showExternal) &&
            (identical(other.endangeredOnly, endangeredOnly) ||
                other.endangeredOnly == endangeredOnly) &&
            (identical(other.reportableOnly, reportableOnly) ||
                other.reportableOnly == reportableOnly) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.sortAscending, sortAscending) ||
                other.sortAscending == sortAscending));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_speciesIds),
      speciesName,
      const DeepCollectionEquality().hash(_cageIds),
      cageName,
      const DeepCollectionEquality().hash(_colorIds),
      colorName,
      const DeepCollectionEquality().hash(_ownerIds),
      const DeepCollectionEquality().hash(_sexes),
      const DeepCollectionEquality().hash(_saleStatus),
      showDeceased,
      showExternal,
      endangeredOnly,
      reportableOnly,
      sort,
      sortAscending);

  @override
  String toString() {
    return 'BirdFilter(speciesIds: $speciesIds, speciesName: $speciesName, cageIds: $cageIds, cageName: $cageName, colorIds: $colorIds, colorName: $colorName, ownerIds: $ownerIds, sexes: $sexes, saleStatus: $saleStatus, showDeceased: $showDeceased, showExternal: $showExternal, endangeredOnly: $endangeredOnly, reportableOnly: $reportableOnly, sort: $sort, sortAscending: $sortAscending)';
  }
}

/// @nodoc
abstract mixin class _$BirdFilterCopyWith<$Res>
    implements $BirdFilterCopyWith<$Res> {
  factory _$BirdFilterCopyWith(
          _BirdFilter value, $Res Function(_BirdFilter) _then) =
      __$BirdFilterCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<String> speciesIds,
      String? speciesName,
      List<String> cageIds,
      String? cageName,
      List<String> colorIds,
      String? colorName,
      List<String> ownerIds,
      List<Sex> sexes,
      List<SaleStatus> saleStatus,
      bool showDeceased,
      bool showExternal,
      bool endangeredOnly,
      bool reportableOnly,
      BirdSort? sort,
      bool sortAscending});
}

/// @nodoc
class __$BirdFilterCopyWithImpl<$Res> implements _$BirdFilterCopyWith<$Res> {
  __$BirdFilterCopyWithImpl(this._self, this._then);

  final _BirdFilter _self;
  final $Res Function(_BirdFilter) _then;

  /// Create a copy of BirdFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? speciesIds = null,
    Object? speciesName = freezed,
    Object? cageIds = null,
    Object? cageName = freezed,
    Object? colorIds = null,
    Object? colorName = freezed,
    Object? ownerIds = null,
    Object? sexes = null,
    Object? saleStatus = null,
    Object? showDeceased = null,
    Object? showExternal = null,
    Object? endangeredOnly = null,
    Object? reportableOnly = null,
    Object? sort = freezed,
    Object? sortAscending = null,
  }) {
    return _then(_BirdFilter(
      speciesIds: null == speciesIds
          ? _self._speciesIds
          : speciesIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      speciesName: freezed == speciesName
          ? _self.speciesName
          : speciesName // ignore: cast_nullable_to_non_nullable
              as String?,
      cageIds: null == cageIds
          ? _self._cageIds
          : cageIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      cageName: freezed == cageName
          ? _self.cageName
          : cageName // ignore: cast_nullable_to_non_nullable
              as String?,
      colorIds: null == colorIds
          ? _self._colorIds
          : colorIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      colorName: freezed == colorName
          ? _self.colorName
          : colorName // ignore: cast_nullable_to_non_nullable
              as String?,
      ownerIds: null == ownerIds
          ? _self._ownerIds
          : ownerIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sexes: null == sexes
          ? _self._sexes
          : sexes // ignore: cast_nullable_to_non_nullable
              as List<Sex>,
      saleStatus: null == saleStatus
          ? _self._saleStatus
          : saleStatus // ignore: cast_nullable_to_non_nullable
              as List<SaleStatus>,
      showDeceased: null == showDeceased
          ? _self.showDeceased
          : showDeceased // ignore: cast_nullable_to_non_nullable
              as bool,
      showExternal: null == showExternal
          ? _self.showExternal
          : showExternal // ignore: cast_nullable_to_non_nullable
              as bool,
      endangeredOnly: null == endangeredOnly
          ? _self.endangeredOnly
          : endangeredOnly // ignore: cast_nullable_to_non_nullable
              as bool,
      reportableOnly: null == reportableOnly
          ? _self.reportableOnly
          : reportableOnly // ignore: cast_nullable_to_non_nullable
              as bool,
      sort: freezed == sort
          ? _self.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as BirdSort?,
      sortAscending: null == sortAscending
          ? _self.sortAscending
          : sortAscending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
