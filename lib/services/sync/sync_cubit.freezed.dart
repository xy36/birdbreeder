// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SyncState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SyncState()';
  }
}

/// @nodoc
class $SyncStateCopyWith<$Res> {
  $SyncStateCopyWith(SyncState _, $Res Function(SyncState) __);
}

/// Adds pattern-matching-related methods to [SyncState].
extension SyncStatePatterns on SyncState {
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
    TResult Function(SyncOff value)? off,
    TResult Function(SyncNotLinked value)? notLinked,
    TResult Function(SyncIdle value)? idle,
    TResult Function(SyncSyncing value)? syncing,
    TResult Function(SyncFailed value)? failed,
    TResult Function(SyncSignInRequired value)? signInRequired,
    TResult Function(SyncPaused value)? paused,
    TResult Function(SyncResyncRequired value)? resyncRequired,
    TResult Function(SyncOutdated value)? outdated,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SyncOff() when off != null:
        return off(_that);
      case SyncNotLinked() when notLinked != null:
        return notLinked(_that);
      case SyncIdle() when idle != null:
        return idle(_that);
      case SyncSyncing() when syncing != null:
        return syncing(_that);
      case SyncFailed() when failed != null:
        return failed(_that);
      case SyncSignInRequired() when signInRequired != null:
        return signInRequired(_that);
      case SyncPaused() when paused != null:
        return paused(_that);
      case SyncResyncRequired() when resyncRequired != null:
        return resyncRequired(_that);
      case SyncOutdated() when outdated != null:
        return outdated(_that);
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
    required TResult Function(SyncOff value) off,
    required TResult Function(SyncNotLinked value) notLinked,
    required TResult Function(SyncIdle value) idle,
    required TResult Function(SyncSyncing value) syncing,
    required TResult Function(SyncFailed value) failed,
    required TResult Function(SyncSignInRequired value) signInRequired,
    required TResult Function(SyncPaused value) paused,
    required TResult Function(SyncResyncRequired value) resyncRequired,
    required TResult Function(SyncOutdated value) outdated,
  }) {
    final _that = this;
    switch (_that) {
      case SyncOff():
        return off(_that);
      case SyncNotLinked():
        return notLinked(_that);
      case SyncIdle():
        return idle(_that);
      case SyncSyncing():
        return syncing(_that);
      case SyncFailed():
        return failed(_that);
      case SyncSignInRequired():
        return signInRequired(_that);
      case SyncPaused():
        return paused(_that);
      case SyncResyncRequired():
        return resyncRequired(_that);
      case SyncOutdated():
        return outdated(_that);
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
    TResult? Function(SyncOff value)? off,
    TResult? Function(SyncNotLinked value)? notLinked,
    TResult? Function(SyncIdle value)? idle,
    TResult? Function(SyncSyncing value)? syncing,
    TResult? Function(SyncFailed value)? failed,
    TResult? Function(SyncSignInRequired value)? signInRequired,
    TResult? Function(SyncPaused value)? paused,
    TResult? Function(SyncResyncRequired value)? resyncRequired,
    TResult? Function(SyncOutdated value)? outdated,
  }) {
    final _that = this;
    switch (_that) {
      case SyncOff() when off != null:
        return off(_that);
      case SyncNotLinked() when notLinked != null:
        return notLinked(_that);
      case SyncIdle() when idle != null:
        return idle(_that);
      case SyncSyncing() when syncing != null:
        return syncing(_that);
      case SyncFailed() when failed != null:
        return failed(_that);
      case SyncSignInRequired() when signInRequired != null:
        return signInRequired(_that);
      case SyncPaused() when paused != null:
        return paused(_that);
      case SyncResyncRequired() when resyncRequired != null:
        return resyncRequired(_that);
      case SyncOutdated() when outdated != null:
        return outdated(_that);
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
    TResult Function()? off,
    TResult Function(bool gone)? notLinked,
    TResult Function(DateTime? lastSync, int pending)? idle,
    TResult Function(DateTime? lastSync)? syncing,
    TResult Function(DateTime retryAt, int attempt, DateTime? lastSync)? failed,
    TResult Function(DateTime? lastSync)? signInRequired,
    TResult Function(DateTime? lastSync)? paused,
    TResult Function(DateTime? lastSync)? resyncRequired,
    TResult Function(String? minimum, DateTime? lastSync)? outdated,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SyncOff() when off != null:
        return off();
      case SyncNotLinked() when notLinked != null:
        return notLinked(_that.gone);
      case SyncIdle() when idle != null:
        return idle(_that.lastSync, _that.pending);
      case SyncSyncing() when syncing != null:
        return syncing(_that.lastSync);
      case SyncFailed() when failed != null:
        return failed(_that.retryAt, _that.attempt, _that.lastSync);
      case SyncSignInRequired() when signInRequired != null:
        return signInRequired(_that.lastSync);
      case SyncPaused() when paused != null:
        return paused(_that.lastSync);
      case SyncResyncRequired() when resyncRequired != null:
        return resyncRequired(_that.lastSync);
      case SyncOutdated() when outdated != null:
        return outdated(_that.minimum, _that.lastSync);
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
    required TResult Function() off,
    required TResult Function(bool gone) notLinked,
    required TResult Function(DateTime? lastSync, int pending) idle,
    required TResult Function(DateTime? lastSync) syncing,
    required TResult Function(DateTime retryAt, int attempt, DateTime? lastSync)
        failed,
    required TResult Function(DateTime? lastSync) signInRequired,
    required TResult Function(DateTime? lastSync) paused,
    required TResult Function(DateTime? lastSync) resyncRequired,
    required TResult Function(String? minimum, DateTime? lastSync) outdated,
  }) {
    final _that = this;
    switch (_that) {
      case SyncOff():
        return off();
      case SyncNotLinked():
        return notLinked(_that.gone);
      case SyncIdle():
        return idle(_that.lastSync, _that.pending);
      case SyncSyncing():
        return syncing(_that.lastSync);
      case SyncFailed():
        return failed(_that.retryAt, _that.attempt, _that.lastSync);
      case SyncSignInRequired():
        return signInRequired(_that.lastSync);
      case SyncPaused():
        return paused(_that.lastSync);
      case SyncResyncRequired():
        return resyncRequired(_that.lastSync);
      case SyncOutdated():
        return outdated(_that.minimum, _that.lastSync);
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
    TResult? Function()? off,
    TResult? Function(bool gone)? notLinked,
    TResult? Function(DateTime? lastSync, int pending)? idle,
    TResult? Function(DateTime? lastSync)? syncing,
    TResult? Function(DateTime retryAt, int attempt, DateTime? lastSync)?
        failed,
    TResult? Function(DateTime? lastSync)? signInRequired,
    TResult? Function(DateTime? lastSync)? paused,
    TResult? Function(DateTime? lastSync)? resyncRequired,
    TResult? Function(String? minimum, DateTime? lastSync)? outdated,
  }) {
    final _that = this;
    switch (_that) {
      case SyncOff() when off != null:
        return off();
      case SyncNotLinked() when notLinked != null:
        return notLinked(_that.gone);
      case SyncIdle() when idle != null:
        return idle(_that.lastSync, _that.pending);
      case SyncSyncing() when syncing != null:
        return syncing(_that.lastSync);
      case SyncFailed() when failed != null:
        return failed(_that.retryAt, _that.attempt, _that.lastSync);
      case SyncSignInRequired() when signInRequired != null:
        return signInRequired(_that.lastSync);
      case SyncPaused() when paused != null:
        return paused(_that.lastSync);
      case SyncResyncRequired() when resyncRequired != null:
        return resyncRequired(_that.lastSync);
      case SyncOutdated() when outdated != null:
        return outdated(_that.minimum, _that.lastSync);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SyncOff implements SyncState {
  const SyncOff();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SyncOff);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SyncState.off()';
  }
}

