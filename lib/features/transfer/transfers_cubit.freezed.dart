// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfers_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransfersState {
  List<ServerTransfer> get outgoing;
  List<ServerTransfer> get received;

  /// Open transfers sent directly to this account (issue #134).
  List<ServerTransfer> get incoming;
  bool get loading;
  bool get busy;

  /// Create a copy of TransfersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransfersStateCopyWith<TransfersState> get copyWith =>
      _$TransfersStateCopyWithImpl<TransfersState>(
          this as TransfersState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransfersState &&
            const DeepCollectionEquality().equals(other.outgoing, outgoing) &&
            const DeepCollectionEquality().equals(other.received, received) &&
            const DeepCollectionEquality().equals(other.incoming, incoming) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.busy, busy) || other.busy == busy));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(outgoing),
      const DeepCollectionEquality().hash(received),
      const DeepCollectionEquality().hash(incoming),
      loading,
      busy);

  @override
  String toString() {
    return 'TransfersState(outgoing: $outgoing, received: $received, incoming: $incoming, loading: $loading, busy: $busy)';
  }
}

/// @nodoc
abstract mixin class $TransfersStateCopyWith<$Res> {
  factory $TransfersStateCopyWith(
          TransfersState value, $Res Function(TransfersState) _then) =
      _$TransfersStateCopyWithImpl;
  @useResult
  $Res call(
      {List<ServerTransfer> outgoing,
      List<ServerTransfer> received,
      List<ServerTransfer> incoming,
      bool loading,
      bool busy});
}

/// @nodoc
class _$TransfersStateCopyWithImpl<$Res>
    implements $TransfersStateCopyWith<$Res> {
  _$TransfersStateCopyWithImpl(this._self, this._then);

  final TransfersState _self;
  final $Res Function(TransfersState) _then;

  /// Create a copy of TransfersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? outgoing = null,
    Object? received = null,
    Object? incoming = null,
    Object? loading = null,
    Object? busy = null,
  }) {
    return _then(_self.copyWith(
      outgoing: null == outgoing
          ? _self.outgoing
          : outgoing // ignore: cast_nullable_to_non_nullable
              as List<ServerTransfer>,
      received: null == received
          ? _self.received
          : received // ignore: cast_nullable_to_non_nullable
              as List<ServerTransfer>,
      incoming: null == incoming
          ? _self.incoming
          : incoming // ignore: cast_nullable_to_non_nullable
              as List<ServerTransfer>,
      loading: null == loading
          ? _self.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      busy: null == busy
          ? _self.busy
          : busy // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [TransfersState].
extension TransfersStatePatterns on TransfersState {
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
    TResult Function(_TransfersState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransfersState() when $default != null:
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
    TResult Function(_TransfersState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransfersState():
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
    TResult? Function(_TransfersState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransfersState() when $default != null:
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
            List<ServerTransfer> outgoing,
            List<ServerTransfer> received,
            List<ServerTransfer> incoming,
            bool loading,
            bool busy)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TransfersState() when $default != null:
        return $default(_that.outgoing, _that.received, _that.incoming,
            _that.loading, _that.busy);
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
            List<ServerTransfer> outgoing,
            List<ServerTransfer> received,
            List<ServerTransfer> incoming,
            bool loading,
            bool busy)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransfersState():
        return $default(_that.outgoing, _that.received, _that.incoming,
            _that.loading, _that.busy);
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
            List<ServerTransfer> outgoing,
            List<ServerTransfer> received,
            List<ServerTransfer> incoming,
            bool loading,
            bool busy)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TransfersState() when $default != null:
        return $default(_that.outgoing, _that.received, _that.incoming,
            _that.loading, _that.busy);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TransfersState implements TransfersState {
  const _TransfersState(
      {final List<ServerTransfer> outgoing = const <ServerTransfer>[],
      final List<ServerTransfer> received = const <ServerTransfer>[],
      final List<ServerTransfer> incoming = const <ServerTransfer>[],
      this.loading = false,
      this.busy = false})
      : _outgoing = outgoing,
        _received = received,
        _incoming = incoming;

  final List<ServerTransfer> _outgoing;
  @override
  @JsonKey()
  List<ServerTransfer> get outgoing {
    if (_outgoing is EqualUnmodifiableListView) return _outgoing;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_outgoing);
  }

  final List<ServerTransfer> _received;
  @override
  @JsonKey()
  List<ServerTransfer> get received {
    if (_received is EqualUnmodifiableListView) return _received;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_received);
  }

  /// Open transfers sent directly to this account (issue #134).
  final List<ServerTransfer> _incoming;

  /// Open transfers sent directly to this account (issue #134).
  @override
  @JsonKey()
  List<ServerTransfer> get incoming {
    if (_incoming is EqualUnmodifiableListView) return _incoming;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_incoming);
  }

  @override
  @JsonKey()
  final bool loading;
  @override
  @JsonKey()
  final bool busy;

  /// Create a copy of TransfersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransfersStateCopyWith<_TransfersState> get copyWith =>
      __$TransfersStateCopyWithImpl<_TransfersState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransfersState &&
            const DeepCollectionEquality().equals(other._outgoing, _outgoing) &&
            const DeepCollectionEquality().equals(other._received, _received) &&
            const DeepCollectionEquality().equals(other._incoming, _incoming) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.busy, busy) || other.busy == busy));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_outgoing),
      const DeepCollectionEquality().hash(_received),
      const DeepCollectionEquality().hash(_incoming),
      loading,
      busy);

  @override
  String toString() {
    return 'TransfersState(outgoing: $outgoing, received: $received, incoming: $incoming, loading: $loading, busy: $busy)';
  }
}

