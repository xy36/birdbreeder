// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_sync_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LinkSyncState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LinkSyncState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkSyncState()';
  }
}

/// @nodoc
class $LinkSyncStateCopyWith<$Res> {
  $LinkSyncStateCopyWith(LinkSyncState _, $Res Function(LinkSyncState) __);
}

/// Adds pattern-matching-related methods to [LinkSyncState].
extension LinkSyncStatePatterns on LinkSyncState {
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
    TResult Function(LinkSyncLoading value)? loading,
    TResult Function(LinkSyncReady value)? ready,
    TResult Function(LinkSyncMergePreview value)? mergePreview,
    TResult Function(LinkSyncOverLimit value)? overLimit,
    TResult Function(LinkSyncWorking value)? working,
    TResult Function(LinkSyncDone value)? done,
    TResult Function(LinkSyncFailed value)? failed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LinkSyncLoading() when loading != null:
        return loading(_that);
      case LinkSyncReady() when ready != null:
        return ready(_that);
      case LinkSyncMergePreview() when mergePreview != null:
        return mergePreview(_that);
      case LinkSyncOverLimit() when overLimit != null:
        return overLimit(_that);
      case LinkSyncWorking() when working != null:
        return working(_that);
      case LinkSyncDone() when done != null:
        return done(_that);
      case LinkSyncFailed() when failed != null:
        return failed(_that);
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
    required TResult Function(LinkSyncLoading value) loading,
    required TResult Function(LinkSyncReady value) ready,
    required TResult Function(LinkSyncMergePreview value) mergePreview,
    required TResult Function(LinkSyncOverLimit value) overLimit,
    required TResult Function(LinkSyncWorking value) working,
    required TResult Function(LinkSyncDone value) done,
    required TResult Function(LinkSyncFailed value) failed,
  }) {
    final _that = this;
    switch (_that) {
      case LinkSyncLoading():
        return loading(_that);
      case LinkSyncReady():
        return ready(_that);
      case LinkSyncMergePreview():
        return mergePreview(_that);
      case LinkSyncOverLimit():
        return overLimit(_that);
      case LinkSyncWorking():
        return working(_that);
      case LinkSyncDone():
        return done(_that);
      case LinkSyncFailed():
        return failed(_that);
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
    TResult? Function(LinkSyncLoading value)? loading,
    TResult? Function(LinkSyncReady value)? ready,
    TResult? Function(LinkSyncMergePreview value)? mergePreview,
    TResult? Function(LinkSyncOverLimit value)? overLimit,
    TResult? Function(LinkSyncWorking value)? working,
    TResult? Function(LinkSyncDone value)? done,
    TResult? Function(LinkSyncFailed value)? failed,
  }) {
    final _that = this;
    switch (_that) {
      case LinkSyncLoading() when loading != null:
        return loading(_that);
      case LinkSyncReady() when ready != null:
        return ready(_that);
      case LinkSyncMergePreview() when mergePreview != null:
        return mergePreview(_that);
      case LinkSyncOverLimit() when overLimit != null:
        return overLimit(_that);
      case LinkSyncWorking() when working != null:
        return working(_that);
      case LinkSyncDone() when done != null:
        return done(_that);
      case LinkSyncFailed() when failed != null:
        return failed(_that);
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
    TResult Function()? loading,
    TResult Function(LinkPlan plan)? ready,
    TResult Function(MergePreview preview)? mergePreview,
    TResult Function(int activeBirds, int limit)? overLimit,
    TResult Function(bool adopting, bool merging, int sent, int total)? working,
    TResult Function(bool pending)? done,
    TResult Function()? failed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LinkSyncLoading() when loading != null:
        return loading();
      case LinkSyncReady() when ready != null:
        return ready(_that.plan);
      case LinkSyncMergePreview() when mergePreview != null:
        return mergePreview(_that.preview);
      case LinkSyncOverLimit() when overLimit != null:
        return overLimit(_that.activeBirds, _that.limit);
      case LinkSyncWorking() when working != null:
        return working(_that.adopting, _that.merging, _that.sent, _that.total);
      case LinkSyncDone() when done != null:
        return done(_that.pending);
      case LinkSyncFailed() when failed != null:
        return failed();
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
    required TResult Function() loading,
    required TResult Function(LinkPlan plan) ready,
    required TResult Function(MergePreview preview) mergePreview,
    required TResult Function(int activeBirds, int limit) overLimit,
    required TResult Function(bool adopting, bool merging, int sent, int total)
        working,
    required TResult Function(bool pending) done,
    required TResult Function() failed,
  }) {
    final _that = this;
    switch (_that) {
      case LinkSyncLoading():
        return loading();
      case LinkSyncReady():
        return ready(_that.plan);
      case LinkSyncMergePreview():
        return mergePreview(_that.preview);
      case LinkSyncOverLimit():
        return overLimit(_that.activeBirds, _that.limit);
      case LinkSyncWorking():
        return working(_that.adopting, _that.merging, _that.sent, _that.total);
      case LinkSyncDone():
        return done(_that.pending);
      case LinkSyncFailed():
        return failed();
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
    TResult? Function()? loading,
    TResult? Function(LinkPlan plan)? ready,
    TResult? Function(MergePreview preview)? mergePreview,
    TResult? Function(int activeBirds, int limit)? overLimit,
    TResult? Function(bool adopting, bool merging, int sent, int total)?
        working,
    TResult? Function(bool pending)? done,
    TResult? Function()? failed,
  }) {
    final _that = this;
    switch (_that) {
      case LinkSyncLoading() when loading != null:
        return loading();
      case LinkSyncReady() when ready != null:
        return ready(_that.plan);
      case LinkSyncMergePreview() when mergePreview != null:
        return mergePreview(_that.preview);
      case LinkSyncOverLimit() when overLimit != null:
        return overLimit(_that.activeBirds, _that.limit);
      case LinkSyncWorking() when working != null:
        return working(_that.adopting, _that.merging, _that.sent, _that.total);
      case LinkSyncDone() when done != null:
        return done(_that.pending);
      case LinkSyncFailed() when failed != null:
        return failed();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LinkSyncLoading implements LinkSyncState {
  const LinkSyncLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LinkSyncLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkSyncState.loading()';
  }
}

/// @nodoc

class LinkSyncReady implements LinkSyncState {
  const LinkSyncReady(this.plan);

  final LinkPlan plan;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkSyncReadyCopyWith<LinkSyncReady> get copyWith =>
      _$LinkSyncReadyCopyWithImpl<LinkSyncReady>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkSyncReady &&
            (identical(other.plan, plan) || other.plan == plan));
  }

  @override
  int get hashCode => Object.hash(runtimeType, plan);

  @override
  String toString() {
    return 'LinkSyncState.ready(plan: $plan)';
  }
}

