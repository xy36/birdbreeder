// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_usage.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlanUsage {
  String get plan;
  int get activeBirds;
  int? get maxActiveBirds;
  DateTime? get graceEndsAt;
  bool get paused;

  /// Create a copy of PlanUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlanUsageCopyWith<PlanUsage> get copyWith =>
      _$PlanUsageCopyWithImpl<PlanUsage>(this as PlanUsage, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlanUsage &&
            (identical(other.plan, plan) || other.plan == plan) &&
            (identical(other.activeBirds, activeBirds) ||
                other.activeBirds == activeBirds) &&
            (identical(other.maxActiveBirds, maxActiveBirds) ||
                other.maxActiveBirds == maxActiveBirds) &&
            (identical(other.graceEndsAt, graceEndsAt) ||
                other.graceEndsAt == graceEndsAt) &&
            (identical(other.paused, paused) || other.paused == paused));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, plan, activeBirds, maxActiveBirds, graceEndsAt, paused);

  @override
  String toString() {
    return 'PlanUsage(plan: $plan, activeBirds: $activeBirds, maxActiveBirds: $maxActiveBirds, graceEndsAt: $graceEndsAt, paused: $paused)';
  }
}

/// @nodoc
abstract mixin class $PlanUsageCopyWith<$Res> {
  factory $PlanUsageCopyWith(PlanUsage value, $Res Function(PlanUsage) _then) =
      _$PlanUsageCopyWithImpl;
  @useResult
  $Res call(
      {String plan,
      int activeBirds,
      int? maxActiveBirds,
      DateTime? graceEndsAt,
      bool paused});
}

/// @nodoc
class _$PlanUsageCopyWithImpl<$Res> implements $PlanUsageCopyWith<$Res> {
  _$PlanUsageCopyWithImpl(this._self, this._then);

  final PlanUsage _self;
  final $Res Function(PlanUsage) _then;

  /// Create a copy of PlanUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plan = null,
    Object? activeBirds = null,
    Object? maxActiveBirds = freezed,
    Object? graceEndsAt = freezed,
    Object? paused = null,
  }) {
    return _then(_self.copyWith(
      plan: null == plan
          ? _self.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
      activeBirds: null == activeBirds
          ? _self.activeBirds
          : activeBirds // ignore: cast_nullable_to_non_nullable
              as int,
      maxActiveBirds: freezed == maxActiveBirds
          ? _self.maxActiveBirds
          : maxActiveBirds // ignore: cast_nullable_to_non_nullable
              as int?,
      graceEndsAt: freezed == graceEndsAt
          ? _self.graceEndsAt
          : graceEndsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paused: null == paused
          ? _self.paused
          : paused // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [PlanUsage].
extension PlanUsagePatterns on PlanUsage {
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
    TResult Function(_PlanUsage value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlanUsage() when $default != null:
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
    TResult Function(_PlanUsage value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlanUsage():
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
    TResult? Function(_PlanUsage value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlanUsage() when $default != null:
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
    TResult Function(String plan, int activeBirds, int? maxActiveBirds,
            DateTime? graceEndsAt, bool paused)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlanUsage() when $default != null:
        return $default(_that.plan, _that.activeBirds, _that.maxActiveBirds,
            _that.graceEndsAt, _that.paused);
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
    TResult Function(String plan, int activeBirds, int? maxActiveBirds,
            DateTime? graceEndsAt, bool paused)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlanUsage():
        return $default(_that.plan, _that.activeBirds, _that.maxActiveBirds,
            _that.graceEndsAt, _that.paused);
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
    TResult? Function(String plan, int activeBirds, int? maxActiveBirds,
            DateTime? graceEndsAt, bool paused)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlanUsage() when $default != null:
        return $default(_that.plan, _that.activeBirds, _that.maxActiveBirds,
            _that.graceEndsAt, _that.paused);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PlanUsage extends PlanUsage {
  const _PlanUsage(
      {required this.plan,
      required this.activeBirds,
      this.maxActiveBirds,
      this.graceEndsAt,
      this.paused = false})
      : super._();

  @override
  final String plan;
  @override
  final int activeBirds;
  @override
  final int? maxActiveBirds;
  @override
  final DateTime? graceEndsAt;
  @override
  @JsonKey()
  final bool paused;

  /// Create a copy of PlanUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlanUsageCopyWith<_PlanUsage> get copyWith =>
      __$PlanUsageCopyWithImpl<_PlanUsage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PlanUsage &&
            (identical(other.plan, plan) || other.plan == plan) &&
            (identical(other.activeBirds, activeBirds) ||
                other.activeBirds == activeBirds) &&
            (identical(other.maxActiveBirds, maxActiveBirds) ||
                other.maxActiveBirds == maxActiveBirds) &&
            (identical(other.graceEndsAt, graceEndsAt) ||
                other.graceEndsAt == graceEndsAt) &&
            (identical(other.paused, paused) || other.paused == paused));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, plan, activeBirds, maxActiveBirds, graceEndsAt, paused);

  @override
  String toString() {
    return 'PlanUsage(plan: $plan, activeBirds: $activeBirds, maxActiveBirds: $maxActiveBirds, graceEndsAt: $graceEndsAt, paused: $paused)';
  }
}

/// @nodoc
abstract mixin class _$PlanUsageCopyWith<$Res>
    implements $PlanUsageCopyWith<$Res> {
  factory _$PlanUsageCopyWith(
          _PlanUsage value, $Res Function(_PlanUsage) _then) =
      __$PlanUsageCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String plan,
      int activeBirds,
      int? maxActiveBirds,
      DateTime? graceEndsAt,
      bool paused});
}

/// @nodoc
class __$PlanUsageCopyWithImpl<$Res> implements _$PlanUsageCopyWith<$Res> {
  __$PlanUsageCopyWithImpl(this._self, this._then);

  final _PlanUsage _self;
  final $Res Function(_PlanUsage) _then;

  /// Create a copy of PlanUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? plan = null,
    Object? activeBirds = null,
    Object? maxActiveBirds = freezed,
    Object? graceEndsAt = freezed,
    Object? paused = null,
  }) {
    return _then(_PlanUsage(
      plan: null == plan
          ? _self.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
      activeBirds: null == activeBirds
          ? _self.activeBirds
          : activeBirds // ignore: cast_nullable_to_non_nullable
              as int,
      maxActiveBirds: freezed == maxActiveBirds
          ? _self.maxActiveBirds
          : maxActiveBirds // ignore: cast_nullable_to_non_nullable
              as int?,
      graceEndsAt: freezed == graceEndsAt
          ? _self.graceEndsAt
          : graceEndsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paused: null == paused
          ? _self.paused
          : paused // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