/// @nodoc
abstract mixin class _$TransfersStateCopyWith<$Res>
    implements $TransfersStateCopyWith<$Res> {
  factory _$TransfersStateCopyWith(
          _TransfersState value, $Res Function(_TransfersState) _then) =
      __$TransfersStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<ServerTransfer> outgoing,
      List<ServerTransfer> received,
      List<ServerTransfer> incoming,
      bool loading,
      bool busy});
}

/// @nodoc
class __$TransfersStateCopyWithImpl<$Res>
    implements _$TransfersStateCopyWith<$Res> {
  __$TransfersStateCopyWithImpl(this._self, this._then);

  final _TransfersState _self;
  final $Res Function(_TransfersState) _then;

  /// Create a copy of TransfersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? outgoing = null,
    Object? received = null,
    Object? incoming = null,
    Object? loading = null,
    Object? busy = null,
  }) {
    return _then(_TransfersState(
      outgoing: null == outgoing
          ? _self._outgoing
          : outgoing // ignore: cast_nullable_to_non_nullable
              as List<ServerTransfer>,
      received: null == received
          ? _self._received
          : received // ignore: cast_nullable_to_non_nullable
              as List<ServerTransfer>,
      incoming: null == incoming
          ? _self._incoming
          : incoming // ignore: cast_nullable_to_non_nullable
              as List<ServerTransfer>,
      loading: null == loading
          ? _self.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      busy: null == busy
          ? _self.busy
          : busy // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$TransfersEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TransfersEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TransfersEvent()';
  }
}

/// @nodoc
class $TransfersEventCopyWith<$Res> {
  $TransfersEventCopyWith(TransfersEvent _, $Res Function(TransfersEvent) __);
}

/// Adds pattern-matching-related methods to [TransfersEvent].
extension TransfersEventPatterns on TransfersEvent {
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
    TResult Function(TransfersFailed value)? failed,
    TResult Function(TransfersRevoked value)? revoked,
    TResult Function(TransfersReconciled value)? reconciled,
    TResult Function(TransfersOpenImport value)? openImport,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TransfersFailed() when failed != null:
        return failed(_that);
      case TransfersRevoked() when revoked != null:
        return revoked(_that);
      case TransfersReconciled() when reconciled != null:
        return reconciled(_that);
      case TransfersOpenImport() when openImport != null:
        return openImport(_that);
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
    required TResult Function(TransfersFailed value) failed,
    required TResult Function(TransfersRevoked value) revoked,
    required TResult Function(TransfersReconciled value) reconciled,
    required TResult Function(TransfersOpenImport value) openImport,
  }) {
    final _that = this;
    switch (_that) {
      case TransfersFailed():
        return failed(_that);
      case TransfersRevoked():
        return revoked(_that);
      case TransfersReconciled():
        return reconciled(_that);
      case TransfersOpenImport():
        return openImport(_that);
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
    TResult? Function(TransfersFailed value)? failed,
    TResult? Function(TransfersRevoked value)? revoked,
    TResult? Function(TransfersReconciled value)? reconciled,
    TResult? Function(TransfersOpenImport value)? openImport,
  }) {
    final _that = this;
    switch (_that) {
      case TransfersFailed() when failed != null:
        return failed(_that);
      case TransfersRevoked() when revoked != null:
        return revoked(_that);
      case TransfersReconciled() when reconciled != null:
        return reconciled(_that);
      case TransfersOpenImport() when openImport != null:
        return openImport(_that);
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
    TResult Function(TransferError error)? failed,
    TResult Function()? revoked,
    TResult Function(int count)? reconciled,
    TResult Function(Uint8List package)? openImport,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TransfersFailed() when failed != null:
        return failed(_that.error);
      case TransfersRevoked() when revoked != null:
        return revoked();
      case TransfersReconciled() when reconciled != null:
        return reconciled(_that.count);
      case TransfersOpenImport() when openImport != null:
        return openImport(_that.package);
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
    required TResult Function(TransferError error) failed,
    required TResult Function() revoked,
    required TResult Function(int count) reconciled,
    required TResult Function(Uint8List package) openImport,
  }) {
    final _that = this;
    switch (_that) {
      case TransfersFailed():
        return failed(_that.error);
      case TransfersRevoked():
        return revoked();
      case TransfersReconciled():
        return reconciled(_that.count);
      case TransfersOpenImport():
        return openImport(_that.package);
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
    TResult? Function(TransferError error)? failed,
    TResult? Function()? revoked,
    TResult? Function(int count)? reconciled,
    TResult? Function(Uint8List package)? openImport,
  }) {
    final _that = this;
    switch (_that) {
      case TransfersFailed() when failed != null:
        return failed(_that.error);
      case TransfersRevoked() when revoked != null:
        return revoked();
      case TransfersReconciled() when reconciled != null:
        return reconciled(_that.count);
      case TransfersOpenImport() when openImport != null:
        return openImport(_that.package);
      case _:
        return null;
    }
  }
}

