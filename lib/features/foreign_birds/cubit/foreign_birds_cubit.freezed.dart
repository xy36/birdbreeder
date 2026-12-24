// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'foreign_birds_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ForeignBirdsState {
  /// Birds the user chose or left out, against what was suggested.
  Map<String, bool> get choices;
  ForeignBirdsStatus get status;

  /// The birds taken over, as they were before.
  List<Bird> get before;

  /// Create a copy of ForeignBirdsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ForeignBirdsStateCopyWith<ForeignBirdsState> get copyWith =>
      _$ForeignBirdsStateCopyWithImpl<ForeignBirdsState>(
          this as ForeignBirdsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ForeignBirdsState &&
            const DeepCollectionEquality().equals(other.choices, choices) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.before, before));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(choices),
      status,
      const DeepCollectionEquality().hash(before));

  @override
  String toString() {
    return 'ForeignBirdsState(choices: $choices, status: $status, before: $before)';
  }
}

/// @nodoc
abstract mixin class $ForeignBirdsStateCopyWith<$Res> {
  factory $ForeignBirdsStateCopyWith(
          ForeignBirdsState value, $Res Function(ForeignBirdsState) _then) =
      _$ForeignBirdsStateCopyWithImpl;
  @useResult
  $Res call(
      {Map<String, bool> choices,
      ForeignBirdsStatus status,
      List<Bird> before});
}

/// @nodoc
class _$ForeignBirdsStateCopyWithImpl<$Res>
    implements $ForeignBirdsStateCopyWith<$Res> {
  _$ForeignBirdsStateCopyWithImpl(this._self, this._then);

  final ForeignBirdsState _self;
  final $Res Function(ForeignBirdsState) _then;

  /// Create a copy of ForeignBirdsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? choices = null,
    Object? status = null,
    Object? before = null,
  }) {
    return _then(_self.copyWith(
      choices: null == choices
          ? _self.choices
          : choices // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as ForeignBirdsStatus,
      before: null == before
          ? _self.before
          : before // ignore: cast_nullable_to_non_nullable
              as List<Bird>,
    ));
  }
}

/// Adds pattern-matching-related methods to [ForeignBirdsState].
extension ForeignBirdsStatePatterns on ForeignBirdsState {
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
    TResult Function(_ForeignBirdsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ForeignBirdsState() when $default != null:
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
    TResult Function(_ForeignBirdsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ForeignBirdsState():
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
    TResult? Function(_ForeignBirdsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ForeignBirdsState() when $default != null:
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
    TResult Function(Map<String, bool> choices, ForeignBirdsStatus status,
            List<Bird> before)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ForeignBirdsState() when $default != null:
        return $default(_that.choices, _that.status, _that.before);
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
    TResult Function(Map<String, bool> choices, ForeignBirdsStatus status,
            List<Bird> before)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ForeignBirdsState():
        return $default(_that.choices, _that.status, _that.before);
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
    TResult? Function(Map<String, bool> choices, ForeignBirdsStatus status,
            List<Bird> before)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ForeignBirdsState() when $default != null:
        return $default(_that.choices, _that.status, _that.before);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ForeignBirdsState implements ForeignBirdsState {
  const _ForeignBirdsState(
      {final Map<String, bool> choices = const {},
      this.status = ForeignBirdsStatus.choosing,
      final List<Bird> before = const []})
      : _choices = choices,
        _before = before;

  /// Birds the user chose or left out, against what was suggested.
  final Map<String, bool> _choices;

  /// Birds the user chose or left out, against what was suggested.
  @override
  @JsonKey()
  Map<String, bool> get choices {
    if (_choices is EqualUnmodifiableMapView) return _choices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_choices);
  }

  @override
  @JsonKey()
  final ForeignBirdsStatus status;

  /// The birds taken over, as they were before.
  final List<Bird> _before;

  /// The birds taken over, as they were before.
  @override
  @JsonKey()
  List<Bird> get before {
    if (_before is EqualUnmodifiableListView) return _before;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_before);
  }

  /// Create a copy of ForeignBirdsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ForeignBirdsStateCopyWith<_ForeignBirdsState> get copyWith =>
      __$ForeignBirdsStateCopyWithImpl<_ForeignBirdsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ForeignBirdsState &&
            const DeepCollectionEquality().equals(other._choices, _choices) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._before, _before));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_choices),
      status,
      const DeepCollectionEquality().hash(_before));

  @override
  String toString() {
    return 'ForeignBirdsState(choices: $choices, status: $status, before: $before)';
  }
}

/// @nodoc
abstract mixin class _$ForeignBirdsStateCopyWith<$Res>
    implements $ForeignBirdsStateCopyWith<$Res> {
  factory _$ForeignBirdsStateCopyWith(
          _ForeignBirdsState value, $Res Function(_ForeignBirdsState) _then) =
      __$ForeignBirdsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Map<String, bool> choices,
      ForeignBirdsStatus status,
      List<Bird> before});
}

/// @nodoc
class __$ForeignBirdsStateCopyWithImpl<$Res>
    implements _$ForeignBirdsStateCopyWith<$Res> {
  __$ForeignBirdsStateCopyWithImpl(this._self, this._then);

  final _ForeignBirdsState _self;
  final $Res Function(_ForeignBirdsState) _then;

  /// Create a copy of ForeignBirdsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? choices = null,
    Object? status = null,
    Object? before = null,
  }) {
    return _then(_ForeignBirdsState(
      choices: null == choices
          ? _self._choices
          : choices // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as ForeignBirdsStatus,
      before: null == before
          ? _self._before
          : before // ignore: cast_nullable_to_non_nullable
              as List<Bird>,
    ));
  }
}

// dart format on
