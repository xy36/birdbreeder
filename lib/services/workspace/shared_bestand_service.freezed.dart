// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_bestand_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BestandSummary {
  String get id;
  bool get isOwner;
  String? get ownerName;
  int get memberCount;

  /// Create a copy of BestandSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BestandSummaryCopyWith<BestandSummary> get copyWith =>
      _$BestandSummaryCopyWithImpl<BestandSummary>(
          this as BestandSummary, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BestandSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner) &&
            (identical(other.ownerName, ownerName) ||
                other.ownerName == ownerName) &&
            (identical(other.memberCount, memberCount) ||
                other.memberCount == memberCount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, isOwner, ownerName, memberCount);

  @override
  String toString() {
    return 'BestandSummary(id: $id, isOwner: $isOwner, ownerName: $ownerName, memberCount: $memberCount)';
  }
}

/// @nodoc
abstract mixin class $BestandSummaryCopyWith<$Res> {
  factory $BestandSummaryCopyWith(
          BestandSummary value, $Res Function(BestandSummary) _then) =
      _$BestandSummaryCopyWithImpl;
  @useResult
  $Res call({String id, bool isOwner, String? ownerName, int memberCount});
}

/// @nodoc
class _$BestandSummaryCopyWithImpl<$Res>
    implements $BestandSummaryCopyWith<$Res> {
  _$BestandSummaryCopyWithImpl(this._self, this._then);

  final BestandSummary _self;
  final $Res Function(BestandSummary) _then;

  /// Create a copy of BestandSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? isOwner = null,
    Object? ownerName = freezed,
    Object? memberCount = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      isOwner: null == isOwner
          ? _self.isOwner
          : isOwner // ignore: cast_nullable_to_non_nullable
              as bool,
      ownerName: freezed == ownerName
          ? _self.ownerName
          : ownerName // ignore: cast_nullable_to_non_nullable
              as String?,
      memberCount: null == memberCount
          ? _self.memberCount
          : memberCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [BestandSummary].
extension BestandSummaryPatterns on BestandSummary {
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
    TResult Function(_BestandSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BestandSummary() when $default != null:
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
    TResult Function(_BestandSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BestandSummary():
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
    TResult? Function(_BestandSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BestandSummary() when $default != null:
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
            String id, bool isOwner, String? ownerName, int memberCount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BestandSummary() when $default != null:
        return $default(
            _that.id, _that.isOwner, _that.ownerName, _that.memberCount);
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
            String id, bool isOwner, String? ownerName, int memberCount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BestandSummary():
        return $default(
            _that.id, _that.isOwner, _that.ownerName, _that.memberCount);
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
            String id, bool isOwner, String? ownerName, int memberCount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BestandSummary() when $default != null:
        return $default(
            _that.id, _that.isOwner, _that.ownerName, _that.memberCount);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BestandSummary implements BestandSummary {
  const _BestandSummary(
      {required this.id,
      required this.isOwner,
      this.ownerName,
      this.memberCount = 1});

  @override
  final String id;
  @override
  final bool isOwner;
  @override
  final String? ownerName;
  @override
  @JsonKey()
  final int memberCount;

  /// Create a copy of BestandSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BestandSummaryCopyWith<_BestandSummary> get copyWith =>
      __$BestandSummaryCopyWithImpl<_BestandSummary>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BestandSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner) &&
            (identical(other.ownerName, ownerName) ||
                other.ownerName == ownerName) &&
            (identical(other.memberCount, memberCount) ||
                other.memberCount == memberCount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, isOwner, ownerName, memberCount);

  @override
  String toString() {
    return 'BestandSummary(id: $id, isOwner: $isOwner, ownerName: $ownerName, memberCount: $memberCount)';
  }
}

/// @nodoc
abstract mixin class _$BestandSummaryCopyWith<$Res>
    implements $BestandSummaryCopyWith<$Res> {
  factory _$BestandSummaryCopyWith(
          _BestandSummary value, $Res Function(_BestandSummary) _then) =
      __$BestandSummaryCopyWithImpl;
  @override
  @useResult
  $Res call({String id, bool isOwner, String? ownerName, int memberCount});
}

/// @nodoc
class __$BestandSummaryCopyWithImpl<$Res>
    implements _$BestandSummaryCopyWith<$Res> {
  __$BestandSummaryCopyWithImpl(this._self, this._then);

  final _BestandSummary _self;
  final $Res Function(_BestandSummary) _then;

  /// Create a copy of BestandSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? isOwner = null,
    Object? ownerName = freezed,
    Object? memberCount = null,
  }) {
    return _then(_BestandSummary(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      isOwner: null == isOwner
          ? _self.isOwner
          : isOwner // ignore: cast_nullable_to_non_nullable
              as bool,
      ownerName: freezed == ownerName
          ? _self.ownerName
          : ownerName // ignore: cast_nullable_to_non_nullable
              as String?,
      memberCount: null == memberCount
          ? _self.memberCount
          : memberCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$BestandMember {
  String get userId;
  bool get isOwner;
  bool get isMe;
  String? get name;
  String? get breederNumber;

  /// Create a copy of BestandMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BestandMemberCopyWith<BestandMember> get copyWith =>
      _$BestandMemberCopyWithImpl<BestandMember>(
          this as BestandMember, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BestandMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner) &&
            (identical(other.isMe, isMe) || other.isMe == isMe) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.breederNumber, breederNumber) ||
                other.breederNumber == breederNumber));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, isOwner, isMe, name, breederNumber);

  @override
  String toString() {
    return 'BestandMember(userId: $userId, isOwner: $isOwner, isMe: $isMe, name: $name, breederNumber: $breederNumber)';
  }
}

/// @nodoc
abstract mixin class $BestandMemberCopyWith<$Res> {
  factory $BestandMemberCopyWith(
          BestandMember value, $Res Function(BestandMember) _then) =
      _$BestandMemberCopyWithImpl;
  @useResult
  $Res call(
      {String userId,
      bool isOwner,
      bool isMe,
      String? name,
      String? breederNumber});
}

/// @nodoc
class _$BestandMemberCopyWithImpl<$Res>
    implements $BestandMemberCopyWith<$Res> {
  _$BestandMemberCopyWithImpl(this._self, this._then);

  final BestandMember _self;
  final $Res Function(BestandMember) _then;

  /// Create a copy of BestandMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? isOwner = null,
    Object? isMe = null,
    Object? name = freezed,
    Object? breederNumber = freezed,
  }) {
    return _then(_self.copyWith(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      isOwner: null == isOwner
          ? _self.isOwner
          : isOwner // ignore: cast_nullable_to_non_nullable
              as bool,
      isMe: null == isMe
          ? _self.isMe
          : isMe // ignore: cast_nullable_to_non_nullable
              as bool,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      breederNumber: freezed == breederNumber
          ? _self.breederNumber
          : breederNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [BestandMember].
extension BestandMemberPatterns on BestandMember {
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
    TResult Function(_BestandMember value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BestandMember() when $default != null:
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
    TResult Function(_BestandMember value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BestandMember():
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
    TResult? Function(_BestandMember value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BestandMember() when $default != null:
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
    TResult Function(String userId, bool isOwner, bool isMe, String? name,
            String? breederNumber)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BestandMember() when $default != null:
        return $default(_that.userId, _that.isOwner, _that.isMe, _that.name,
            _that.breederNumber);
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
    TResult Function(String userId, bool isOwner, bool isMe, String? name,
            String? breederNumber)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BestandMember():
        return $default(_that.userId, _that.isOwner, _that.isMe, _that.name,
            _that.breederNumber);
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
    TResult? Function(String userId, bool isOwner, bool isMe, String? name,
            String? breederNumber)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BestandMember() when $default != null:
        return $default(_that.userId, _that.isOwner, _that.isMe, _that.name,
            _that.breederNumber);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BestandMember implements BestandMember {
  const _BestandMember(
      {required this.userId,
      required this.isOwner,
      required this.isMe,
      this.name,
      this.breederNumber});

  @override
  final String userId;
  @override
  final bool isOwner;
  @override
  final bool isMe;
  @override
  final String? name;
  @override
  final String? breederNumber;

  /// Create a copy of BestandMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BestandMemberCopyWith<_BestandMember> get copyWith =>
      __$BestandMemberCopyWithImpl<_BestandMember>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BestandMember &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner) &&
            (identical(other.isMe, isMe) || other.isMe == isMe) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.breederNumber, breederNumber) ||
                other.breederNumber == breederNumber));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, isOwner, isMe, name, breederNumber);

  @override
  String toString() {
    return 'BestandMember(userId: $userId, isOwner: $isOwner, isMe: $isMe, name: $name, breederNumber: $breederNumber)';
  }
}

/// @nodoc
abstract mixin class _$BestandMemberCopyWith<$Res>
    implements $BestandMemberCopyWith<$Res> {
  factory _$BestandMemberCopyWith(
          _BestandMember value, $Res Function(_BestandMember) _then) =
      __$BestandMemberCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userId,
      bool isOwner,
      bool isMe,
      String? name,
      String? breederNumber});
}

/// @nodoc
class __$BestandMemberCopyWithImpl<$Res>
    implements _$BestandMemberCopyWith<$Res> {
  __$BestandMemberCopyWithImpl(this._self, this._then);

  final _BestandMember _self;
  final $Res Function(_BestandMember) _then;

  /// Create a copy of BestandMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? isOwner = null,
    Object? isMe = null,
    Object? name = freezed,
    Object? breederNumber = freezed,
  }) {
    return _then(_BestandMember(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      isOwner: null == isOwner
          ? _self.isOwner
          : isOwner // ignore: cast_nullable_to_non_nullable
              as bool,
      isMe: null == isMe
          ? _self.isMe
          : isMe // ignore: cast_nullable_to_non_nullable
              as bool,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      breederNumber: freezed == breederNumber
          ? _self.breederNumber
          : breederNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
