// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_gate_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountGateState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountGateState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountGateState()';
  }
}

/// @nodoc
class $AccountGateStateCopyWith<$Res> {
  $AccountGateStateCopyWith(
      AccountGateState _, $Res Function(AccountGateState) __);
}

/// Adds pattern-matching-related methods to [AccountGateState].
extension AccountGateStatePatterns on AccountGateState {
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
    TResult Function(AccountGateOpen value)? open,
    TResult Function(AccountGateWelcome value)? welcome,
    TResult Function(AccountGateLinking value)? linking,
    TResult Function(AccountGateForeignData value)? foreignData,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AccountGateOpen() when open != null:
        return open(_that);
      case AccountGateWelcome() when welcome != null:
        return welcome(_that);
      case AccountGateLinking() when linking != null:
        return linking(_that);
      case AccountGateForeignData() when foreignData != null:
        return foreignData(_that);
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
    required TResult Function(AccountGateOpen value) open,
    required TResult Function(AccountGateWelcome value) welcome,
    required TResult Function(AccountGateLinking value) linking,
    required TResult Function(AccountGateForeignData value) foreignData,
  }) {
    final _that = this;
    switch (_that) {
      case AccountGateOpen():
        return open(_that);
      case AccountGateWelcome():
        return welcome(_that);
      case AccountGateLinking():
        return linking(_that);
      case AccountGateForeignData():
        return foreignData(_that);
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
    TResult? Function(AccountGateOpen value)? open,
    TResult? Function(AccountGateWelcome value)? welcome,
    TResult? Function(AccountGateLinking value)? linking,
    TResult? Function(AccountGateForeignData value)? foreignData,
  }) {
    final _that = this;
    switch (_that) {
      case AccountGateOpen() when open != null:
        return open(_that);
      case AccountGateWelcome() when welcome != null:
        return welcome(_that);
      case AccountGateLinking() when linking != null:
        return linking(_that);
      case AccountGateForeignData() when foreignData != null:
        return foreignData(_that);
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
    TResult Function(bool demo, int? daysLeft)? open,
    TResult Function()? welcome,
    TResult Function(String userId)? linking,
    TResult Function()? foreignData,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AccountGateOpen() when open != null:
        return open(_that.demo, _that.daysLeft);
      case AccountGateWelcome() when welcome != null:
        return welcome();
      case AccountGateLinking() when linking != null:
        return linking(_that.userId);
      case AccountGateForeignData() when foreignData != null:
        return foreignData();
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
    required TResult Function(bool demo, int? daysLeft) open,
    required TResult Function() welcome,
    required TResult Function(String userId) linking,
    required TResult Function() foreignData,
  }) {
    final _that = this;
    switch (_that) {
      case AccountGateOpen():
        return open(_that.demo, _that.daysLeft);
      case AccountGateWelcome():
        return welcome();
      case AccountGateLinking():
        return linking(_that.userId);
      case AccountGateForeignData():
        return foreignData();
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
    TResult? Function(bool demo, int? daysLeft)? open,
    TResult? Function()? welcome,
    TResult? Function(String userId)? linking,
    TResult? Function()? foreignData,
  }) {
    final _that = this;
    switch (_that) {
      case AccountGateOpen() when open != null:
        return open(_that.demo, _that.daysLeft);
      case AccountGateWelcome() when welcome != null:
        return welcome();
      case AccountGateLinking() when linking != null:
        return linking(_that.userId);
      case AccountGateForeignData() when foreignData != null:
        return foreignData();
      case _:
        return null;
    }
  }
}

/// @nodoc

class AccountGateOpen implements AccountGateState {
  const AccountGateOpen({this.demo = false, this.daysLeft});

  @JsonKey()
  final bool demo;
  final int? daysLeft;

  /// Create a copy of AccountGateState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountGateOpenCopyWith<AccountGateOpen> get copyWith =>
      _$AccountGateOpenCopyWithImpl<AccountGateOpen>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountGateOpen &&
            (identical(other.demo, demo) || other.demo == demo) &&
            (identical(other.daysLeft, daysLeft) ||
                other.daysLeft == daysLeft));
  }

  @override
  int get hashCode => Object.hash(runtimeType, demo, daysLeft);

  @override
  String toString() {
    return 'AccountGateState.open(demo: $demo, daysLeft: $daysLeft)';
  }
}

/// @nodoc
abstract mixin class $AccountGateOpenCopyWith<$Res>
    implements $AccountGateStateCopyWith<$Res> {
  factory $AccountGateOpenCopyWith(
          AccountGateOpen value, $Res Function(AccountGateOpen) _then) =
      _$AccountGateOpenCopyWithImpl;
  @useResult
  $Res call({bool demo, int? daysLeft});
}

/// @nodoc
class _$AccountGateOpenCopyWithImpl<$Res>
    implements $AccountGateOpenCopyWith<$Res> {
  _$AccountGateOpenCopyWithImpl(this._self, this._then);

  final AccountGateOpen _self;
  final $Res Function(AccountGateOpen) _then;

  /// Create a copy of AccountGateState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? demo = null,
    Object? daysLeft = freezed,
  }) {
    return _then(AccountGateOpen(
      demo: null == demo
          ? _self.demo
          : demo // ignore: cast_nullable_to_non_nullable
              as bool,
      daysLeft: freezed == daysLeft
          ? _self.daysLeft
          : daysLeft // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class AccountGateWelcome implements AccountGateState {
  const AccountGateWelcome();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountGateWelcome);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountGateState.welcome()';
  }
}

/// @nodoc

class AccountGateLinking implements AccountGateState {
  const AccountGateLinking(this.userId);

  final String userId;

  /// Create a copy of AccountGateState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountGateLinkingCopyWith<AccountGateLinking> get copyWith =>
      _$AccountGateLinkingCopyWithImpl<AccountGateLinking>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountGateLinking &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId);

  @override
  String toString() {
    return 'AccountGateState.linking(userId: $userId)';
  }
}

/// @nodoc
abstract mixin class $AccountGateLinkingCopyWith<$Res>
    implements $AccountGateStateCopyWith<$Res> {
  factory $AccountGateLinkingCopyWith(
          AccountGateLinking value, $Res Function(AccountGateLinking) _then) =
      _$AccountGateLinkingCopyWithImpl;
  @useResult
  $Res call({String userId});
}

/// @nodoc
class _$AccountGateLinkingCopyWithImpl<$Res>
    implements $AccountGateLinkingCopyWith<$Res> {
  _$AccountGateLinkingCopyWithImpl(this._self, this._then);

  final AccountGateLinking _self;
  final $Res Function(AccountGateLinking) _then;

  /// Create a copy of AccountGateState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
  }) {
    return _then(AccountGateLinking(
      null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class AccountGateForeignData implements AccountGateState {
  const AccountGateForeignData();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountGateForeignData);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AccountGateState.foreignData()';
  }
}

// dart format on
