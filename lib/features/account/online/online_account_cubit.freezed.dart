// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'online_account_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OnlineAccountState {
  AccountUser? get user;
  bool get busy;

  /// Whether the page offers to sign in with Google.
  bool get googleAvailable;

  /// The address that waits for its confirmation link to be opened.
  String? get unconfirmedEmail;

  /// Create a copy of OnlineAccountState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OnlineAccountStateCopyWith<OnlineAccountState> get copyWith =>
      _$OnlineAccountStateCopyWithImpl<OnlineAccountState>(
          this as OnlineAccountState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OnlineAccountState &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.busy, busy) || other.busy == busy) &&
            (identical(other.googleAvailable, googleAvailable) ||
                other.googleAvailable == googleAvailable) &&
            (identical(other.unconfirmedEmail, unconfirmedEmail) ||
                other.unconfirmedEmail == unconfirmedEmail));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, user, busy, googleAvailable, unconfirmedEmail);

  @override
  String toString() {
    return 'OnlineAccountState(user: $user, busy: $busy, googleAvailable: $googleAvailable, unconfirmedEmail: $unconfirmedEmail)';
  }
}

/// @nodoc
abstract mixin class $OnlineAccountStateCopyWith<$Res> {
  factory $OnlineAccountStateCopyWith(
          OnlineAccountState value, $Res Function(OnlineAccountState) _then) =
      _$OnlineAccountStateCopyWithImpl;
  @useResult
  $Res call(
      {AccountUser? user,
      bool busy,
      bool googleAvailable,
      String? unconfirmedEmail});

  $AccountUserCopyWith<$Res>? get user;
}

