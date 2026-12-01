// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'breeding_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BreedingTally {
  /// Number of clutches (broods).
  int get clutches;

  /// Eggs laid.
  int get laid;

  /// Eggs known to be fertile: candled as fertile, hatched or died in the
  /// shell.
  int get fertile;

  /// Eggs candled as infertile.
  int get infertile;

  /// Chicks hatched.
  int get hatched;

  /// Fertile eggs that died before hatching.
  int get diedInShell;

  /// Young that left the nest.
  int get fledged;

  /// Chicks that died before fledging.
  int get diedInNest;

  /// Create a copy of BreedingTally
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BreedingTallyCopyWith<BreedingTally> get copyWith =>
      _$BreedingTallyCopyWithImpl<BreedingTally>(
          this as BreedingTally, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BreedingTally &&
            (identical(other.clutches, clutches) ||
                other.clutches == clutches) &&
            (identical(other.laid, laid) || other.laid == laid) &&
            (identical(other.fertile, fertile) || other.fertile == fertile) &&
            (identical(other.infertile, infertile) ||
                other.infertile == infertile) &&
            (identical(other.hatched, hatched) || other.hatched == hatched) &&
            (identical(other.diedInShell, diedInShell) ||
                other.diedInShell == diedInShell) &&
            (identical(other.fledged, fledged) || other.fledged == fledged) &&
            (identical(other.diedInNest, diedInNest) ||
                other.diedInNest == diedInNest));
  }

  @override
  int get hashCode => Object.hash(runtimeType, clutches, laid, fertile,
      infertile, hatched, diedInShell, fledged, diedInNest);

  @override
  String toString() {
    return 'BreedingTally(clutches: $clutches, laid: $laid, fertile: $fertile, infertile: $infertile, hatched: $hatched, diedInShell: $diedInShell, fledged: $fledged, diedInNest: $diedInNest)';
  }
}

/// @nodoc
abstract mixin class $BreedingTallyCopyWith<$Res> {
  factory $BreedingTallyCopyWith(
          BreedingTally value, $Res Function(BreedingTally) _then) =
      _$BreedingTallyCopyWithImpl;
  @useResult
  $Res call(
      {int clutches,
      int laid,
      int fertile,
      int infertile,
      int hatched,
      int diedInShell,
      int fledged,
      int diedInNest});
}

