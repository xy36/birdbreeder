// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_link_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContactLinkState {
  bool? get linked;
  bool get busy;

  /// Create a copy of ContactLinkState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ContactLinkStateCopyWith<ContactLinkState> get copyWith =>
      _$ContactLinkStateCopyWithImpl<ContactLinkState>(
          this as ContactLinkState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ContactLinkState &&
            (identical(other.linked, linked) || other.linked == linked) &&
            (identical(other.busy, busy) || other.busy == busy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, linked, busy);

  @override
  String toString() {
    return 'ContactLinkState(linked: $linked, busy: $busy)';
  }
}

/// @nodoc
abstract mixin class $ContactLinkStateCopyWith<$Res> {
  factory $ContactLinkStateCopyWith(
          ContactLinkState value, $Res Function(ContactLinkState) _then) =
      _$ContactLinkStateCopyWithImpl;
  @useResult
  $Res call({bool? linked, bool busy});
}

/// @nodoc
class _$ContactLinkStateCopyWithImpl<$Res>
    implements $ContactLinkStateCopyWith<$Res> {
  _$ContactLinkStateCopyWithImpl(this._self, this._then);

  final ContactLinkState _self;
  final $Res Function(ContactLinkState) _then;

  /// Create a copy of ContactLinkState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? linked = freezed,
    Object? busy = null,
  }) {
    return _then(_self.copyWith(
      linked: freezed == linked
          ? _self.linked
          : linked // ignore: cast_nullable_to_non_nullable
              as bool?,
      busy: null == busy
          ? _self.busy
          : busy // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ContactLinkState].
extension ContactLinkStatePatterns on ContactLinkState {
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
    TResult Function(_ContactLinkState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ContactLinkState() when $default != null:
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
    TResult Function(_ContactLinkState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ContactLinkState():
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
    TResult? Function(_ContactLinkState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ContactLinkState() when $default != null:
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
    TResult Function(bool? linked, bool busy)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ContactLinkState() when $default != null:
        return $default(_that.linked, _that.busy);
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
    TResult Function(bool? linked, bool busy) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ContactLinkState():
        return $default(_that.linked, _that.busy);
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
    TResult? Function(bool? linked, bool busy)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ContactLinkState() when $default != null:
        return $default(_that.linked, _that.busy);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ContactLinkState implements ContactLinkState {
  const _ContactLinkState({this.linked, this.busy = false});

  @override
  final bool? linked;
  @override
  @JsonKey()
  final bool busy;

  /// Create a copy of ContactLinkState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ContactLinkStateCopyWith<_ContactLinkState> get copyWith =>
      __$ContactLinkStateCopyWithImpl<_ContactLinkState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ContactLinkState &&
            (identical(other.linked, linked) || other.linked == linked) &&
            (identical(other.busy, busy) || other.busy == busy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, linked, busy);

  @override
  String toString() {
    return 'ContactLinkState(linked: $linked, busy: $busy)';
  }
}

/// @nodoc
abstract mixin class _$ContactLinkStateCopyWith<$Res>
    implements $ContactLinkStateCopyWith<$Res> {
  factory _$ContactLinkStateCopyWith(
          _ContactLinkState value, $Res Function(_ContactLinkState) _then) =
      __$ContactLinkStateCopyWithImpl;
  @override
  @useResult
  $Res call({bool? linked, bool busy});
}

/// @nodoc
class __$ContactLinkStateCopyWithImpl<$Res>
    implements _$ContactLinkStateCopyWith<$Res> {
  __$ContactLinkStateCopyWithImpl(this._self, this._then);

  final _ContactLinkState _self;
  final $Res Function(_ContactLinkState) _then;

  /// Create a copy of ContactLinkState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? linked = freezed,
    Object? busy = null,
  }) {
    return _then(_ContactLinkState(
      linked: freezed == linked
          ? _self.linked
          : linked // ignore: cast_nullable_to_non_nullable
              as bool?,
      busy: null == busy
          ? _self.busy
          : busy // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$ContactLinkEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ContactLinkEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ContactLinkEvent()';
  }
}

/// @nodoc
class $ContactLinkEventCopyWith<$Res> {
  $ContactLinkEventCopyWith(
      ContactLinkEvent _, $Res Function(ContactLinkEvent) __);
}

/// Adds pattern-matching-related methods to [ContactLinkEvent].
extension ContactLinkEventPatterns on ContactLinkEvent {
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
    TResult Function(ContactLinkLinked value)? linked,
    TResult Function(ContactLinkUnlinked value)? unlinked,
    TResult Function(ContactLinkFailed value)? failed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ContactLinkLinked() when linked != null:
        return linked(_that);
      case ContactLinkUnlinked() when unlinked != null:
        return unlinked(_that);
      case ContactLinkFailed() when failed != null:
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
    required TResult Function(ContactLinkLinked value) linked,
    required TResult Function(ContactLinkUnlinked value) unlinked,
    required TResult Function(ContactLinkFailed value) failed,
  }) {
    final _that = this;
    switch (_that) {
      case ContactLinkLinked():
        return linked(_that);
      case ContactLinkUnlinked():
        return unlinked(_that);
      case ContactLinkFailed():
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
    TResult? Function(ContactLinkLinked value)? linked,
    TResult? Function(ContactLinkUnlinked value)? unlinked,
    TResult? Function(ContactLinkFailed value)? failed,
  }) {
    final _that = this;
    switch (_that) {
      case ContactLinkLinked() when linked != null:
        return linked(_that);
      case ContactLinkUnlinked() when unlinked != null:
        return unlinked(_that);
      case ContactLinkFailed() when failed != null:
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
    TResult Function(String name, String? breederNumber)? linked,
    TResult Function()? unlinked,
    TResult Function(TransferError error)? failed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ContactLinkLinked() when linked != null:
        return linked(_that.name, _that.breederNumber);
      case ContactLinkUnlinked() when unlinked != null:
        return unlinked();
      case ContactLinkFailed() when failed != null:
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
    required TResult Function(String name, String? breederNumber) linked,
    required TResult Function() unlinked,
    required TResult Function(TransferError error) failed,
  }) {
    final _that = this;
    switch (_that) {
      case ContactLinkLinked():
        return linked(_that.name, _that.breederNumber);
      case ContactLinkUnlinked():
        return unlinked();
      case ContactLinkFailed():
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
    TResult? Function(String name, String? breederNumber)? linked,
    TResult? Function()? unlinked,
    TResult? Function(TransferError error)? failed,
  }) {
    final _that = this;
    switch (_that) {
      case ContactLinkLinked() when linked != null:
        return linked(_that.name, _that.breederNumber);
      case ContactLinkUnlinked() when unlinked != null:
        return unlinked();
      case ContactLinkFailed() when failed != null:
        return failed(_that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ContactLinkLinked implements ContactLinkEvent {
  const ContactLinkLinked({required this.name, this.breederNumber});

  final String name;
  final String? breederNumber;

  /// Create a copy of ContactLinkEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ContactLinkLinkedCopyWith<ContactLinkLinked> get copyWith =>
      _$ContactLinkLinkedCopyWithImpl<ContactLinkLinked>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ContactLinkLinked &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.breederNumber, breederNumber) ||
                other.breederNumber == breederNumber));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, breederNumber);

  @override
  String toString() {
    return 'ContactLinkEvent.linked(name: $name, breederNumber: $breederNumber)';
  }
}

/// @nodoc
abstract mixin class $ContactLinkLinkedCopyWith<$Res>
    implements $ContactLinkEventCopyWith<$Res> {
  factory $ContactLinkLinkedCopyWith(
          ContactLinkLinked value, $Res Function(ContactLinkLinked) _then) =
      _$ContactLinkLinkedCopyWithImpl;
  @useResult
  $Res call({String name, String? breederNumber});
}

/// @nodoc
class _$ContactLinkLinkedCopyWithImpl<$Res>
    implements $ContactLinkLinkedCopyWith<$Res> {
  _$ContactLinkLinkedCopyWithImpl(this._self, this._then);

  final ContactLinkLinked _self;
  final $Res Function(ContactLinkLinked) _then;

  /// Create a copy of ContactLinkEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? breederNumber = freezed,
  }) {
    return _then(ContactLinkLinked(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      breederNumber: freezed == breederNumber
          ? _self.breederNumber
          : breederNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class ContactLinkUnlinked implements ContactLinkEvent {
  const ContactLinkUnlinked();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ContactLinkUnlinked);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ContactLinkEvent.unlinked()';
  }
}

/// @nodoc

class ContactLinkFailed implements ContactLinkEvent {
  const ContactLinkFailed(this.error);

  final TransferError error;

  /// Create a copy of ContactLinkEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ContactLinkFailedCopyWith<ContactLinkFailed> get copyWith =>
      _$ContactLinkFailedCopyWithImpl<ContactLinkFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ContactLinkFailed &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'ContactLinkEvent.failed(error: $error)';
  }
}

/// @nodoc
abstract mixin class $ContactLinkFailedCopyWith<$Res>
    implements $ContactLinkEventCopyWith<$Res> {
  factory $ContactLinkFailedCopyWith(
          ContactLinkFailed value, $Res Function(ContactLinkFailed) _then) =
      _$ContactLinkFailedCopyWithImpl;
  @useResult
  $Res call({TransferError error});
}

/// @nodoc
class _$ContactLinkFailedCopyWithImpl<$Res>
    implements $ContactLinkFailedCopyWith<$Res> {
  _$ContactLinkFailedCopyWithImpl(this._self, this._then);

  final ContactLinkFailed _self;
  final $Res Function(ContactLinkFailed) _then;

  /// Create a copy of ContactLinkEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(ContactLinkFailed(
      null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as TransferError,
    ));
  }
}

/// @nodoc
mixin _$ContactCodeState {
  String? get code;
  TransferError? get error;

  /// Create a copy of ContactCodeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ContactCodeStateCopyWith<ContactCodeState> get copyWith =>
      _$ContactCodeStateCopyWithImpl<ContactCodeState>(
          this as ContactCodeState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ContactCodeState &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, error);

  @override
  String toString() {
    return 'ContactCodeState(code: $code, error: $error)';
  }
}

/// @nodoc
abstract mixin class $ContactCodeStateCopyWith<$Res> {
  factory $ContactCodeStateCopyWith(
          ContactCodeState value, $Res Function(ContactCodeState) _then) =
      _$ContactCodeStateCopyWithImpl;
  @useResult
  $Res call({String? code, TransferError? error});
}

/// @nodoc
class _$ContactCodeStateCopyWithImpl<$Res>
    implements $ContactCodeStateCopyWith<$Res> {
  _$ContactCodeStateCopyWithImpl(this._self, this._then);

  final ContactCodeState _self;
  final $Res Function(ContactCodeState) _then;

  /// Create a copy of ContactCodeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as TransferError?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ContactCodeState].
extension ContactCodeStatePatterns on ContactCodeState {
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
    TResult Function(_ContactCodeState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ContactCodeState() when $default != null:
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
    TResult Function(_ContactCodeState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ContactCodeState():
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
    TResult? Function(_ContactCodeState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ContactCodeState() when $default != null:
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
    TResult Function(String? code, TransferError? error)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ContactCodeState() when $default != null:
        return $default(_that.code, _that.error);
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
    TResult Function(String? code, TransferError? error) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ContactCodeState():
        return $default(_that.code, _that.error);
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
    TResult? Function(String? code, TransferError? error)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ContactCodeState() when $default != null:
        return $default(_that.code, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ContactCodeState implements ContactCodeState {
  const _ContactCodeState({this.code, this.error});

  @override
  final String? code;
  @override
  final TransferError? error;

  /// Create a copy of ContactCodeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ContactCodeStateCopyWith<_ContactCodeState> get copyWith =>
      __$ContactCodeStateCopyWithImpl<_ContactCodeState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ContactCodeState &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, error);

  @override
  String toString() {
    return 'ContactCodeState(code: $code, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$ContactCodeStateCopyWith<$Res>
    implements $ContactCodeStateCopyWith<$Res> {
  factory _$ContactCodeStateCopyWith(
          _ContactCodeState value, $Res Function(_ContactCodeState) _then) =
      __$ContactCodeStateCopyWithImpl;
  @override
  @useResult
  $Res call({String? code, TransferError? error});
}

/// @nodoc
class __$ContactCodeStateCopyWithImpl<$Res>
    implements _$ContactCodeStateCopyWith<$Res> {
  __$ContactCodeStateCopyWithImpl(this._self, this._then);

  final _ContactCodeState _self;
  final $Res Function(_ContactCodeState) _then;

  /// Create a copy of ContactCodeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = freezed,
    Object? error = freezed,
  }) {
    return _then(_ContactCodeState(
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as TransferError?,
    ));
  }
}

// dart format on