/// @nodoc
class _$OnlineAccountStateCopyWithImpl<$Res>
    implements $OnlineAccountStateCopyWith<$Res> {
  _$OnlineAccountStateCopyWithImpl(this._self, this._then);

  final OnlineAccountState _self;
  final $Res Function(OnlineAccountState) _then;

  /// Create a copy of OnlineAccountState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? busy = null,
    Object? googleAvailable = null,
    Object? unconfirmedEmail = freezed,
  }) {
    return _then(_self.copyWith(
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as AccountUser?,
      busy: null == busy
          ? _self.busy
          : busy // ignore: cast_nullable_to_non_nullable
              as bool,
      googleAvailable: null == googleAvailable
          ? _self.googleAvailable
          : googleAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
      unconfirmedEmail: freezed == unconfirmedEmail
          ? _self.unconfirmedEmail
          : unconfirmedEmail // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of OnlineAccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountUserCopyWith<$Res>? get user {
    if (_self.user == null) {
      return null;
    }

    return $AccountUserCopyWith<$Res>(_self.user!, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// Adds pattern-matching-related methods to [OnlineAccountState].
extension OnlineAccountStatePatterns on OnlineAccountState {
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
    TResult Function(_OnlineAccountState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OnlineAccountState() when $default != null:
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
    TResult Function(_OnlineAccountState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnlineAccountState():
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
    TResult? Function(_OnlineAccountState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnlineAccountState() when $default != null:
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
    TResult Function(AccountUser? user, bool busy, bool googleAvailable,
            String? unconfirmedEmail)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OnlineAccountState() when $default != null:
        return $default(_that.user, _that.busy, _that.googleAvailable,
            _that.unconfirmedEmail);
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
    TResult Function(AccountUser? user, bool busy, bool googleAvailable,
            String? unconfirmedEmail)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnlineAccountState():
        return $default(_that.user, _that.busy, _that.googleAvailable,
            _that.unconfirmedEmail);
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
    TResult? Function(AccountUser? user, bool busy, bool googleAvailable,
            String? unconfirmedEmail)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OnlineAccountState() when $default != null:
        return $default(_that.user, _that.busy, _that.googleAvailable,
            _that.unconfirmedEmail);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _OnlineAccountState implements OnlineAccountState {
  const _OnlineAccountState(
      {this.user,
      this.busy = false,
      this.googleAvailable = false,
      this.unconfirmedEmail});

  @override
  final AccountUser? user;
  @override
  @JsonKey()
  final bool busy;

  /// Whether the page offers to sign in with Google.
  @override
  @JsonKey()
  final bool googleAvailable;

  /// The address that waits for its confirmation link to be opened.
  @override
  final String? unconfirmedEmail;

  /// Create a copy of OnlineAccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OnlineAccountStateCopyWith<_OnlineAccountState> get copyWith =>
      __$OnlineAccountStateCopyWithImpl<_OnlineAccountState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OnlineAccountState &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.busy, busy) || other.busy == busy) &&
            (identical(other.googleAvailable, googleAvailable) ||
                other.googleAvailable == googleAvailable) &&
            (identical(other.unconfirmedEmail, unconfirmedEmail) ||
                other.unconfirmedEmail == unconfirmedEmail));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, user, busy, googleAvailable, unconfirmedEmail);

  @override
  String toString() {
    return 'OnlineAccountState(user: $user, busy: $busy, googleAvailable: $googleAvailable, unconfirmedEmail: $unconfirmedEmail)';
  }
}

/// @nodoc
abstract mixin class _$OnlineAccountStateCopyWith<$Res>
    implements $OnlineAccountStateCopyWith<$Res> {
  factory _$OnlineAccountStateCopyWith(
          _OnlineAccountState value, $Res Function(_OnlineAccountState) _then) =
      __$OnlineAccountStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {AccountUser? user,
      bool busy,
      bool googleAvailable,
      String? unconfirmedEmail});

  @override
  $AccountUserCopyWith<$Res>? get user;
}

/// @nodoc
class __$OnlineAccountStateCopyWithImpl<$Res>
    implements _$OnlineAccountStateCopyWith<$Res> {
  __$OnlineAccountStateCopyWithImpl(this._self, this._then);

  final _OnlineAccountState _self;
  final $Res Function(_OnlineAccountState) _then;

  /// Create a copy of OnlineAccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? user = freezed,
    Object? busy = null,
    Object? googleAvailable = null,
    Object? unconfirmedEmail = freezed,
  }) {
    return _then(_OnlineAccountState(
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as AccountUser?,
      busy: null == busy
          ? _self.busy
          : busy // ignore: cast_nullable_to_non_nullable
              as bool,
      googleAvailable: null == googleAvailable
          ? _self.googleAvailable
          : googleAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
      unconfirmedEmail: freezed == unconfirmedEmail
          ? _self.unconfirmedEmail
          : unconfirmedEmail // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of OnlineAccountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountUserCopyWith<$Res>? get user {
    if (_self.user == null) {
      return null;
    }

    return $AccountUserCopyWith<$Res>(_self.user!, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
mixin _$OnlineAccountEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OnlineAccountEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OnlineAccountEvent()';
  }
}

/// @nodoc
class $OnlineAccountEventCopyWith<$Res> {
  $OnlineAccountEventCopyWith(
      OnlineAccountEvent _, $Res Function(OnlineAccountEvent) __);
}

/// Adds pattern-matching-related methods to [OnlineAccountEvent].
extension OnlineAccountEventPatterns on OnlineAccountEvent {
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
    TResult Function(OnlineAccountFailed value)? failed,
    TResult Function(OnlineAccountConfirmationSent value)? confirmationSent,
    TResult Function(OnlineAccountPasswordResetSent value)? passwordResetSent,
    TResult Function(OnlineAccountPasswordChanged value)? passwordChanged,
    TResult Function(OnlineAccountSignedIn value)? signedIn,
    TResult Function(OnlineAccountSignedOut value)? signedOut,
    TResult Function(OnlineAccountDeleted value)? deleted,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case OnlineAccountFailed() when failed != null:
        return failed(_that);
      case OnlineAccountConfirmationSent() when confirmationSent != null:
        return confirmationSent(_that);
      case OnlineAccountPasswordResetSent() when passwordResetSent != null:
        return passwordResetSent(_that);
      case OnlineAccountPasswordChanged() when passwordChanged != null:
        return passwordChanged(_that);
      case OnlineAccountSignedIn() when signedIn != null:
        return signedIn(_that);
      case OnlineAccountSignedOut() when signedOut != null:
        return signedOut(_that);
      case OnlineAccountDeleted() when deleted != null:
        return deleted(_that);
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
    required TResult Function(OnlineAccountFailed value) failed,
    required TResult Function(OnlineAccountConfirmationSent value)
        confirmationSent,
    required TResult Function(OnlineAccountPasswordResetSent value)
        passwordResetSent,
    required TResult Function(OnlineAccountPasswordChanged value)
        passwordChanged,
    required TResult Function(OnlineAccountSignedIn value) signedIn,
    required TResult Function(OnlineAccountSignedOut value) signedOut,
    required TResult Function(OnlineAccountDeleted value) deleted,
  }) {
    final _that = this;
    switch (_that) {
      case OnlineAccountFailed():
        return failed(_that);
      case OnlineAccountConfirmationSent():
        return confirmationSent(_that);
      case OnlineAccountPasswordResetSent():
        return passwordResetSent(_that);
      case OnlineAccountPasswordChanged():
        return passwordChanged(_that);
      case OnlineAccountSignedIn():
        return signedIn(_that);
      case OnlineAccountSignedOut():
        return signedOut(_that);
      case OnlineAccountDeleted():
        return deleted(_that);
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
    TResult? Function(OnlineAccountFailed value)? failed,
    TResult? Function(OnlineAccountConfirmationSent value)? confirmationSent,
    TResult? Function(OnlineAccountPasswordResetSent value)? passwordResetSent,
    TResult? Function(OnlineAccountPasswordChanged value)? passwordChanged,
    TResult? Function(OnlineAccountSignedIn value)? signedIn,
    TResult? Function(OnlineAccountSignedOut value)? signedOut,
    TResult? Function(OnlineAccountDeleted value)? deleted,
  }) {
    final _that = this;
    switch (_that) {
      case OnlineAccountFailed() when failed != null:
        return failed(_that);
      case OnlineAccountConfirmationSent() when confirmationSent != null:
        return confirmationSent(_that);
      case OnlineAccountPasswordResetSent() when passwordResetSent != null:
        return passwordResetSent(_that);
      case OnlineAccountPasswordChanged() when passwordChanged != null:
        return passwordChanged(_that);
      case OnlineAccountSignedIn() when signedIn != null:
        return signedIn(_that);
      case OnlineAccountSignedOut() when signedOut != null:
        return signedOut(_that);
      case OnlineAccountDeleted() when deleted != null:
        return deleted(_that);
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
    TResult Function(AccountError error)? failed,
    TResult Function(String email)? confirmationSent,
    TResult Function(String email)? passwordResetSent,
    TResult Function()? passwordChanged,
    TResult Function()? signedIn,
    TResult Function()? signedOut,
    TResult Function()? deleted,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case OnlineAccountFailed() when failed != null:
        return failed(_that.error);
      case OnlineAccountConfirmationSent() when confirmationSent != null:
        return confirmationSent(_that.email);
      case OnlineAccountPasswordResetSent() when passwordResetSent != null:
        return passwordResetSent(_that.email);
      case OnlineAccountPasswordChanged() when passwordChanged != null:
        return passwordChanged();
      case OnlineAccountSignedIn() when signedIn != null:
        return signedIn();
      case OnlineAccountSignedOut() when signedOut != null:
        return signedOut();
      case OnlineAccountDeleted() when deleted != null:
        return deleted();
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
    required TResult Function(AccountError error) failed,
    required TResult Function(String email) confirmationSent,
    required TResult Function(String email) passwordResetSent,
    required TResult Function() passwordChanged,
    required TResult Function() signedIn,
    required TResult Function() signedOut,
    required TResult Function() deleted,
  }) {
    final _that = this;
    switch (_that) {
      case OnlineAccountFailed():
        return failed(_that.error);
      case OnlineAccountConfirmationSent():
        return confirmationSent(_that.email);
      case OnlineAccountPasswordResetSent():
        return passwordResetSent(_that.email);
      case OnlineAccountPasswordChanged():
        return passwordChanged();
      case OnlineAccountSignedIn():
        return signedIn();
      case OnlineAccountSignedOut():
        return signedOut();
      case OnlineAccountDeleted():
        return deleted();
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
    TResult? Function(AccountError error)? failed,
    TResult? Function(String email)? confirmationSent,
    TResult? Function(String email)? passwordResetSent,
    TResult? Function()? passwordChanged,
    TResult? Function()? signedIn,
    TResult? Function()? signedOut,
    TResult? Function()? deleted,
  }) {
    final _that = this;
    switch (_that) {
      case OnlineAccountFailed() when failed != null:
        return failed(_that.error);
      case OnlineAccountConfirmationSent() when confirmationSent != null:
        return confirmationSent(_that.email);
      case OnlineAccountPasswordResetSent() when passwordResetSent != null:
        return passwordResetSent(_that.email);
      case OnlineAccountPasswordChanged() when passwordChanged != null:
        return passwordChanged();
      case OnlineAccountSignedIn() when signedIn != null:
        return signedIn();
      case OnlineAccountSignedOut() when signedOut != null:
        return signedOut();
      case OnlineAccountDeleted() when deleted != null:
        return deleted();
      case _:
        return null;
    }
  }
}

/// @nodoc

class OnlineAccountFailed implements OnlineAccountEvent {
  const OnlineAccountFailed(this.error);

  final AccountError error;

  /// Create a copy of OnlineAccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OnlineAccountFailedCopyWith<OnlineAccountFailed> get copyWith =>
      _$OnlineAccountFailedCopyWithImpl<OnlineAccountFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OnlineAccountFailed &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'OnlineAccountEvent.failed(error: $error)';
  }
}

/// @nodoc
abstract mixin class $OnlineAccountFailedCopyWith<$Res>
    implements $OnlineAccountEventCopyWith<$Res> {
  factory $OnlineAccountFailedCopyWith(
          OnlineAccountFailed value, $Res Function(OnlineAccountFailed) _then) =
      _$OnlineAccountFailedCopyWithImpl;
  @useResult
  $Res call({AccountError error});
}

/// @nodoc
class _$OnlineAccountFailedCopyWithImpl<$Res>
    implements $OnlineAccountFailedCopyWith<$Res> {
  _$OnlineAccountFailedCopyWithImpl(this._self, this._then);

  final OnlineAccountFailed _self;
  final $Res Function(OnlineAccountFailed) _then;

  /// Create a copy of OnlineAccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(OnlineAccountFailed(
      null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as AccountError,
    ));
  }
}