/// @nodoc
class _$BreedingTallyCopyWithImpl<$Res>
    implements $BreedingTallyCopyWith<$Res> {
  _$BreedingTallyCopyWithImpl(this._self, this._then);

  final BreedingTally _self;
  final $Res Function(BreedingTally) _then;

  /// Create a copy of BreedingTally
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clutches = null,
    Object? laid = null,
    Object? fertile = null,
    Object? infertile = null,
    Object? hatched = null,
    Object? diedInShell = null,
    Object? fledged = null,
    Object? diedInNest = null,
  }) {
    return _then(_self.copyWith(
      clutches: null == clutches
          ? _self.clutches
          : clutches // ignore: cast_nullable_to_non_nullable
              as int,
      laid: null == laid
          ? _self.laid
          : laid // ignore: cast_nullable_to_non_nullable
              as int,
      fertile: null == fertile
          ? _self.fertile
          : fertile // ignore: cast_nullable_to_non_nullable
              as int,
      infertile: null == infertile
          ? _self.infertile
          : infertile // ignore: cast_nullable_to_non_nullable
              as int,
      hatched: null == hatched
          ? _self.hatched
          : hatched // ignore: cast_nullable_to_non_nullable
              as int,
      diedInShell: null == diedInShell
          ? _self.diedInShell
          : diedInShell // ignore: cast_nullable_to_non_nullable
              as int,
      fledged: null == fledged
          ? _self.fledged
          : fledged // ignore: cast_nullable_to_non_nullable
              as int,
      diedInNest: null == diedInNest
          ? _self.diedInNest
          : diedInNest // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [BreedingTally].
extension BreedingTallyPatterns on BreedingTally {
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
    TResult Function(_BreedingTally value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BreedingTally() when $default != null:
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
    TResult Function(_BreedingTally value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BreedingTally():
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
    TResult? Function(_BreedingTally value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BreedingTally() when $default != null:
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
    TResult Function(int clutches, int laid, int fertile, int infertile,
            int hatched, int diedInShell, int fledged, int diedInNest)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BreedingTally() when $default != null:
        return $default(
            _that.clutches,
            _that.laid,
            _that.fertile,
            _that.infertile,
            _that.hatched,
            _that.diedInShell,
            _that.fledged,
            _that.diedInNest);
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
    TResult Function(int clutches, int laid, int fertile, int infertile,
            int hatched, int diedInShell, int fledged, int diedInNest)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BreedingTally():
        return $default(
            _that.clutches,
            _that.laid,
            _that.fertile,
            _that.infertile,
            _that.hatched,
            _that.diedInShell,
            _that.fledged,
            _that.diedInNest);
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
    TResult? Function(int clutches, int laid, int fertile, int infertile,
            int hatched, int diedInShell, int fledged, int diedInNest)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BreedingTally() when $default != null:
        return $default(
            _that.clutches,
            _that.laid,
            _that.fertile,
            _that.infertile,
            _that.hatched,
            _that.diedInShell,
            _that.fledged,
            _that.diedInNest);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BreedingTally extends BreedingTally {
  const _BreedingTally(
      {this.clutches = 0,
      this.laid = 0,
      this.fertile = 0,
      this.infertile = 0,
      this.hatched = 0,
      this.diedInShell = 0,
      this.fledged = 0,
      this.diedInNest = 0})
      : super._();

  /// Number of clutches (broods).
  @override
  @JsonKey()
  final int clutches;

  /// Eggs laid.
  @override
  @JsonKey()
  final int laid;

  /// Eggs known to be fertile: candled as fertile, hatched or died in the
  /// shell.
  @override
  @JsonKey()
  final int fertile;

  /// Eggs candled as infertile.
  @override
  @JsonKey()
  final int infertile;

  /// Chicks hatched.
  @override
  @JsonKey()
  final int hatched;

  /// Fertile eggs that died before hatching.
  @override
  @JsonKey()
  final int diedInShell;

  /// Young that left the nest.
  @override
  @JsonKey()
  final int fledged;

  /// Chicks that died before fledging.
  @override
  @JsonKey()
  final int diedInNest;

  /// Create a copy of BreedingTally
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BreedingTallyCopyWith<_BreedingTally> get copyWith =>
      __$BreedingTallyCopyWithImpl<_BreedingTally>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BreedingTally &&
            (identical(other.clutches, clutches) ||
                other.clutches == clutches) &&
            (identical(other.laid, laid) || other.laid == laid) &&
            (identical(other.fertile, fertile) || other.fertile == fertile) &&
            (identical(other.infertile, infertile) ||
                other.infertile == infertile) &&
            (identical(other.hatched, hatched) || other.hatched == hatched) &&
            (identical(other.diedInShell, diedInShell) ||
                other.diedInShell == diedInShell) &&
            (identical(other.fledged, fledged) || other.fledged == fledged) &&
            (identical(other.diedInNest, diedInNest) ||
                other.diedInNest == diedInNest));
  }

  @override
  int get hashCode => Object.hash(runtimeType, clutches, laid, fertile,
      infertile, hatched, diedInShell, fledged, diedInNest);

  @override
  String toString() {
    return 'BreedingTally(clutches: $clutches, laid: $laid, fertile: $fertile, infertile: $infertile, hatched: $hatched, diedInShell: $diedInShell, fledged: $fledged, diedInNest: $diedInNest)';
  }
}

/// @nodoc
abstract mixin class _$BreedingTallyCopyWith<$Res>
    implements $BreedingTallyCopyWith<$Res> {
  factory _$BreedingTallyCopyWith(
          _BreedingTally value, $Res Function(_BreedingTally) _then) =
      __$BreedingTallyCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int clutches,
      int laid,
      int fertile,
      int infertile,
      int hatched,
      int diedInShell,
      int fledged,
      int diedInNest});
}

/// @nodoc
class __$BreedingTallyCopyWithImpl<$Res>
    implements _$BreedingTallyCopyWith<$Res> {
  __$BreedingTallyCopyWithImpl(this._self, this._then);

  final _BreedingTally _self;
  final $Res Function(_BreedingTally) _then;

  /// Create a copy of BreedingTally
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? clutches = null,
    Object? laid = null,
    Object? fertile = null,
    Object? infertile = null,
    Object? hatched = null,
    Object? diedInShell = null,
    Object? fledged = null,
    Object? diedInNest = null,
  }) {
    return _then(_BreedingTally(
      clutches: null == clutches
          ? _self.clutches
          : clutches // ignore: cast_nullable_to_non_nullable
              as int,
      laid: null == laid
          ? _self.laid
          : laid // ignore: cast_nullable_to_non_nullable
              as int,
      fertile: null == fertile
          ? _self.fertile
          : fertile // ignore: cast_nullable_to_non_nullable
              as int,
      infertile: null == infertile
          ? _self.infertile
          : infertile // ignore: cast_nullable_to_non_nullable
              as int,
      hatched: null == hatched
          ? _self.hatched
          : hatched // ignore: cast_nullable_to_non_nullable
              as int,
      diedInShell: null == diedInShell
          ? _self.diedInShell
          : diedInShell // ignore: cast_nullable_to_non_nullable
              as int,
      fledged: null == fledged
          ? _self.fledged
          : fledged // ignore: cast_nullable_to_non_nullable
              as int,
      diedInNest: null == diedInNest
          ? _self.diedInNest
          : diedInNest // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
