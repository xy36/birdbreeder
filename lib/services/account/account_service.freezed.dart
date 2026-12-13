// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountUser {
  String get id;
  String get email;
  bool get emailConfirmed;

  /// Create a copy of AccountUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountUserCopyWith<AccountUser> get copyWith =>
      _$AccountUserCopyWithImpl<AccountUser>(this as AccountUser, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountUser &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.emailConfirmed, emailConfirmed) ||
                other.emailConfirmed == emailConfirmed));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, email, emailConfirmed);

  @override
  String toString() {
    return 'AccountUser(id: $id, email: $email, emailConfirmed: $emailConfirmed)';
  }
}

/// @nodoc
abstract mixin class $AccountUserCopyWith<$Res> {
  factory $AccountUserCopyWith(
          AccountUser value, $Res Function(AccountUser) _then) =
      _$AccountUserCopyWithImpl;
  @useResult
  $Res call({String id, String email, bool emailConfirmed});
}

/// @nodoc
class _$AccountUserCopyWithImpl<$Res> implements $AccountUserCopyWith<$Res> {
  _$AccountUserCopyWithImpl(this._self, this._then);

  final AccountUser _self;
  final $Res Function(AccountUser) _then;

  /// Create a copy of AccountUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? emailConfirmed = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      emailConfirmed: null == emailConfirmed
          ? _self.emailConfirmed
          : emailConfirmed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [AccountUser].
extension AccountUserPatterns on AccountUser {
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
    TResult Function(_AccountUser value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccountUser() when $default != null:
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
    TResult Function(_AccountUser value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountUser():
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
    TResult? Function(_AccountUser value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountUser() when $default != null:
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
    TResult Function(String id, String email, bool emailConfirmed)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccountUser() when $default != null:
        return $default(_that.id, _that.email, _that.emailConfirmed);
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
    TResult Function(String id, String email, bool emailConfirmed) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountUser():
        return $default(_that.id, _that.email, _that.emailConfirmed);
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
    TResult? Function(String id, String email, bool emailConfirmed)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccountUser() when $default != null:
        return $default(_that.id, _that.email, _that.emailConfirmed);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AccountUser implements AccountUser {
  const _AccountUser(
      {required this.id, required this.email, required this.emailConfirmed});

  @override
  final String id;
  @override
  final String email;
  @override
  final bool emailConfirmed;

  /// Create a copy of AccountUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AccountUserCopyWith<_AccountUser> get copyWith =>
      __$AccountUserCopyWithImpl<_AccountUser>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AccountUser &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.emailConfirmed, emailConfirmed) ||
                other.emailConfirmed == emailConfirmed));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, email, emailConfirmed);

  @override
  String toString() {
    return 'AccountUser(id: $id, email: $email, emailConfirmed: $emailConfirmed)';
  }
}

/// @nodoc
abstract mixin class _$AccountUserCopyWith<$Res>
    implements $AccountUserCopyWith<$Res> {
  factory _$AccountUserCopyWith(
          _AccountUser value, $Res Function(_AccountUser) _then) =
      __$AccountUserCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String email, bool emailConfirmed});
}

/// @nodoc
class __$AccountUserCopyWithImpl<$Res> implements _$AccountUserCopyWith<$Res> {
  __$AccountUserCopyWithImpl(this._self, this._then);

  final _AccountUser _self;
  final $Res Function(_AccountUser) _then;

  /// Create a copy of AccountUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? emailConfirmed = null,
  }) {
    return _then(_AccountUser(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      emailConfirmed: null == emailConfirmed
          ? _self.emailConfirmed
          : emailConfirmed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
