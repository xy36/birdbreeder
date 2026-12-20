// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'breeding_planner_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlannedPair {
  String? get maleId;
  String? get femaleId;

  /// Create a copy of PlannedPair
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlannedPairCopyWith<PlannedPair> get copyWith =>
      _$PlannedPairCopyWithImpl<PlannedPair>(this as PlannedPair, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlannedPair &&
            (identical(other.maleId, maleId) || other.maleId == maleId) &&
            (identical(other.femaleId, femaleId) ||
                other.femaleId == femaleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, maleId, femaleId);

  @override
  String toString() {
    return 'PlannedPair(maleId: $maleId, femaleId: $femaleId)';
  }
}

/// @nodoc
abstract mixin class $PlannedPairCopyWith<$Res> {
  factory $PlannedPairCopyWith(
          PlannedPair value, $Res Function(PlannedPair) _then) =
      _$PlannedPairCopyWithImpl;
  @useResult
  $Res call({String? maleId, String? femaleId});
}

/// @nodoc
class _$PlannedPairCopyWithImpl<$Res> implements $PlannedPairCopyWith<$Res> {
  _$PlannedPairCopyWithImpl(this._self, this._then);

  final PlannedPair _self;
  final $Res Function(PlannedPair) _then;

  /// Create a copy of PlannedPair
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? maleId = freezed,
    Object? femaleId = freezed,
  }) {
    return _then(_self.copyWith(
      maleId: freezed == maleId
          ? _self.maleId
          : maleId // ignore: cast_nullable_to_non_nullable
              as String?,
      femaleId: freezed == femaleId
          ? _self.femaleId
          : femaleId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PlannedPair].
extension PlannedPairPatterns on PlannedPair {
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
    TResult Function(_PlannedPair value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedPair() when $default != null:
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
    TResult Function(_PlannedPair value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedPair():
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
    TResult? Function(_PlannedPair value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedPair() when $default != null:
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
    TResult Function(String? maleId, String? femaleId)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedPair() when $default != null:
        return $default(_that.maleId, _that.femaleId);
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
    TResult Function(String? maleId, String? femaleId) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedPair():
        return $default(_that.maleId, _that.femaleId);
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
    TResult? Function(String? maleId, String? femaleId)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedPair() when $default != null:
        return $default(_that.maleId, _that.femaleId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PlannedPair extends PlannedPair {
  const _PlannedPair({this.maleId, this.femaleId}) : super._();

  @override
  final String? maleId;
  @override
  final String? femaleId;

  /// Create a copy of PlannedPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlannedPairCopyWith<_PlannedPair> get copyWith =>
      __$PlannedPairCopyWithImpl<_PlannedPair>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PlannedPair &&
            (identical(other.maleId, maleId) || other.maleId == maleId) &&
            (identical(other.femaleId, femaleId) ||
                other.femaleId == femaleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, maleId, femaleId);

  @override
  String toString() {
    return 'PlannedPair(maleId: $maleId, femaleId: $femaleId)';
  }
}

/// @nodoc
abstract mixin class _$PlannedPairCopyWith<$Res>
    implements $PlannedPairCopyWith<$Res> {
  factory _$PlannedPairCopyWith(
          _PlannedPair value, $Res Function(_PlannedPair) _then) =
      __$PlannedPairCopyWithImpl;
  @override
  @useResult
  $Res call({String? maleId, String? femaleId});
}

/// @nodoc
class __$PlannedPairCopyWithImpl<$Res> implements _$PlannedPairCopyWith<$Res> {
  __$PlannedPairCopyWithImpl(this._self, this._then);

  final _PlannedPair _self;
  final $Res Function(_PlannedPair) _then;

  /// Create a copy of PlannedPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? maleId = freezed,
    Object? femaleId = freezed,
  }) {
    return _then(_PlannedPair(
      maleId: freezed == maleId
          ? _self.maleId
          : maleId // ignore: cast_nullable_to_non_nullable
              as String?,
      femaleId: freezed == femaleId
          ? _self.femaleId
          : femaleId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$BreedingPlannerState {
  /// Drafts in order; the last one is always empty, ready for new birds.
  List<PlannedPair> get drafts;

  /// Index of the draft that a tapped bird goes to.
  int get focused;

  /// Species the candidate lists show, or null for all.
  String? get speciesId;

  /// Create a copy of BreedingPlannerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BreedingPlannerStateCopyWith<BreedingPlannerState> get copyWith =>
      _$BreedingPlannerStateCopyWithImpl<BreedingPlannerState>(
          this as BreedingPlannerState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BreedingPlannerState &&
            const DeepCollectionEquality().equals(other.drafts, drafts) &&
            (identical(other.focused, focused) || other.focused == focused) &&
            (identical(other.speciesId, speciesId) ||
                other.speciesId == speciesId));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(drafts), focused, speciesId);

  @override
  String toString() {
    return 'BreedingPlannerState(drafts: $drafts, focused: $focused, speciesId: $speciesId)';
  }
}

/// @nodoc
abstract mixin class $BreedingPlannerStateCopyWith<$Res> {
  factory $BreedingPlannerStateCopyWith(BreedingPlannerState value,
          $Res Function(BreedingPlannerState) _then) =
      _$BreedingPlannerStateCopyWithImpl;
  @useResult
  $Res call({List<PlannedPair> drafts, int focused, String? speciesId});
}

/// @nodoc
class _$BreedingPlannerStateCopyWithImpl<$Res>
    implements $BreedingPlannerStateCopyWith<$Res> {
  _$BreedingPlannerStateCopyWithImpl(this._self, this._then);

  final BreedingPlannerState _self;
  final $Res Function(BreedingPlannerState) _then;

  /// Create a copy of BreedingPlannerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? drafts = null,
    Object? focused = null,
    Object? speciesId = freezed,
  }) {
    return _then(_self.copyWith(
      drafts: null == drafts
          ? _self.drafts
          : drafts // ignore: cast_nullable_to_non_nullable
              as List<PlannedPair>,
      focused: null == focused
          ? _self.focused
          : focused // ignore: cast_nullable_to_non_nullable
              as int,
      speciesId: freezed == speciesId
          ? _self.speciesId
          : speciesId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [BreedingPlannerState].
extension BreedingPlannerStatePatterns on BreedingPlannerState {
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
    TResult Function(_BreedingPlannerState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BreedingPlannerState() when $default != null:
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
    TResult Function(_BreedingPlannerState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BreedingPlannerState():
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
    TResult? Function(_BreedingPlannerState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BreedingPlannerState() when $default != null:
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
    TResult Function(List<PlannedPair> drafts, int focused, String? speciesId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BreedingPlannerState() when $default != null:
        return $default(_that.drafts, _that.focused, _that.speciesId);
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
    TResult Function(List<PlannedPair> drafts, int focused, String? speciesId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BreedingPlannerState():
        return $default(_that.drafts, _that.focused, _that.speciesId);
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
    TResult? Function(List<PlannedPair> drafts, int focused, String? speciesId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BreedingPlannerState() when $default != null:
        return $default(_that.drafts, _that.focused, _that.speciesId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BreedingPlannerState implements BreedingPlannerState {
  const _BreedingPlannerState(
      {final List<PlannedPair> drafts = const [PlannedPair()],
      this.focused = 0,
      this.speciesId})
      : _drafts = drafts;

  /// Drafts in order; the last one is always empty, ready for new birds.
  final List<PlannedPair> _drafts;

  /// Drafts in order; the last one is always empty, ready for new birds.
  @override
  @JsonKey()
  List<PlannedPair> get drafts {
    if (_drafts is EqualUnmodifiableListView) return _drafts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_drafts);
  }

  /// Index of the draft that a tapped bird goes to.
  @override
  @JsonKey()
  final int focused;

  /// Species the candidate lists show, or null for all.
  @override
  final String? speciesId;

  /// Create a copy of BreedingPlannerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BreedingPlannerStateCopyWith<_BreedingPlannerState> get copyWith =>
      __$BreedingPlannerStateCopyWithImpl<_BreedingPlannerState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BreedingPlannerState &&
            const DeepCollectionEquality().equals(other._drafts, _drafts) &&
            (identical(other.focused, focused) || other.focused == focused) &&
            (identical(other.speciesId, speciesId) ||
                other.speciesId == speciesId));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_drafts), focused, speciesId);

  @override
  String toString() {
    return 'BreedingPlannerState(drafts: $drafts, focused: $focused, speciesId: $speciesId)';
  }
}

/// @nodoc
abstract mixin class _$BreedingPlannerStateCopyWith<$Res>
    implements $BreedingPlannerStateCopyWith<$Res> {
  factory _$BreedingPlannerStateCopyWith(_BreedingPlannerState value,
          $Res Function(_BreedingPlannerState) _then) =
      __$BreedingPlannerStateCopyWithImpl;
  @override
  @useResult
  $Res call({List<PlannedPair> drafts, int focused, String? speciesId});
}

/// @nodoc
class __$BreedingPlannerStateCopyWithImpl<$Res>
    implements _$BreedingPlannerStateCopyWith<$Res> {
  __$BreedingPlannerStateCopyWithImpl(this._self, this._then);

  final _BreedingPlannerState _self;
  final $Res Function(_BreedingPlannerState) _then;

  /// Create a copy of BreedingPlannerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? drafts = null,
    Object? focused = null,
    Object? speciesId = freezed,
  }) {
    return _then(_BreedingPlannerState(
      drafts: null == drafts
          ? _self._drafts
          : drafts // ignore: cast_nullable_to_non_nullable
              as List<PlannedPair>,
      focused: null == focused
          ? _self.focused
          : focused // ignore: cast_nullable_to_non_nullable
              as int,
      speciesId: freezed == speciesId
          ? _self.speciesId
          : speciesId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
