// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_bestands_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedBestandsState {
  /// The shared Bestand shown on this device, `null` for the own one.
  String? get activeId;
  bool get loading;
  bool get busy;

  /// The account's own Bestand on the server, `null` before it syncs.
  BestandSummary? get own;
  List<BestandSummary> get joined;
  List<BestandMember> get members;
  BestandInvite? get invite;
  SharedBestandError? get error;

  /// Create a copy of SharedBestandsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SharedBestandsStateCopyWith<SharedBestandsState> get copyWith =>
      _$SharedBestandsStateCopyWithImpl<SharedBestandsState>(
          this as SharedBestandsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SharedBestandsState &&
            (identical(other.activeId, activeId) ||
                other.activeId == activeId) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.busy, busy) || other.busy == busy) &&
            (identical(other.own, own) || other.own == own) &&
            const DeepCollectionEquality().equals(other.joined, joined) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.invite, invite) || other.invite == invite) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      activeId,
      loading,
      busy,
      own,
      const DeepCollectionEquality().hash(joined),
      const DeepCollectionEquality().hash(members),
      invite,
      error);

  @override
  String toString() {
    return 'SharedBestandsState(activeId: $activeId, loading: $loading, busy: $busy, own: $own, joined: $joined, members: $members, invite: $invite, error: $error)';
  }
}

/// @nodoc
abstract mixin class $SharedBestandsStateCopyWith<$Res> {
  factory $SharedBestandsStateCopyWith(
          SharedBestandsState value, $Res Function(SharedBestandsState) _then) =
      _$SharedBestandsStateCopyWithImpl;
  @useResult
  $Res call(
      {String? activeId,
      bool loading,
      bool busy,
      BestandSummary? own,
      List<BestandSummary> joined,
      List<BestandMember> members,
      BestandInvite? invite,
      SharedBestandError? error});

  $BestandSummaryCopyWith<$Res>? get own;
}