/// @nodoc

class OnlineAccountConfirmationSent implements OnlineAccountEvent {
  const OnlineAccountConfirmationSent(this.email);

  final String email;

  /// Create a copy of OnlineAccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OnlineAccountConfirmationSentCopyWith<OnlineAccountConfirmationSent>
      get copyWith => _$OnlineAccountConfirmationSentCopyWithImpl<
          OnlineAccountConfirmationSent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OnlineAccountConfirmationSent &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'OnlineAccountEvent.confirmationSent(email: $email)';
  }
}

/// @nodoc
abstract mixin class $OnlineAccountConfirmationSentCopyWith<$Res>
    implements $OnlineAccountEventCopyWith<$Res> {
  factory $OnlineAccountConfirmationSentCopyWith(
          OnlineAccountConfirmationSent value,
          $Res Function(OnlineAccountConfirmationSent) _then) =
      _$OnlineAccountConfirmationSentCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$OnlineAccountConfirmationSentCopyWithImpl<$Res>
    implements $OnlineAccountConfirmationSentCopyWith<$Res> {
  _$OnlineAccountConfirmationSentCopyWithImpl(this._self, this._then);

  final OnlineAccountConfirmationSent _self;
  final $Res Function(OnlineAccountConfirmationSent) _then;

  /// Create a copy of OnlineAccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(OnlineAccountConfirmationSent(
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class OnlineAccountPasswordResetSent implements OnlineAccountEvent {
  const OnlineAccountPasswordResetSent(this.email);

  final String email;

  /// Create a copy of OnlineAccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OnlineAccountPasswordResetSentCopyWith<OnlineAccountPasswordResetSent>
      get copyWith => _$OnlineAccountPasswordResetSentCopyWithImpl<
          OnlineAccountPasswordResetSent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OnlineAccountPasswordResetSent &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'OnlineAccountEvent.passwordResetSent(email: $email)';
  }
}

/// @nodoc
abstract mixin class $OnlineAccountPasswordResetSentCopyWith<$Res>
    implements $OnlineAccountEventCopyWith<$Res> {
  factory $OnlineAccountPasswordResetSentCopyWith(
          OnlineAccountPasswordResetSent value,
          $Res Function(OnlineAccountPasswordResetSent) _then) =
      _$OnlineAccountPasswordResetSentCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$OnlineAccountPasswordResetSentCopyWithImpl<$Res>
    implements $OnlineAccountPasswordResetSentCopyWith<$Res> {
  _$OnlineAccountPasswordResetSentCopyWithImpl(this._self, this._then);

  final OnlineAccountPasswordResetSent _self;
  final $Res Function(OnlineAccountPasswordResetSent) _then;

  /// Create a copy of OnlineAccountEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(OnlineAccountPasswordResetSent(
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class OnlineAccountPasswordChanged implements OnlineAccountEvent {
  const OnlineAccountPasswordChanged();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OnlineAccountPasswordChanged);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OnlineAccountEvent.passwordChanged()';
  }
}

/// @nodoc

class OnlineAccountSignedIn implements OnlineAccountEvent {
  const OnlineAccountSignedIn();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OnlineAccountSignedIn);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OnlineAccountEvent.signedIn()';
  }
}

/// @nodoc

class OnlineAccountSignedOut implements OnlineAccountEvent {
  const OnlineAccountSignedOut();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OnlineAccountSignedOut);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OnlineAccountEvent.signedOut()';
  }
}

/// @nodoc

class OnlineAccountDeleted implements OnlineAccountEvent {
  const OnlineAccountDeleted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OnlineAccountDeleted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OnlineAccountEvent.deleted()';
  }
}

// dart format on