/// @nodoc

class TransfersFailed implements TransfersEvent {
  const TransfersFailed(this.error);

  final TransferError error;

  /// Create a copy of TransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransfersFailedCopyWith<TransfersFailed> get copyWith =>
      _$TransfersFailedCopyWithImpl<TransfersFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransfersFailed &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'TransfersEvent.failed(error: $error)';
  }
}

/// @nodoc
abstract mixin class $TransfersFailedCopyWith<$Res>
    implements $TransfersEventCopyWith<$Res> {
  factory $TransfersFailedCopyWith(
          TransfersFailed value, $Res Function(TransfersFailed) _then) =
      _$TransfersFailedCopyWithImpl;
  @useResult
  $Res call({TransferError error});
}

/// @nodoc
class _$TransfersFailedCopyWithImpl<$Res>
    implements $TransfersFailedCopyWith<$Res> {
  _$TransfersFailedCopyWithImpl(this._self, this._then);

  final TransfersFailed _self;
  final $Res Function(TransfersFailed) _then;

  /// Create a copy of TransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(TransfersFailed(
      null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as TransferError,
    ));
  }
}

/// @nodoc

class TransfersRevoked implements TransfersEvent {
  const TransfersRevoked();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TransfersRevoked);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TransfersEvent.revoked()';
  }
}

/// @nodoc

class TransfersReconciled implements TransfersEvent {
  const TransfersReconciled(this.count);

  final int count;

  /// Create a copy of TransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransfersReconciledCopyWith<TransfersReconciled> get copyWith =>
      _$TransfersReconciledCopyWithImpl<TransfersReconciled>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransfersReconciled &&
            (identical(other.count, count) || other.count == count));
  }

  @override
  int get hashCode => Object.hash(runtimeType, count);

  @override
  String toString() {
    return 'TransfersEvent.reconciled(count: $count)';
  }
}

/// @nodoc
abstract mixin class $TransfersReconciledCopyWith<$Res>
    implements $TransfersEventCopyWith<$Res> {
  factory $TransfersReconciledCopyWith(
          TransfersReconciled value, $Res Function(TransfersReconciled) _then) =
      _$TransfersReconciledCopyWithImpl;
  @useResult
  $Res call({int count});
}

/// @nodoc
class _$TransfersReconciledCopyWithImpl<$Res>
    implements $TransfersReconciledCopyWith<$Res> {
  _$TransfersReconciledCopyWithImpl(this._self, this._then);

  final TransfersReconciled _self;
  final $Res Function(TransfersReconciled) _then;

  /// Create a copy of TransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? count = null,
  }) {
    return _then(TransfersReconciled(
      null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class TransfersOpenImport implements TransfersEvent {
  const TransfersOpenImport(this.package);

  final Uint8List package;

  /// Create a copy of TransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransfersOpenImportCopyWith<TransfersOpenImport> get copyWith =>
      _$TransfersOpenImportCopyWithImpl<TransfersOpenImport>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransfersOpenImport &&
            const DeepCollectionEquality().equals(other.package, package));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(package));

  @override
  String toString() {
    return 'TransfersEvent.openImport(package: $package)';
  }
}

/// @nodoc
abstract mixin class $TransfersOpenImportCopyWith<$Res>
    implements $TransfersEventCopyWith<$Res> {
  factory $TransfersOpenImportCopyWith(
          TransfersOpenImport value, $Res Function(TransfersOpenImport) _then) =
      _$TransfersOpenImportCopyWithImpl;
  @useResult
  $Res call({Uint8List package});
}

/// @nodoc
class _$TransfersOpenImportCopyWithImpl<$Res>
    implements $TransfersOpenImportCopyWith<$Res> {
  _$TransfersOpenImportCopyWithImpl(this._self, this._then);

  final TransfersOpenImport _self;
  final $Res Function(TransfersOpenImport) _then;

  /// Create a copy of TransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? package = null,
  }) {
    return _then(TransfersOpenImport(
      null == package
          ? _self.package
          : package // ignore: cast_nullable_to_non_nullable
              as Uint8List,
    ));
  }
}

// dart format on