/// @nodoc

class SyncNotLinked implements SyncState {
  const SyncNotLinked({this.gone = false});

  @JsonKey()
  final bool gone;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncNotLinkedCopyWith<SyncNotLinked> get copyWith =>
      _$SyncNotLinkedCopyWithImpl<SyncNotLinked>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncNotLinked &&
            (identical(other.gone, gone) || other.gone == gone));
  }

  @override
  int get hashCode => Object.hash(runtimeType, gone);

  @override
  String toString() {
    return 'SyncState.notLinked(gone: $gone)';
  }
}

/// @nodoc
abstract mixin class $SyncNotLinkedCopyWith<$Res>
    implements $SyncStateCopyWith<$Res> {
  factory $SyncNotLinkedCopyWith(
          SyncNotLinked value, $Res Function(SyncNotLinked) _then) =
      _$SyncNotLinkedCopyWithImpl;
  @useResult
  $Res call({bool gone});
}

/// @nodoc
class _$SyncNotLinkedCopyWithImpl<$Res>
    implements $SyncNotLinkedCopyWith<$Res> {
  _$SyncNotLinkedCopyWithImpl(this._self, this._then);

  final SyncNotLinked _self;
  final $Res Function(SyncNotLinked) _then;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? gone = null,
  }) {
    return _then(SyncNotLinked(
      gone: null == gone
          ? _self.gone
          : gone // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class SyncIdle implements SyncState {
  const SyncIdle({this.lastSync, this.pending = 0});

  final DateTime? lastSync;
  @JsonKey()
  final int pending;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncIdleCopyWith<SyncIdle> get copyWith =>
      _$SyncIdleCopyWithImpl<SyncIdle>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncIdle &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync) &&
            (identical(other.pending, pending) || other.pending == pending));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lastSync, pending);

  @override
  String toString() {
    return 'SyncState.idle(lastSync: $lastSync, pending: $pending)';
  }
}