/// @nodoc
class _$SharedBestandsStateCopyWithImpl<$Res>
    implements $SharedBestandsStateCopyWith<$Res> {
  _$SharedBestandsStateCopyWithImpl(this._self, this._then);

  final SharedBestandsState _self;
  final $Res Function(SharedBestandsState) _then;

  /// Create a copy of SharedBestandsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activeId = freezed,
    Object? loading = null,
    Object? busy = null,
    Object? own = freezed,
    Object? joined = null,
    Object? members = null,
    Object? invite = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      activeId: freezed == activeId
          ? _self.activeId
          : activeId // ignore: cast_nullable_to_non_nullable
              as String?,
      loading: null == loading
          ? _self.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      busy: null == busy
          ? _self.busy
          : busy // ignore: cast_nullable_to_non_nullable
              as bool,
      own: freezed == own
          ? _self.own
          : own // ignore: cast_nullable_to_non_nullable
              as BestandSummary?,
      joined: null == joined
          ? _self.joined
          : joined // ignore: cast_nullable_to_non_nullable
              as List<BestandSummary>,
      members: null == members
          ? _self.members
          : members // ignore: cast_nullable_to_non_nullable
              as List<BestandMember>,
      invite: freezed == invite
          ? _self.invite
          : invite // ignore: cast_nullable_to_non_nullable
              as BestandInvite?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as SharedBestandError?,
    ));
  }

  /// Create a copy of SharedBestandsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BestandSummaryCopyWith<$Res>? get own {
    if (_self.own == null) {
      return null;
    }

    return $BestandSummaryCopyWith<$Res>(_self.own!, (value) {
      return _then(_self.copyWith(own: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SharedBestandsState].
extension SharedBestandsStatePatterns on SharedBestandsState {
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
    TResult Function(_SharedBestandsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SharedBestandsState() when $default != null:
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
    TResult Function(_SharedBestandsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SharedBestandsState():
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
    TResult? Function(_SharedBestandsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SharedBestandsState() when $default != null:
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
            String? activeId,
            bool loading,
            bool busy,
            BestandSummary? own,
            List<BestandSummary> joined,
            List<BestandMember> members,
            BestandInvite? invite,
            SharedBestandError? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SharedBestandsState() when $default != null:
        return $default(_that.activeId, _that.loading, _that.busy, _that.own,
            _that.joined, _that.members, _that.invite, _that.error);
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
            String? activeId,
            bool loading,
            bool busy,
            BestandSummary? own,
            List<BestandSummary> joined,
            List<BestandMember> members,
            BestandInvite? invite,
            SharedBestandError? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SharedBestandsState():
        return $default(_that.activeId, _that.loading, _that.busy, _that.own,
            _that.joined, _that.members, _that.invite, _that.error);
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
            String? activeId,
            bool loading,
            bool busy,
            BestandSummary? own,
            List<BestandSummary> joined,
            List<BestandMember> members,
            BestandInvite? invite,
            SharedBestandError? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SharedBestandsState() when $default != null:
        return $default(_that.activeId, _that.loading, _that.busy, _that.own,
            _that.joined, _that.members, _that.invite, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SharedBestandsState implements SharedBestandsState {
  const _SharedBestandsState(
      {this.activeId,
      this.loading = true,
      this.busy = false,
      this.own,
      final List<BestandSummary> joined = const <BestandSummary>[],
      final List<BestandMember> members = const <BestandMember>[],
      this.invite,
      this.error})
      : _joined = joined,
        _members = members;

  /// The shared Bestand shown on this device, `null` for the own one.
  @override
  final String? activeId;
  @override
  @JsonKey()
  final bool loading;
  @override
  @JsonKey()
  final bool busy;

  /// The account's own Bestand on the server, `null` before it syncs.
  @override
  final BestandSummary? own;
  final List<BestandSummary> _joined;
  @override
  @JsonKey()
  List<BestandSummary> get joined {
    if (_joined is EqualUnmodifiableListView) return _joined;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_joined);
  }

  final List<BestandMember> _members;
  @override
  @JsonKey()
  List<BestandMember> get members {
    if (_members is EqualUnmodifiableListView) return _members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_members);
  }

  @override
  final BestandInvite? invite;
  @override
  final SharedBestandError? error;

  /// Create a copy of SharedBestandsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SharedBestandsStateCopyWith<_SharedBestandsState> get copyWith =>
      __$SharedBestandsStateCopyWithImpl<_SharedBestandsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SharedBestandsState &&
            (identical(other.activeId, activeId) ||
                other.activeId == activeId) &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.busy, busy) || other.busy == busy) &&
            (identical(other.own, own) || other.own == own) &&
            const DeepCollectionEquality().equals(other._joined, _joined) &&
            const DeepCollectionEquality().equals(other._members, _members) &&
            (identical(other.invite, invite) || other.invite == invite) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      activeId,
      loading,
      busy,
      own,
      const DeepCollectionEquality().hash(_joined),
      const DeepCollectionEquality().hash(_members),
      invite,
      error);

  @override
  String toString() {
    return 'SharedBestandsState(activeId: $activeId, loading: $loading, busy: $busy, own: $own, joined: $joined, members: $members, invite: $invite, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$SharedBestandsStateCopyWith<$Res>
    implements $SharedBestandsStateCopyWith<$Res> {
  factory _$SharedBestandsStateCopyWith(_SharedBestandsState value,
          $Res Function(_SharedBestandsState) _then) =
      __$SharedBestandsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? activeId,
      bool loading,
      bool busy,
      BestandSummary? own,
      List<BestandSummary> joined,
      List<BestandMember> members,
      BestandInvite? invite,
      SharedBestandError? error});

  @override
  $BestandSummaryCopyWith<$Res>? get own;
}

/// @nodoc
class __$SharedBestandsStateCopyWithImpl<$Res>
    implements _$SharedBestandsStateCopyWith<$Res> {
  __$SharedBestandsStateCopyWithImpl(this._self, this._then);

  final _SharedBestandsState _self;
  final $Res Function(_SharedBestandsState) _then;

  /// Create a copy of SharedBestandsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? activeId = freezed,
    Object? loading = null,
    Object? busy = null,
    Object? own = freezed,
    Object? joined = null,
    Object? members = null,
    Object? invite = freezed,
    Object? error = freezed,
  }) {
    return _then(_SharedBestandsState(
      activeId: freezed == activeId
          ? _self.activeId
          : activeId // ignore: cast_nullable_to_non_nullable
              as String?,
      loading: null == loading
          ? _self.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      busy: null == busy
          ? _self.busy
          : busy // ignore: cast_nullable_to_non_nullable
              as bool,
      own: freezed == own
          ? _self.own
          : own // ignore: cast_nullable_to_non_nullable
              as BestandSummary?,
      joined: null == joined
          ? _self._joined
          : joined // ignore: cast_nullable_to_non_nullable
              as List<BestandSummary>,
      members: null == members
          ? _self._members
          : members // ignore: cast_nullable_to_non_nullable
              as List<BestandMember>,
      invite: freezed == invite
          ? _self.invite
          : invite // ignore: cast_nullable_to_non_nullable
              as BestandInvite?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as SharedBestandError?,
    ));
  }

  /// Create a copy of SharedBestandsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BestandSummaryCopyWith<$Res>? get own {
    if (_self.own == null) {
      return null;
    }

    return $BestandSummaryCopyWith<$Res>(_self.own!, (value) {
      return _then(_self.copyWith(own: value));
    });
  }
}