/// @nodoc
abstract mixin class $LinkSyncReadyCopyWith<$Res>
    implements $LinkSyncStateCopyWith<$Res> {
  factory $LinkSyncReadyCopyWith(
          LinkSyncReady value, $Res Function(LinkSyncReady) _then) =
      _$LinkSyncReadyCopyWithImpl;
  @useResult
  $Res call({LinkPlan plan});

  $LinkPlanCopyWith<$Res> get plan;
}

/// @nodoc
class _$LinkSyncReadyCopyWithImpl<$Res>
    implements $LinkSyncReadyCopyWith<$Res> {
  _$LinkSyncReadyCopyWithImpl(this._self, this._then);

  final LinkSyncReady _self;
  final $Res Function(LinkSyncReady) _then;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? plan = null,
  }) {
    return _then(LinkSyncReady(
      null == plan
          ? _self.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as LinkPlan,
    ));
  }

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LinkPlanCopyWith<$Res> get plan {
    return $LinkPlanCopyWith<$Res>(_self.plan, (value) {
      return _then(_self.copyWith(plan: value));
    });
  }
}

/// @nodoc

class LinkSyncMergePreview implements LinkSyncState {
  const LinkSyncMergePreview(this.preview);

  final MergePreview preview;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkSyncMergePreviewCopyWith<LinkSyncMergePreview> get copyWith =>
      _$LinkSyncMergePreviewCopyWithImpl<LinkSyncMergePreview>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkSyncMergePreview &&
            (identical(other.preview, preview) || other.preview == preview));
  }

  @override
  int get hashCode => Object.hash(runtimeType, preview);

  @override
  String toString() {
    return 'LinkSyncState.mergePreview(preview: $preview)';
  }
}

/// @nodoc
abstract mixin class $LinkSyncMergePreviewCopyWith<$Res>
    implements $LinkSyncStateCopyWith<$Res> {
  factory $LinkSyncMergePreviewCopyWith(LinkSyncMergePreview value,
          $Res Function(LinkSyncMergePreview) _then) =
      _$LinkSyncMergePreviewCopyWithImpl;
  @useResult
  $Res call({MergePreview preview});
}

/// @nodoc
class _$LinkSyncMergePreviewCopyWithImpl<$Res>
    implements $LinkSyncMergePreviewCopyWith<$Res> {
  _$LinkSyncMergePreviewCopyWithImpl(this._self, this._then);

  final LinkSyncMergePreview _self;
  final $Res Function(LinkSyncMergePreview) _then;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? preview = null,
  }) {
    return _then(LinkSyncMergePreview(
      null == preview
          ? _self.preview
          : preview // ignore: cast_nullable_to_non_nullable
              as MergePreview,
    ));
  }
}

/// @nodoc

class LinkSyncOverLimit implements LinkSyncState {
  const LinkSyncOverLimit({required this.activeBirds, required this.limit});