/// @nodoc
abstract mixin class $SyncIdleCopyWith<$Res>
    implements $SyncStateCopyWith<$Res> {
  factory $SyncIdleCopyWith(SyncIdle value, $Res Function(SyncIdle) _then) =
      _$SyncIdleCopyWithImpl;
  @useResult
  $Res call({DateTime? lastSync, int pending});
}

/// @nodoc
class _$SyncIdleCopyWithImpl<$Res> implements $SyncIdleCopyWith<$Res> {
  _$SyncIdleCopyWithImpl(this._self, this._then);

  final SyncIdle _self;
  final $Res Function(SyncIdle) _then;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastSync = freezed,
    Object? pending = null,
  }) {
    return _then(SyncIdle(
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      pending: null == pending
          ? _self.pending
          : pending // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class SyncSyncing implements SyncState {
  const SyncSyncing({this.lastSync});

  final DateTime? lastSync;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncSyncingCopyWith<SyncSyncing> get copyWith =>
      _$SyncSyncingCopyWithImpl<SyncSyncing>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncSyncing &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lastSync);

  @override
  String toString() {
    return 'SyncState.syncing(lastSync: $lastSync)';
  }
}

/// @nodoc
abstract mixin class $SyncSyncingCopyWith<$Res>
    implements $SyncStateCopyWith<$Res> {
  factory $SyncSyncingCopyWith(
          SyncSyncing value, $Res Function(SyncSyncing) _then) =
      _$SyncSyncingCopyWithImpl;
  @useResult
  $Res call({DateTime? lastSync});
}

/// @nodoc
class _$SyncSyncingCopyWithImpl<$Res> implements $SyncSyncingCopyWith<$Res> {
  _$SyncSyncingCopyWithImpl(this._self, this._then);

  final SyncSyncing _self;
  final $Res Function(SyncSyncing) _then;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastSync = freezed,
  }) {
    return _then(SyncSyncing(
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class SyncFailed implements SyncState {
  const SyncFailed(
      {required this.retryAt, required this.attempt, this.lastSync});

  final DateTime retryAt;
  final int attempt;
  final DateTime? lastSync;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncFailedCopyWith<SyncFailed> get copyWith =>
      _$SyncFailedCopyWithImpl<SyncFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncFailed &&
            (identical(other.retryAt, retryAt) || other.retryAt == retryAt) &&
            (identical(other.attempt, attempt) || other.attempt == attempt) &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync));
  }

  @override
  int get hashCode => Object.hash(runtimeType, retryAt, attempt, lastSync);

  @override
  String toString() {
    return 'SyncState.failed(retryAt: $retryAt, attempt: $attempt, lastSync: $lastSync)';
  }
}

/// @nodoc
abstract mixin class $SyncFailedCopyWith<$Res>
    implements $SyncStateCopyWith<$Res> {
  factory $SyncFailedCopyWith(
          SyncFailed value, $Res Function(SyncFailed) _then) =
      _$SyncFailedCopyWithImpl;
  @useResult
  $Res call({DateTime retryAt, int attempt, DateTime? lastSync});
}

/// @nodoc
class _$SyncFailedCopyWithImpl<$Res> implements $SyncFailedCopyWith<$Res> {
  _$SyncFailedCopyWithImpl(this._self, this._then);

