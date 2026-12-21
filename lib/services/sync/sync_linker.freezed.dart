// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_linker.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LinkPlan {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LinkPlan);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkPlan()';
  }
}

/// @nodoc
class $LinkPlanCopyWith<$Res> {
  $LinkPlanCopyWith(LinkPlan _, $Res Function(LinkPlan) __);
}

/// Adds pattern-matching-related methods to [LinkPlan].
extension LinkPlanPatterns on LinkPlan {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LinkUpload value)? upload,
    TResult Function(LinkAdopt value)? adopt,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LinkUpload() when upload != null:
        return upload(_that);
      case LinkAdopt() when adopt != null:
        return adopt(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(LinkUpload value) upload,
    required TResult Function(LinkAdopt value) adopt,
  }) {
    final _that = this;
    switch (_that) {
      case LinkUpload():
        return upload(_that);
      case LinkAdopt():
        return adopt(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LinkUpload value)? upload,
    TResult? Function(LinkAdopt value)? adopt,
  }) {
    final _that = this;
    switch (_that) {
      case LinkUpload() when upload != null:
        return upload(_that);
      case LinkAdopt() when adopt != null:
        return adopt(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            int activeBirds, int records, int? birdLimit, bool overwrites)?
        upload,
    TResult Function(int localRecords)? adopt,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LinkUpload() when upload != null:
        return upload(_that.activeBirds, _that.records, _that.birdLimit,
            _that.overwrites);
      case LinkAdopt() when adopt != null:
        return adopt(_that.localRecords);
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
  TResult when<TResult extends Object?>({
    required TResult Function(
            int activeBirds, int records, int? birdLimit, bool overwrites)
        upload,
    required TResult Function(int localRecords) adopt,
  }) {
    final _that = this;
    switch (_that) {
      case LinkUpload():
        return upload(_that.activeBirds, _that.records, _that.birdLimit,
            _that.overwrites);
      case LinkAdopt():
        return adopt(_that.localRecords);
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int activeBirds, int records, int? birdLimit, bool overwrites)?
        upload,
    TResult? Function(int localRecords)? adopt,
  }) {
    final _that = this;
    switch (_that) {
      case LinkUpload() when upload != null:
        return upload(_that.activeBirds, _that.records, _that.birdLimit,
            _that.overwrites);
      case LinkAdopt() when adopt != null:
        return adopt(_that.localRecords);
      case _:
        return null;
    }
  }
}

/// @nodoc

class LinkUpload implements LinkPlan {
  const LinkUpload(
      {required this.activeBirds,
      required this.records,
      this.birdLimit,
      this.overwrites = false});

  final int activeBirds;
  final int records;
  final int? birdLimit;

  /// Whether the account already holds this very Bestand, as after
  /// restoring a backup of it: uploading then overwrites newer values.
  @JsonKey()
  final bool overwrites;

  /// Create a copy of LinkPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkUploadCopyWith<LinkUpload> get copyWith =>
      _$LinkUploadCopyWithImpl<LinkUpload>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkUpload &&
            (identical(other.activeBirds, activeBirds) ||
                other.activeBirds == activeBirds) &&
            (identical(other.records, records) || other.records == records) &&
            (identical(other.birdLimit, birdLimit) ||
                other.birdLimit == birdLimit) &&
            (identical(other.overwrites, overwrites) ||
                other.overwrites == overwrites));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, activeBirds, records, birdLimit, overwrites);

  @override
  String toString() {
    return 'LinkPlan.upload(activeBirds: $activeBirds, records: $records, birdLimit: $birdLimit, overwrites: $overwrites)';
  }
}

/// @nodoc
abstract mixin class $LinkUploadCopyWith<$Res>
    implements $LinkPlanCopyWith<$Res> {
  factory $LinkUploadCopyWith(
          LinkUpload value, $Res Function(LinkUpload) _then) =
      _$LinkUploadCopyWithImpl;
  @useResult
  $Res call({int activeBirds, int records, int? birdLimit, bool overwrites});
}

/// @nodoc
class _$LinkUploadCopyWithImpl<$Res> implements $LinkUploadCopyWith<$Res> {
  _$LinkUploadCopyWithImpl(this._self, this._then);

  final LinkUpload _self;
  final $Res Function(LinkUpload) _then;

  /// Create a copy of LinkPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? activeBirds = null,
    Object? records = null,
    Object? birdLimit = freezed,
    Object? overwrites = null,
  }) {
    return _then(LinkUpload(
      activeBirds: null == activeBirds
          ? _self.activeBirds
          : activeBirds // ignore: cast_nullable_to_non_nullable
              as int,
      records: null == records
          ? _self.records
          : records // ignore: cast_nullable_to_non_nullable
              as int,
      birdLimit: freezed == birdLimit
          ? _self.birdLimit
          : birdLimit // ignore: cast_nullable_to_non_nullable
              as int?,
      overwrites: null == overwrites
          ? _self.overwrites
          : overwrites // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class LinkAdopt implements LinkPlan {
  const LinkAdopt({required this.localRecords});

  final int localRecords;

  /// Create a copy of LinkPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkAdoptCopyWith<LinkAdopt> get copyWith =>
      _$LinkAdoptCopyWithImpl<LinkAdopt>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkAdopt &&
            (identical(other.localRecords, localRecords) ||
                other.localRecords == localRecords));
  }

  @override
  int get hashCode => Object.hash(runtimeType, localRecords);

  @override
  String toString() {
    return 'LinkPlan.adopt(localRecords: $localRecords)';
  }
}

/// @nodoc
abstract mixin class $LinkAdoptCopyWith<$Res>
    implements $LinkPlanCopyWith<$Res> {
  factory $LinkAdoptCopyWith(LinkAdopt value, $Res Function(LinkAdopt) _then) =
      _$LinkAdoptCopyWithImpl;
  @useResult
  $Res call({int localRecords});
}

/// @nodoc
class _$LinkAdoptCopyWithImpl<$Res> implements $LinkAdoptCopyWith<$Res> {
  _$LinkAdoptCopyWithImpl(this._self, this._then);

  final LinkAdopt _self;
  final $Res Function(LinkAdopt) _then;

  /// Create a copy of LinkPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? localRecords = null,
  }) {
    return _then(LinkAdopt(
      localRecords: null == localRecords
          ? _self.localRecords
          : localRecords // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