  final int activeBirds;
  final int limit;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkSyncOverLimitCopyWith<LinkSyncOverLimit> get copyWith =>
      _$LinkSyncOverLimitCopyWithImpl<LinkSyncOverLimit>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkSyncOverLimit &&
            (identical(other.activeBirds, activeBirds) ||
                other.activeBirds == activeBirds) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activeBirds, limit);

  @override
  String toString() {
    return 'LinkSyncState.overLimit(activeBirds: $activeBirds, limit: $limit)';
  }
}

/// @nodoc
abstract mixin class $LinkSyncOverLimitCopyWith<$Res>
    implements $LinkSyncStateCopyWith<$Res> {
  factory $LinkSyncOverLimitCopyWith(
          LinkSyncOverLimit value, $Res Function(LinkSyncOverLimit) _then) =
      _$LinkSyncOverLimitCopyWithImpl;
  @useResult
  $Res call({int activeBirds, int limit});
}

/// @nodoc
class _$LinkSyncOverLimitCopyWithImpl<$Res>
    implements $LinkSyncOverLimitCopyWith<$Res> {
  _$LinkSyncOverLimitCopyWithImpl(this._self, this._then);

  final LinkSyncOverLimit _self;
  final $Res Function(LinkSyncOverLimit) _then;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? activeBirds = null,
    Object? limit = null,
  }) {
    return _then(LinkSyncOverLimit(
      activeBirds: null == activeBirds
          ? _self.activeBirds
          : activeBirds // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LinkSyncWorking implements LinkSyncState {
  const LinkSyncWorking(
      {this.adopting = false,
      this.merging = false,
      this.sent = 0,
      this.total = 0});

  @JsonKey()
  final bool adopting;
  @JsonKey()
  final bool merging;
  @JsonKey()
  final int sent;
  @JsonKey()
  final int total;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkSyncWorkingCopyWith<LinkSyncWorking> get copyWith =>
      _$LinkSyncWorkingCopyWithImpl<LinkSyncWorking>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkSyncWorking &&
            (identical(other.adopting, adopting) ||
                other.adopting == adopting) &&
            (identical(other.merging, merging) || other.merging == merging) &&
            (identical(other.sent, sent) || other.sent == sent) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(runtimeType, adopting, merging, sent, total);

  @override
  String toString() {
    return 'LinkSyncState.working(adopting: $adopting, merging: $merging, sent: $sent, total: $total)';
  }
}

/// @nodoc
abstract mixin class $LinkSyncWorkingCopyWith<$Res>
    implements $LinkSyncStateCopyWith<$Res> {
  factory $LinkSyncWorkingCopyWith(
          LinkSyncWorking value, $Res Function(LinkSyncWorking) _then) =
      _$LinkSyncWorkingCopyWithImpl;
  @useResult
  $Res call({bool adopting, bool merging, int sent, int total});
}

/// @nodoc
class _$LinkSyncWorkingCopyWithImpl<$Res>
    implements $LinkSyncWorkingCopyWith<$Res> {
  _$LinkSyncWorkingCopyWithImpl(this._self, this._then);

  final LinkSyncWorking _self;
  final $Res Function(LinkSyncWorking) _then;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adopting = null,
    Object? merging = null,
    Object? sent = null,
    Object? total = null,
  }) {
    return _then(LinkSyncWorking(
      adopting: null == adopting
          ? _self.adopting
          : adopting // ignore: cast_nullable_to_non_nullable
              as bool,
      merging: null == merging
          ? _self.merging
          : merging // ignore: cast_nullable_to_non_nullable
              as bool,
      sent: null == sent
          ? _self.sent
          : sent // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LinkSyncDone implements LinkSyncState {
  const LinkSyncDone({this.pending = false});

  @JsonKey()
  final bool pending;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkSyncDoneCopyWith<LinkSyncDone> get copyWith =>
      _$LinkSyncDoneCopyWithImpl<LinkSyncDone>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkSyncDone &&
            (identical(other.pending, pending) || other.pending == pending));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pending);

  @override
  String toString() {
    return 'LinkSyncState.done(pending: $pending)';
  }
}

/// @nodoc
abstract mixin class $LinkSyncDoneCopyWith<$Res>
    implements $LinkSyncStateCopyWith<$Res> {
  factory $LinkSyncDoneCopyWith(
          LinkSyncDone value, $Res Function(LinkSyncDone) _then) =
      _$LinkSyncDoneCopyWithImpl;
  @useResult
  $Res call({bool pending});
}

/// @nodoc
class _$LinkSyncDoneCopyWithImpl<$Res> implements $LinkSyncDoneCopyWith<$Res> {
  _$LinkSyncDoneCopyWithImpl(this._self, this._then);

  final LinkSyncDone _self;
  final $Res Function(LinkSyncDone) _then;

  /// Create a copy of LinkSyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pending = null,
  }) {
    return _then(LinkSyncDone(
      pending: null == pending
          ? _self.pending
          : pending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class LinkSyncFailed implements LinkSyncState {
  const LinkSyncFailed();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LinkSyncFailed);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'LinkSyncState.failed()';
  }
}

// dart format on