  final SyncFailed _self;
  final $Res Function(SyncFailed) _then;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? retryAt = null,
    Object? attempt = null,
    Object? lastSync = freezed,
  }) {
    return _then(SyncFailed(
      retryAt: null == retryAt
          ? _self.retryAt
          : retryAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      attempt: null == attempt
          ? _self.attempt
          : attempt // ignore: cast_nullable_to_non_nullable
              as int,
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class SyncSignInRequired implements SyncState {
  const SyncSignInRequired({this.lastSync});

  final DateTime? lastSync;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncSignInRequiredCopyWith<SyncSignInRequired> get copyWith =>
      _$SyncSignInRequiredCopyWithImpl<SyncSignInRequired>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncSignInRequired &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lastSync);

  @override
  String toString() {
    return 'SyncState.signInRequired(lastSync: $lastSync)';
  }
}

/// @nodoc
abstract mixin class $SyncSignInRequiredCopyWith<$Res>
    implements $SyncStateCopyWith<$Res> {
  factory $SyncSignInRequiredCopyWith(
          SyncSignInRequired value, $Res Function(SyncSignInRequired) _then) =
      _$SyncSignInRequiredCopyWithImpl;
  @useResult
  $Res call({DateTime? lastSync});
}

/// @nodoc
class _$SyncSignInRequiredCopyWithImpl<$Res>
    implements $SyncSignInRequiredCopyWith<$Res> {
  _$SyncSignInRequiredCopyWithImpl(this._self, this._then);

  final SyncSignInRequired _self;
  final $Res Function(SyncSignInRequired) _then;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastSync = freezed,
  }) {
    return _then(SyncSignInRequired(
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class SyncPaused implements SyncState {
  const SyncPaused({this.lastSync});

  final DateTime? lastSync;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncPausedCopyWith<SyncPaused> get copyWith =>
      _$SyncPausedCopyWithImpl<SyncPaused>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncPaused &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lastSync);

  @override
  String toString() {
    return 'SyncState.paused(lastSync: $lastSync)';
  }
}

/// @nodoc
abstract mixin class $SyncPausedCopyWith<$Res>
    implements $SyncStateCopyWith<$Res> {
  factory $SyncPausedCopyWith(
          SyncPaused value, $Res Function(SyncPaused) _then) =
      _$SyncPausedCopyWithImpl;
  @useResult
  $Res call({DateTime? lastSync});
}

/// @nodoc
class _$SyncPausedCopyWithImpl<$Res> implements $SyncPausedCopyWith<$Res> {
  _$SyncPausedCopyWithImpl(this._self, this._then);

  final SyncPaused _self;
  final $Res Function(SyncPaused) _then;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastSync = freezed,
  }) {
    return _then(SyncPaused(
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class SyncResyncRequired implements SyncState {
  const SyncResyncRequired({this.lastSync});

  final DateTime? lastSync;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncResyncRequiredCopyWith<SyncResyncRequired> get copyWith =>
      _$SyncResyncRequiredCopyWithImpl<SyncResyncRequired>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncResyncRequired &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lastSync);

  @override
  String toString() {
    return 'SyncState.resyncRequired(lastSync: $lastSync)';
  }
}

/// @nodoc
abstract mixin class $SyncResyncRequiredCopyWith<$Res>
    implements $SyncStateCopyWith<$Res> {
  factory $SyncResyncRequiredCopyWith(
          SyncResyncRequired value, $Res Function(SyncResyncRequired) _then) =
      _$SyncResyncRequiredCopyWithImpl;
  @useResult
  $Res call({DateTime? lastSync});
}

/// @nodoc
class _$SyncResyncRequiredCopyWithImpl<$Res>
    implements $SyncResyncRequiredCopyWith<$Res> {
  _$SyncResyncRequiredCopyWithImpl(this._self, this._then);

  final SyncResyncRequired _self;
  final $Res Function(SyncResyncRequired) _then;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastSync = freezed,
  }) {
    return _then(SyncResyncRequired(
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class SyncOutdated implements SyncState {
  const SyncOutdated({this.minimum, this.lastSync});

  final String? minimum;
  final DateTime? lastSync;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncOutdatedCopyWith<SyncOutdated> get copyWith =>
      _$SyncOutdatedCopyWithImpl<SyncOutdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncOutdated &&
            (identical(other.minimum, minimum) || other.minimum == minimum) &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync));
  }

  @override
  int get hashCode => Object.hash(runtimeType, minimum, lastSync);

  @override
  String toString() {
    return 'SyncState.outdated(minimum: $minimum, lastSync: $lastSync)';
  }
}

/// @nodoc
abstract mixin class $SyncOutdatedCopyWith<$Res>
    implements $SyncStateCopyWith<$Res> {
  factory $SyncOutdatedCopyWith(
          SyncOutdated value, $Res Function(SyncOutdated) _then) =
      _$SyncOutdatedCopyWithImpl;
  @useResult
  $Res call({String? minimum, DateTime? lastSync});
}

/// @nodoc
class _$SyncOutdatedCopyWithImpl<$Res> implements $SyncOutdatedCopyWith<$Res> {
  _$SyncOutdatedCopyWithImpl(this._self, this._then);

  final SyncOutdated _self;
  final $Res Function(SyncOutdated) _then;

  /// Create a copy of SyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? minimum = freezed,
    Object? lastSync = freezed,
  }) {
    return _then(SyncOutdated(
      minimum: freezed == minimum
          ? _self.minimum
          : minimum // ignore: cast_nullable_to_non_nullable
              as String?,
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