/// @nodoc
mixin _$SharedBestandsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SharedBestandsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SharedBestandsEvent()';
  }
}

/// @nodoc
class $SharedBestandsEventCopyWith<$Res> {
  $SharedBestandsEventCopyWith(
      SharedBestandsEvent _, $Res Function(SharedBestandsEvent) __);
}

/// Adds pattern-matching-related methods to [SharedBestandsEvent].
extension SharedBestandsEventPatterns on SharedBestandsEvent {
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
    TResult Function(SharedBestandsRemoved value)? removed,
    TResult Function(SharedBestandsLeft value)? left,
    TResult Function(SharedBestandsFailed value)? failed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SharedBestandsRemoved() when removed != null:
        return removed(_that);
      case SharedBestandsLeft() when left != null:
        return left(_that);
      case SharedBestandsFailed() when failed != null:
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
    required TResult Function(SharedBestandsRemoved value) removed,
    required TResult Function(SharedBestandsLeft value) left,
    required TResult Function(SharedBestandsFailed value) failed,
  }) {
    final _that = this;
    switch (_that) {
      case SharedBestandsRemoved():
        return removed(_that);
      case SharedBestandsLeft():
        return left(_that);
      case SharedBestandsFailed():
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
    TResult? Function(SharedBestandsRemoved value)? removed,
    TResult? Function(SharedBestandsLeft value)? left,
    TResult? Function(SharedBestandsFailed value)? failed,
  }) {
    final _that = this;
    switch (_that) {
      case SharedBestandsRemoved() when removed != null:
        return removed(_that);
      case SharedBestandsLeft() when left != null:
        return left(_that);
      case SharedBestandsFailed() when failed != null:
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
    TResult Function()? removed,
    TResult Function()? left,
    TResult Function(SharedBestandError error)? failed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SharedBestandsRemoved() when removed != null:
        return removed();
      case SharedBestandsLeft() when left != null:
        return left();
      case SharedBestandsFailed() when failed != null:
        return failed(_that.error);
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
    required TResult Function() removed,
    required TResult Function() left,
    required TResult Function(SharedBestandError error) failed,
  }) {
    final _that = this;
    switch (_that) {
      case SharedBestandsRemoved():
        return removed();
      case SharedBestandsLeft():
        return left();
      case SharedBestandsFailed():
        return failed(_that.error);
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
    TResult? Function()? removed,
    TResult? Function()? left,
    TResult? Function(SharedBestandError error)? failed,
  }) {
    final _that = this;
    switch (_that) {
      case SharedBestandsRemoved() when removed != null:
        return removed();
      case SharedBestandsLeft() when left != null:
        return left();
      case SharedBestandsFailed() when failed != null:
        return failed(_that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SharedBestandsRemoved implements SharedBestandsEvent {
  const SharedBestandsRemoved();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SharedBestandsRemoved);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SharedBestandsEvent.removed()';
  }
}

/// @nodoc

class SharedBestandsLeft implements SharedBestandsEvent {
  const SharedBestandsLeft();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SharedBestandsLeft);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SharedBestandsEvent.left()';
  }
}

/// @nodoc

class SharedBestandsFailed implements SharedBestandsEvent {
  const SharedBestandsFailed(this.error);

  final SharedBestandError error;

  /// Create a copy of SharedBestandsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SharedBestandsFailedCopyWith<SharedBestandsFailed> get copyWith =>
      _$SharedBestandsFailedCopyWithImpl<SharedBestandsFailed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SharedBestandsFailed &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'SharedBestandsEvent.failed(error: $error)';
  }
}

/// @nodoc
abstract mixin class $SharedBestandsFailedCopyWith<$Res>
    implements $SharedBestandsEventCopyWith<$Res> {
  factory $SharedBestandsFailedCopyWith(SharedBestandsFailed value,
          $Res Function(SharedBestandsFailed) _then) =
      _$SharedBestandsFailedCopyWithImpl;
  @useResult
  $Res call({SharedBestandError error});
}

/// @nodoc
class _$SharedBestandsFailedCopyWithImpl<$Res>
    implements $SharedBestandsFailedCopyWith<$Res> {
  _$SharedBestandsFailedCopyWithImpl(this._self, this._then);

  final SharedBestandsFailed _self;
  final $Res Function(SharedBestandsFailed) _then;

  /// Create a copy of SharedBestandsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(SharedBestandsFailed(
      null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as SharedBestandError,
    ));
  }
}

// dart format on
