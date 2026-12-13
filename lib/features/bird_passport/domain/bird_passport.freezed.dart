// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bird_passport.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PassportOptions {
  /// Hatch, fledge, birth and death dates.
  bool get lifecycle;

  /// The day the egg was laid.
  bool get brood;
  bool get health;
  bool get images;

  /// The seller's notes, which are often private.
  bool get notes;

  /// Generations of ancestors, from 0 (none) to 5.
  int get generations;
  AncestorDetail get ancestorDetail;

  /// Create a copy of PassportOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportOptionsCopyWith<PassportOptions> get copyWith =>
      _$PassportOptionsCopyWithImpl<PassportOptions>(
          this as PassportOptions, _$identity);

  /// Serializes this PassportOptions to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportOptions &&
            (identical(other.lifecycle, lifecycle) ||
                other.lifecycle == lifecycle) &&
            (identical(other.brood, brood) || other.brood == brood) &&
            (identical(other.health, health) || other.health == health) &&
            (identical(other.images, images) || other.images == images) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.generations, generations) ||
                other.generations == generations) &&
            (identical(other.ancestorDetail, ancestorDetail) ||
                other.ancestorDetail == ancestorDetail));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lifecycle, brood, health, images,
      notes, generations, ancestorDetail);

  @override
  String toString() {
    return 'PassportOptions(lifecycle: $lifecycle, brood: $brood, health: $health, images: $images, notes: $notes, generations: $generations, ancestorDetail: $ancestorDetail)';
  }
}

/// @nodoc
abstract mixin class $PassportOptionsCopyWith<$Res> {
  factory $PassportOptionsCopyWith(
          PassportOptions value, $Res Function(PassportOptions) _then) =
      _$PassportOptionsCopyWithImpl;
  @useResult
  $Res call(
      {bool lifecycle,
      bool brood,
      bool health,
      bool images,
      bool notes,
      int generations,
      AncestorDetail ancestorDetail});
}

/// @nodoc
class _$PassportOptionsCopyWithImpl<$Res>
    implements $PassportOptionsCopyWith<$Res> {
  _$PassportOptionsCopyWithImpl(this._self, this._then);

  final PassportOptions _self;
  final $Res Function(PassportOptions) _then;

  /// Create a copy of PassportOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lifecycle = null,
    Object? brood = null,
    Object? health = null,
    Object? images = null,
    Object? notes = null,
    Object? generations = null,
    Object? ancestorDetail = null,
  }) {
    return _then(_self.copyWith(
      lifecycle: null == lifecycle
          ? _self.lifecycle
          : lifecycle // ignore: cast_nullable_to_non_nullable
              as bool,
      brood: null == brood
          ? _self.brood
          : brood // ignore: cast_nullable_to_non_nullable
              as bool,
      health: null == health
          ? _self.health
          : health // ignore: cast_nullable_to_non_nullable
              as bool,
      images: null == images
          ? _self.images
          : images // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: null == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as bool,
      generations: null == generations
          ? _self.generations
          : generations // ignore: cast_nullable_to_non_nullable
              as int,
      ancestorDetail: null == ancestorDetail
          ? _self.ancestorDetail
          : ancestorDetail // ignore: cast_nullable_to_non_nullable
              as AncestorDetail,
    ));
  }
}

/// Adds pattern-matching-related methods to [PassportOptions].
extension PassportOptionsPatterns on PassportOptions {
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
    TResult Function(_PassportOptions value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportOptions() when $default != null:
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
    TResult Function(_PassportOptions value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportOptions():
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
    TResult? Function(_PassportOptions value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportOptions() when $default != null:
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
    TResult Function(bool lifecycle, bool brood, bool health, bool images,
            bool notes, int generations, AncestorDetail ancestorDetail)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportOptions() when $default != null:
        return $default(_that.lifecycle, _that.brood, _that.health,
            _that.images, _that.notes, _that.generations, _that.ancestorDetail);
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
    TResult Function(bool lifecycle, bool brood, bool health, bool images,
            bool notes, int generations, AncestorDetail ancestorDetail)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportOptions():
        return $default(_that.lifecycle, _that.brood, _that.health,
            _that.images, _that.notes, _that.generations, _that.ancestorDetail);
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
    TResult? Function(bool lifecycle, bool brood, bool health, bool images,
            bool notes, int generations, AncestorDetail ancestorDetail)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportOptions() when $default != null:
        return $default(_that.lifecycle, _that.brood, _that.health,
            _that.images, _that.notes, _that.generations, _that.ancestorDetail);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PassportOptions implements PassportOptions {
  const _PassportOptions(
      {this.lifecycle = true,
      this.brood = true,
      this.health = true,
      this.images = true,
      this.notes = false,
      this.generations = 3,
      this.ancestorDetail = AncestorDetail.basic});
  factory _PassportOptions.fromJson(Map<String, dynamic> json) =>
      _$PassportOptionsFromJson(json);

  /// Hatch, fledge, birth and death dates.
  @override
  @JsonKey()
  final bool lifecycle;

  /// The day the egg was laid.
  @override
  @JsonKey()
  final bool brood;
  @override
  @JsonKey()
  final bool health;
  @override
  @JsonKey()
  final bool images;

  /// The seller's notes, which are often private.
  @override
  @JsonKey()
  final bool notes;

  /// Generations of ancestors, from 0 (none) to 5.
  @override
  @JsonKey()
  final int generations;
  @override
  @JsonKey()
  final AncestorDetail ancestorDetail;

  /// Create a copy of PassportOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PassportOptionsCopyWith<_PassportOptions> get copyWith =>
      __$PassportOptionsCopyWithImpl<_PassportOptions>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PassportOptionsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PassportOptions &&
            (identical(other.lifecycle, lifecycle) ||
                other.lifecycle == lifecycle) &&
            (identical(other.brood, brood) || other.brood == brood) &&
            (identical(other.health, health) || other.health == health) &&
            (identical(other.images, images) || other.images == images) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.generations, generations) ||
                other.generations == generations) &&
            (identical(other.ancestorDetail, ancestorDetail) ||
                other.ancestorDetail == ancestorDetail));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lifecycle, brood, health, images,
      notes, generations, ancestorDetail);

  @override
  String toString() {
    return 'PassportOptions(lifecycle: $lifecycle, brood: $brood, health: $health, images: $images, notes: $notes, generations: $generations, ancestorDetail: $ancestorDetail)';
  }
}

/// @nodoc
abstract mixin class _$PassportOptionsCopyWith<$Res>
    implements $PassportOptionsCopyWith<$Res> {
  factory _$PassportOptionsCopyWith(
          _PassportOptions value, $Res Function(_PassportOptions) _then) =
      __$PassportOptionsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool lifecycle,
      bool brood,
      bool health,
      bool images,
      bool notes,
      int generations,
      AncestorDetail ancestorDetail});
}

/// @nodoc
class __$PassportOptionsCopyWithImpl<$Res>
    implements _$PassportOptionsCopyWith<$Res> {
  __$PassportOptionsCopyWithImpl(this._self, this._then);

  final _PassportOptions _self;
  final $Res Function(_PassportOptions) _then;

  /// Create a copy of PassportOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lifecycle = null,
    Object? brood = null,
    Object? health = null,
    Object? images = null,
    Object? notes = null,
    Object? generations = null,
    Object? ancestorDetail = null,
  }) {
    return _then(_PassportOptions(
      lifecycle: null == lifecycle
          ? _self.lifecycle
          : lifecycle // ignore: cast_nullable_to_non_nullable
              as bool,
      brood: null == brood
          ? _self.brood
          : brood // ignore: cast_nullable_to_non_nullable
              as bool,
      health: null == health
          ? _self.health
          : health // ignore: cast_nullable_to_non_nullable
              as bool,
      images: null == images
          ? _self.images
          : images // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: null == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as bool,
      generations: null == generations
          ? _self.generations
          : generations // ignore: cast_nullable_to_non_nullable
              as int,
      ancestorDetail: null == ancestorDetail
          ? _self.ancestorDetail
          : ancestorDetail // ignore: cast_nullable_to_non_nullable
              as AncestorDetail,
    ));
  }
}

/// @nodoc
mixin _$PassportSeller {
  String get name;
  String? get breederNumber;

  /// Create a copy of PassportSeller
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportSellerCopyWith<PassportSeller> get copyWith =>
      _$PassportSellerCopyWithImpl<PassportSeller>(
          this as PassportSeller, _$identity);

  /// Serializes this PassportSeller to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportSeller &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.breederNumber, breederNumber) ||
                other.breederNumber == breederNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, breederNumber);

  @override
  String toString() {
    return 'PassportSeller(name: $name, breederNumber: $breederNumber)';
  }
}

/// @nodoc
abstract mixin class $PassportSellerCopyWith<$Res> {
  factory $PassportSellerCopyWith(
          PassportSeller value, $Res Function(PassportSeller) _then) =
      _$PassportSellerCopyWithImpl;
  @useResult
  $Res call({String name, String? breederNumber});
}

/// @nodoc
class _$PassportSellerCopyWithImpl<$Res>
    implements $PassportSellerCopyWith<$Res> {
  _$PassportSellerCopyWithImpl(this._self, this._then);

  final PassportSeller _self;
  final $Res Function(PassportSeller) _then;

  /// Create a copy of PassportSeller
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? breederNumber = freezed,
  }) {
    return _then(_self.copyWith(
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

/// Adds pattern-matching-related methods to [PassportSeller].
extension PassportSellerPatterns on PassportSeller {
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
    TResult Function(_PassportSeller value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportSeller() when $default != null:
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
    TResult Function(_PassportSeller value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportSeller():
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
    TResult? Function(_PassportSeller value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportSeller() when $default != null:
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
    TResult Function(String name, String? breederNumber)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportSeller() when $default != null:
        return $default(_that.name, _that.breederNumber);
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
    TResult Function(String name, String? breederNumber) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportSeller():
        return $default(_that.name, _that.breederNumber);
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
    TResult? Function(String name, String? breederNumber)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportSeller() when $default != null:
        return $default(_that.name, _that.breederNumber);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PassportSeller implements PassportSeller {
  const _PassportSeller({required this.name, this.breederNumber});
  factory _PassportSeller.fromJson(Map<String, dynamic> json) =>
      _$PassportSellerFromJson(json);

  @override
  final String name;
  @override
  final String? breederNumber;

  /// Create a copy of PassportSeller
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PassportSellerCopyWith<_PassportSeller> get copyWith =>
      __$PassportSellerCopyWithImpl<_PassportSeller>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PassportSellerToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PassportSeller &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.breederNumber, breederNumber) ||
                other.breederNumber == breederNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, breederNumber);

  @override
  String toString() {
    return 'PassportSeller(name: $name, breederNumber: $breederNumber)';
  }
}

/// @nodoc
abstract mixin class _$PassportSellerCopyWith<$Res>
    implements $PassportSellerCopyWith<$Res> {
  factory _$PassportSellerCopyWith(
          _PassportSeller value, $Res Function(_PassportSeller) _then) =
      __$PassportSellerCopyWithImpl;
  @override
  @useResult
  $Res call({String name, String? breederNumber});
}

/// @nodoc
class __$PassportSellerCopyWithImpl<$Res>
    implements _$PassportSellerCopyWith<$Res> {
  __$PassportSellerCopyWithImpl(this._self, this._then);

  final _PassportSeller _self;
  final $Res Function(_PassportSeller) _then;

  /// Create a copy of PassportSeller
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? breederNumber = freezed,
  }) {
    return _then(_PassportSeller(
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
mixin _$PassportPrice {
  double get amount;
  String? get currency;

  /// Create a copy of PassportPrice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportPriceCopyWith<PassportPrice> get copyWith =>
      _$PassportPriceCopyWithImpl<PassportPrice>(
          this as PassportPrice, _$identity);

  /// Serializes this PassportPrice to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportPrice &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, amount, currency);

  @override
  String toString() {
    return 'PassportPrice(amount: $amount, currency: $currency)';
  }
}

/// @nodoc
abstract mixin class $PassportPriceCopyWith<$Res> {
  factory $PassportPriceCopyWith(
          PassportPrice value, $Res Function(PassportPrice) _then) =
      _$PassportPriceCopyWithImpl;
  @useResult
  $Res call({double amount, String? currency});
}

/// @nodoc
class _$PassportPriceCopyWithImpl<$Res>
    implements $PassportPriceCopyWith<$Res> {
  _$PassportPriceCopyWithImpl(this._self, this._then);

  final PassportPrice _self;
  final $Res Function(PassportPrice) _then;

  /// Create a copy of PassportPrice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? currency = freezed,
  }) {
    return _then(_self.copyWith(
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      currency: freezed == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PassportPrice].
extension PassportPricePatterns on PassportPrice {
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
    TResult Function(_PassportPrice value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportPrice() when $default != null:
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
    TResult Function(_PassportPrice value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportPrice():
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
    TResult? Function(_PassportPrice value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportPrice() when $default != null:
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
    TResult Function(double amount, String? currency)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportPrice() when $default != null:
        return $default(_that.amount, _that.currency);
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
    TResult Function(double amount, String? currency) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportPrice():
        return $default(_that.amount, _that.currency);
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
    TResult? Function(double amount, String? currency)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportPrice() when $default != null:
        return $default(_that.amount, _that.currency);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PassportPrice implements PassportPrice {
  const _PassportPrice({required this.amount, this.currency});
  factory _PassportPrice.fromJson(Map<String, dynamic> json) =>
      _$PassportPriceFromJson(json);

  @override
  final double amount;
  @override
  final String? currency;

  /// Create a copy of PassportPrice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PassportPriceCopyWith<_PassportPrice> get copyWith =>
      __$PassportPriceCopyWithImpl<_PassportPrice>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PassportPriceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PassportPrice &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, amount, currency);

  @override
  String toString() {
    return 'PassportPrice(amount: $amount, currency: $currency)';
  }
}

/// @nodoc
abstract mixin class _$PassportPriceCopyWith<$Res>
    implements $PassportPriceCopyWith<$Res> {
  factory _$PassportPriceCopyWith(
          _PassportPrice value, $Res Function(_PassportPrice) _then) =
      __$PassportPriceCopyWithImpl;
  @override
  @useResult
  $Res call({double amount, String? currency});
}

/// @nodoc
class __$PassportPriceCopyWithImpl<$Res>
    implements _$PassportPriceCopyWith<$Res> {
  __$PassportPriceCopyWithImpl(this._self, this._then);

  final _PassportPrice _self;
  final $Res Function(_PassportPrice) _then;

  /// Create a copy of PassportPrice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? amount = null,
    Object? currency = freezed,
  }) {
    return _then(_PassportPrice(
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      currency: freezed == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$PassportHealthRecord {
  HealthRecordKind get kind;
  DateTime get date;
  String? get name;
  String? get dose;
  double? get weightGrams;
  DateTime? get endsAt;
  String? get notes;

  /// Create a copy of PassportHealthRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportHealthRecordCopyWith<PassportHealthRecord> get copyWith =>
      _$PassportHealthRecordCopyWithImpl<PassportHealthRecord>(
          this as PassportHealthRecord, _$identity);

  /// Serializes this PassportHealthRecord to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportHealthRecord &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dose, dose) || other.dose == dose) &&
            (identical(other.weightGrams, weightGrams) ||
                other.weightGrams == weightGrams) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, kind, date, name, dose, weightGrams, endsAt, notes);

  @override
  String toString() {
    return 'PassportHealthRecord(kind: $kind, date: $date, name: $name, dose: $dose, weightGrams: $weightGrams, endsAt: $endsAt, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $PassportHealthRecordCopyWith<$Res> {
  factory $PassportHealthRecordCopyWith(PassportHealthRecord value,
          $Res Function(PassportHealthRecord) _then) =
      _$PassportHealthRecordCopyWithImpl;
  @useResult
  $Res call(
      {HealthRecordKind kind,
      DateTime date,
      String? name,
      String? dose,
      double? weightGrams,
      DateTime? endsAt,
      String? notes});
}

/// @nodoc
class _$PassportHealthRecordCopyWithImpl<$Res>
    implements $PassportHealthRecordCopyWith<$Res> {
  _$PassportHealthRecordCopyWithImpl(this._self, this._then);

  final PassportHealthRecord _self;
  final $Res Function(PassportHealthRecord) _then;

  /// Create a copy of PassportHealthRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? date = null,
    Object? name = freezed,
    Object? dose = freezed,
    Object? weightGrams = freezed,
    Object? endsAt = freezed,
    Object? notes = freezed,
  }) {
    return _then(_self.copyWith(
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as HealthRecordKind,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      dose: freezed == dose
          ? _self.dose
          : dose // ignore: cast_nullable_to_non_nullable
              as String?,
      weightGrams: freezed == weightGrams
          ? _self.weightGrams
          : weightGrams // ignore: cast_nullable_to_non_nullable
              as double?,
      endsAt: freezed == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PassportHealthRecord].
extension PassportHealthRecordPatterns on PassportHealthRecord {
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
    TResult Function(_PassportHealthRecord value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportHealthRecord() when $default != null:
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
    TResult Function(_PassportHealthRecord value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportHealthRecord():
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
    TResult? Function(_PassportHealthRecord value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportHealthRecord() when $default != null:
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
    TResult Function(HealthRecordKind kind, DateTime date, String? name,
            String? dose, double? weightGrams, DateTime? endsAt, String? notes)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportHealthRecord() when $default != null:
        return $default(_that.kind, _that.date, _that.name, _that.dose,
            _that.weightGrams, _that.endsAt, _that.notes);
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
    TResult Function(HealthRecordKind kind, DateTime date, String? name,
            String? dose, double? weightGrams, DateTime? endsAt, String? notes)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportHealthRecord():
        return $default(_that.kind, _that.date, _that.name, _that.dose,
            _that.weightGrams, _that.endsAt, _that.notes);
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
    TResult? Function(HealthRecordKind kind, DateTime date, String? name,
            String? dose, double? weightGrams, DateTime? endsAt, String? notes)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportHealthRecord() when $default != null:
        return $default(_that.kind, _that.date, _that.name, _that.dose,
            _that.weightGrams, _that.endsAt, _that.notes);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PassportHealthRecord implements PassportHealthRecord {
  const _PassportHealthRecord(
      {required this.kind,
      required this.date,
      this.name,
      this.dose,
      this.weightGrams,
      this.endsAt,
      this.notes});
  factory _PassportHealthRecord.fromJson(Map<String, dynamic> json) =>
      _$PassportHealthRecordFromJson(json);

  @override
  final HealthRecordKind kind;
  @override
  final DateTime date;
  @override
  final String? name;
  @override
  final String? dose;
  @override
  final double? weightGrams;
  @override
  final DateTime? endsAt;
  @override
  final String? notes;

  /// Create a copy of PassportHealthRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PassportHealthRecordCopyWith<_PassportHealthRecord> get copyWith =>
      __$PassportHealthRecordCopyWithImpl<_PassportHealthRecord>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PassportHealthRecordToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PassportHealthRecord &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dose, dose) || other.dose == dose) &&
            (identical(other.weightGrams, weightGrams) ||
                other.weightGrams == weightGrams) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, kind, date, name, dose, weightGrams, endsAt, notes);

  @override
  String toString() {
    return 'PassportHealthRecord(kind: $kind, date: $date, name: $name, dose: $dose, weightGrams: $weightGrams, endsAt: $endsAt, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$PassportHealthRecordCopyWith<$Res>
    implements $PassportHealthRecordCopyWith<$Res> {
  factory _$PassportHealthRecordCopyWith(_PassportHealthRecord value,
          $Res Function(_PassportHealthRecord) _then) =
      __$PassportHealthRecordCopyWithImpl;
  @override
  @useResult
  $Res call(
      {HealthRecordKind kind,
      DateTime date,
      String? name,
      String? dose,
      double? weightGrams,
      DateTime? endsAt,
      String? notes});
}

/// @nodoc
class __$PassportHealthRecordCopyWithImpl<$Res>
    implements _$PassportHealthRecordCopyWith<$Res> {
  __$PassportHealthRecordCopyWithImpl(this._self, this._then);

  final _PassportHealthRecord _self;
  final $Res Function(_PassportHealthRecord) _then;

  /// Create a copy of PassportHealthRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? kind = null,
    Object? date = null,
    Object? name = freezed,
    Object? dose = freezed,
    Object? weightGrams = freezed,
    Object? endsAt = freezed,
    Object? notes = freezed,
  }) {
    return _then(_PassportHealthRecord(
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as HealthRecordKind,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      dose: freezed == dose
          ? _self.dose
          : dose // ignore: cast_nullable_to_non_nullable
              as String?,
      weightGrams: freezed == weightGrams
          ? _self.weightGrams
          : weightGrams // ignore: cast_nullable_to_non_nullable
              as double?,
      endsAt: freezed == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$PassportBird {
  /// Id of the bird where it was first recorded.
  ///
  /// Stays the same when a bird is passed on again, so a breeder who
  /// receives the same ancestor twice keeps one copy (B-31).
  String get originId;

  /// Records the bird was first kept in, once accounts exist.
  String? get originWorkspaceId;
  String? get ringNumber;
  String? get speciesName;
  String? get colorName;
  Sex get sex;
  String? get fatherOriginId;
  String? get motherOriginId;

  /// Year of hatching; all an ancestor carries in basic detail.
  int? get hatchYear;
  DateTime? get laidAt;
  DateTime? get hatchedAt;
  DateTime? get fledgedAt;
  DateTime? get bornAt;
  DateTime? get diedAt;
  String? get deathCause;

  /// Name of the breeder, as the seller knows them.
  String? get breederName;

  /// Whether the seller bred this bird themselves.
  bool get bredBySeller;
  String? get notes;
  List<PassportHealthRecord> get health;

  /// Content hashes of the photos, in display order.
  List<String> get images;

  /// Create a copy of PassportBird
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportBirdCopyWith<PassportBird> get copyWith =>
      _$PassportBirdCopyWithImpl<PassportBird>(
          this as PassportBird, _$identity);

  /// Serializes this PassportBird to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportBird &&
            (identical(other.originId, originId) ||
                other.originId == originId) &&
            (identical(other.originWorkspaceId, originWorkspaceId) ||
                other.originWorkspaceId == originWorkspaceId) &&
            (identical(other.ringNumber, ringNumber) ||
                other.ringNumber == ringNumber) &&
            (identical(other.speciesName, speciesName) ||
                other.speciesName == speciesName) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.fatherOriginId, fatherOriginId) ||
                other.fatherOriginId == fatherOriginId) &&
            (identical(other.motherOriginId, motherOriginId) ||
                other.motherOriginId == motherOriginId) &&
            (identical(other.hatchYear, hatchYear) ||
                other.hatchYear == hatchYear) &&
            (identical(other.laidAt, laidAt) || other.laidAt == laidAt) &&
            (identical(other.hatchedAt, hatchedAt) ||
                other.hatchedAt == hatchedAt) &&
            (identical(other.fledgedAt, fledgedAt) ||
                other.fledgedAt == fledgedAt) &&
            (identical(other.bornAt, bornAt) || other.bornAt == bornAt) &&
            (identical(other.diedAt, diedAt) || other.diedAt == diedAt) &&
            (identical(other.deathCause, deathCause) ||
                other.deathCause == deathCause) &&
            (identical(other.breederName, breederName) ||
                other.breederName == breederName) &&
            (identical(other.bredBySeller, bredBySeller) ||
                other.bredBySeller == bredBySeller) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other.health, health) &&
            const DeepCollectionEquality().equals(other.images, images));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        originId,
        originWorkspaceId,
        ringNumber,
        speciesName,
        colorName,
        sex,
        fatherOriginId,
        motherOriginId,
        hatchYear,
        laidAt,
        hatchedAt,
        fledgedAt,
        bornAt,
        diedAt,
        deathCause,
        breederName,
        bredBySeller,
        notes,
        const DeepCollectionEquality().hash(health),
        const DeepCollectionEquality().hash(images)
      ]);

  @override
  String toString() {
    return 'PassportBird(originId: $originId, originWorkspaceId: $originWorkspaceId, ringNumber: $ringNumber, speciesName: $speciesName, colorName: $colorName, sex: $sex, fatherOriginId: $fatherOriginId, motherOriginId: $motherOriginId, hatchYear: $hatchYear, laidAt: $laidAt, hatchedAt: $hatchedAt, fledgedAt: $fledgedAt, bornAt: $bornAt, diedAt: $diedAt, deathCause: $deathCause, breederName: $breederName, bredBySeller: $bredBySeller, notes: $notes, health: $health, images: $images)';
  }
}

/// @nodoc
abstract mixin class $PassportBirdCopyWith<$Res> {
  factory $PassportBirdCopyWith(
          PassportBird value, $Res Function(PassportBird) _then) =
      _$PassportBirdCopyWithImpl;
  @useResult
  $Res call(
      {String originId,
      String? originWorkspaceId,
      String? ringNumber,
      String? speciesName,
      String? colorName,
      Sex sex,
      String? fatherOriginId,
      String? motherOriginId,
      int? hatchYear,
      DateTime? laidAt,
      DateTime? hatchedAt,
      DateTime? fledgedAt,
      DateTime? bornAt,
      DateTime? diedAt,
      String? deathCause,
      String? breederName,
      bool bredBySeller,
      String? notes,
      List<PassportHealthRecord> health,
      List<String> images});
}

/// @nodoc
class _$PassportBirdCopyWithImpl<$Res> implements $PassportBirdCopyWith<$Res> {
  _$PassportBirdCopyWithImpl(this._self, this._then);

  final PassportBird _self;
  final $Res Function(PassportBird) _then;

  /// Create a copy of PassportBird
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? originId = null,
    Object? originWorkspaceId = freezed,
    Object? ringNumber = freezed,
    Object? speciesName = freezed,
    Object? colorName = freezed,
    Object? sex = null,
    Object? fatherOriginId = freezed,
    Object? motherOriginId = freezed,
    Object? hatchYear = freezed,
    Object? laidAt = freezed,
    Object? hatchedAt = freezed,
    Object? fledgedAt = freezed,
    Object? bornAt = freezed,
    Object? diedAt = freezed,
    Object? deathCause = freezed,
    Object? breederName = freezed,
    Object? bredBySeller = null,
    Object? notes = freezed,
    Object? health = null,
    Object? images = null,
  }) {
    return _then(_self.copyWith(
      originId: null == originId
          ? _self.originId
          : originId // ignore: cast_nullable_to_non_nullable
              as String,
      originWorkspaceId: freezed == originWorkspaceId
          ? _self.originWorkspaceId
          : originWorkspaceId // ignore: cast_nullable_to_non_nullable
              as String?,
      ringNumber: freezed == ringNumber
          ? _self.ringNumber
          : ringNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      speciesName: freezed == speciesName
          ? _self.speciesName
          : speciesName // ignore: cast_nullable_to_non_nullable
              as String?,
      colorName: freezed == colorName
          ? _self.colorName
          : colorName // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: null == sex
          ? _self.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as Sex,
      fatherOriginId: freezed == fatherOriginId
          ? _self.fatherOriginId
          : fatherOriginId // ignore: cast_nullable_to_non_nullable
              as String?,
      motherOriginId: freezed == motherOriginId
          ? _self.motherOriginId
          : motherOriginId // ignore: cast_nullable_to_non_nullable
              as String?,
      hatchYear: freezed == hatchYear
          ? _self.hatchYear
          : hatchYear // ignore: cast_nullable_to_non_nullable
              as int?,
      laidAt: freezed == laidAt
          ? _self.laidAt
          : laidAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      hatchedAt: freezed == hatchedAt
          ? _self.hatchedAt
          : hatchedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      fledgedAt: freezed == fledgedAt
          ? _self.fledgedAt
          : fledgedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      bornAt: freezed == bornAt
          ? _self.bornAt
          : bornAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      diedAt: freezed == diedAt
          ? _self.diedAt
          : diedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deathCause: freezed == deathCause
          ? _self.deathCause
          : deathCause // ignore: cast_nullable_to_non_nullable
              as String?,
      breederName: freezed == breederName
          ? _self.breederName
          : breederName // ignore: cast_nullable_to_non_nullable
              as String?,
      bredBySeller: null == bredBySeller
          ? _self.bredBySeller
          : bredBySeller // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      health: null == health
          ? _self.health
          : health // ignore: cast_nullable_to_non_nullable
              as List<PassportHealthRecord>,
      images: null == images
          ? _self.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// Adds pattern-matching-related methods to [PassportBird].
extension PassportBirdPatterns on PassportBird {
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
    TResult Function(_PassportBird value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportBird() when $default != null:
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
    TResult Function(_PassportBird value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportBird():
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
    TResult? Function(_PassportBird value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportBird() when $default != null:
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
            String originId,
            String? originWorkspaceId,
            String? ringNumber,
            String? speciesName,
            String? colorName,
            Sex sex,
            String? fatherOriginId,
            String? motherOriginId,
            int? hatchYear,
            DateTime? laidAt,
            DateTime? hatchedAt,
            DateTime? fledgedAt,
            DateTime? bornAt,
            DateTime? diedAt,
            String? deathCause,
            String? breederName,
            bool bredBySeller,
            String? notes,
            List<PassportHealthRecord> health,
            List<String> images)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportBird() when $default != null:
        return $default(
            _that.originId,
            _that.originWorkspaceId,
            _that.ringNumber,
            _that.speciesName,
            _that.colorName,
            _that.sex,
            _that.fatherOriginId,
            _that.motherOriginId,
            _that.hatchYear,
            _that.laidAt,
            _that.hatchedAt,
            _that.fledgedAt,
            _that.bornAt,
            _that.diedAt,
            _that.deathCause,
            _that.breederName,
            _that.bredBySeller,
            _that.notes,
            _that.health,
            _that.images);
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
            String originId,
            String? originWorkspaceId,
            String? ringNumber,
            String? speciesName,
            String? colorName,
            Sex sex,
            String? fatherOriginId,
            String? motherOriginId,
            int? hatchYear,
            DateTime? laidAt,
            DateTime? hatchedAt,
            DateTime? fledgedAt,
            DateTime? bornAt,
            DateTime? diedAt,
            String? deathCause,
            String? breederName,
            bool bredBySeller,
            String? notes,
            List<PassportHealthRecord> health,
            List<String> images)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportBird():
        return $default(
            _that.originId,
            _that.originWorkspaceId,
            _that.ringNumber,
            _that.speciesName,
            _that.colorName,
            _that.sex,
            _that.fatherOriginId,
            _that.motherOriginId,
            _that.hatchYear,
            _that.laidAt,
            _that.hatchedAt,
            _that.fledgedAt,
            _that.bornAt,
            _that.diedAt,
            _that.deathCause,
            _that.breederName,
            _that.bredBySeller,
            _that.notes,
            _that.health,
            _that.images);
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
            String originId,
            String? originWorkspaceId,
            String? ringNumber,
            String? speciesName,
            String? colorName,
            Sex sex,
            String? fatherOriginId,
            String? motherOriginId,
            int? hatchYear,
            DateTime? laidAt,
            DateTime? hatchedAt,
            DateTime? fledgedAt,
            DateTime? bornAt,
            DateTime? diedAt,
            String? deathCause,
            String? breederName,
            bool bredBySeller,
            String? notes,
            List<PassportHealthRecord> health,
            List<String> images)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportBird() when $default != null:
        return $default(
            _that.originId,
            _that.originWorkspaceId,
            _that.ringNumber,
            _that.speciesName,
            _that.colorName,
            _that.sex,
            _that.fatherOriginId,
            _that.motherOriginId,
            _that.hatchYear,
            _that.laidAt,
            _that.hatchedAt,
            _that.fledgedAt,
            _that.bornAt,
            _that.diedAt,
            _that.deathCause,
            _that.breederName,
            _that.bredBySeller,
            _that.notes,
            _that.health,
            _that.images);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _PassportBird implements PassportBird {
  const _PassportBird(
      {required this.originId,
      this.originWorkspaceId,
      this.ringNumber,
      this.speciesName,
      this.colorName,
      this.sex = Sex.unknown,
      this.fatherOriginId,
      this.motherOriginId,
      this.hatchYear,
      this.laidAt,
      this.hatchedAt,
      this.fledgedAt,
      this.bornAt,
      this.diedAt,
      this.deathCause,
      this.breederName,
      this.bredBySeller = false,
      this.notes,
      final List<PassportHealthRecord> health = const [],
      final List<String> images = const []})
      : _health = health,
        _images = images;
  factory _PassportBird.fromJson(Map<String, dynamic> json) =>
      _$PassportBirdFromJson(json);

  /// Id of the bird where it was first recorded.
  ///
  /// Stays the same when a bird is passed on again, so a breeder who
  /// receives the same ancestor twice keeps one copy (B-31).
  @override
  final String originId;

  /// Records the bird was first kept in, once accounts exist.
  @override
  final String? originWorkspaceId;
  @override
  final String? ringNumber;
  @override
  final String? speciesName;
  @override
  final String? colorName;
  @override
  @JsonKey()
  final Sex sex;
  @override
  final String? fatherOriginId;
  @override
  final String? motherOriginId;

  /// Year of hatching; all an ancestor carries in basic detail.
  @override
  final int? hatchYear;
  @override
  final DateTime? laidAt;
  @override
  final DateTime? hatchedAt;
  @override
  final DateTime? fledgedAt;
  @override
  final DateTime? bornAt;
  @override
  final DateTime? diedAt;
  @override
  final String? deathCause;

  /// Name of the breeder, as the seller knows them.
  @override
  final String? breederName;

  /// Whether the seller bred this bird themselves.
  @override
  @JsonKey()
  final bool bredBySeller;
  @override
  final String? notes;
  final List<PassportHealthRecord> _health;
  @override
  @JsonKey()
  List<PassportHealthRecord> get health {
    if (_health is EqualUnmodifiableListView) return _health;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_health);
  }

  /// Content hashes of the photos, in display order.
  final List<String> _images;

  /// Content hashes of the photos, in display order.
  @override
  @JsonKey()
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  /// Create a copy of PassportBird
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PassportBirdCopyWith<_PassportBird> get copyWith =>
      __$PassportBirdCopyWithImpl<_PassportBird>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PassportBirdToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PassportBird &&
            (identical(other.originId, originId) ||
                other.originId == originId) &&
            (identical(other.originWorkspaceId, originWorkspaceId) ||
                other.originWorkspaceId == originWorkspaceId) &&
            (identical(other.ringNumber, ringNumber) ||
                other.ringNumber == ringNumber) &&
            (identical(other.speciesName, speciesName) ||
                other.speciesName == speciesName) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.fatherOriginId, fatherOriginId) ||
                other.fatherOriginId == fatherOriginId) &&
            (identical(other.motherOriginId, motherOriginId) ||
                other.motherOriginId == motherOriginId) &&
            (identical(other.hatchYear, hatchYear) ||
                other.hatchYear == hatchYear) &&
            (identical(other.laidAt, laidAt) || other.laidAt == laidAt) &&
            (identical(other.hatchedAt, hatchedAt) ||
                other.hatchedAt == hatchedAt) &&
            (identical(other.fledgedAt, fledgedAt) ||
                other.fledgedAt == fledgedAt) &&
            (identical(other.bornAt, bornAt) || other.bornAt == bornAt) &&
            (identical(other.diedAt, diedAt) || other.diedAt == diedAt) &&
            (identical(other.deathCause, deathCause) ||
                other.deathCause == deathCause) &&
            (identical(other.breederName, breederName) ||
                other.breederName == breederName) &&
            (identical(other.bredBySeller, bredBySeller) ||
                other.bredBySeller == bredBySeller) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._health, _health) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        originId,
        originWorkspaceId,
        ringNumber,
        speciesName,
        colorName,
        sex,
        fatherOriginId,
        motherOriginId,
        hatchYear,
        laidAt,
        hatchedAt,
        fledgedAt,
        bornAt,
        diedAt,
        deathCause,
        breederName,
        bredBySeller,
        notes,
        const DeepCollectionEquality().hash(_health),
        const DeepCollectionEquality().hash(_images)
      ]);

  @override
  String toString() {
    return 'PassportBird(originId: $originId, originWorkspaceId: $originWorkspaceId, ringNumber: $ringNumber, speciesName: $speciesName, colorName: $colorName, sex: $sex, fatherOriginId: $fatherOriginId, motherOriginId: $motherOriginId, hatchYear: $hatchYear, laidAt: $laidAt, hatchedAt: $hatchedAt, fledgedAt: $fledgedAt, bornAt: $bornAt, diedAt: $diedAt, deathCause: $deathCause, breederName: $breederName, bredBySeller: $bredBySeller, notes: $notes, health: $health, images: $images)';
  }
}

/// @nodoc
abstract mixin class _$PassportBirdCopyWith<$Res>
    implements $PassportBirdCopyWith<$Res> {
  factory _$PassportBirdCopyWith(
          _PassportBird value, $Res Function(_PassportBird) _then) =
      __$PassportBirdCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String originId,
      String? originWorkspaceId,
      String? ringNumber,
      String? speciesName,
      String? colorName,
      Sex sex,
      String? fatherOriginId,
      String? motherOriginId,
      int? hatchYear,
      DateTime? laidAt,
      DateTime? hatchedAt,
      DateTime? fledgedAt,
      DateTime? bornAt,
      DateTime? diedAt,
      String? deathCause,
      String? breederName,
      bool bredBySeller,
      String? notes,
      List<PassportHealthRecord> health,
      List<String> images});
}

/// @nodoc
class __$PassportBirdCopyWithImpl<$Res>
    implements _$PassportBirdCopyWith<$Res> {
  __$PassportBirdCopyWithImpl(this._self, this._then);

  final _PassportBird _self;
  final $Res Function(_PassportBird) _then;

  /// Create a copy of PassportBird
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? originId = null,
    Object? originWorkspaceId = freezed,
    Object? ringNumber = freezed,
    Object? speciesName = freezed,
    Object? colorName = freezed,
    Object? sex = null,
    Object? fatherOriginId = freezed,
    Object? motherOriginId = freezed,
    Object? hatchYear = freezed,
    Object? laidAt = freezed,
    Object? hatchedAt = freezed,
    Object? fledgedAt = freezed,
    Object? bornAt = freezed,
    Object? diedAt = freezed,
    Object? deathCause = freezed,
    Object? breederName = freezed,
    Object? bredBySeller = null,
    Object? notes = freezed,
    Object? health = null,
    Object? images = null,
  }) {
    return _then(_PassportBird(
      originId: null == originId
          ? _self.originId
          : originId // ignore: cast_nullable_to_non_nullable
              as String,
      originWorkspaceId: freezed == originWorkspaceId
          ? _self.originWorkspaceId
          : originWorkspaceId // ignore: cast_nullable_to_non_nullable
              as String?,
      ringNumber: freezed == ringNumber
          ? _self.ringNumber
          : ringNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      speciesName: freezed == speciesName
          ? _self.speciesName
          : speciesName // ignore: cast_nullable_to_non_nullable
              as String?,
      colorName: freezed == colorName
          ? _self.colorName
          : colorName // ignore: cast_nullable_to_non_nullable
              as String?,
      sex: null == sex
          ? _self.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as Sex,
      fatherOriginId: freezed == fatherOriginId
          ? _self.fatherOriginId
          : fatherOriginId // ignore: cast_nullable_to_non_nullable
              as String?,
      motherOriginId: freezed == motherOriginId
          ? _self.motherOriginId
          : motherOriginId // ignore: cast_nullable_to_non_nullable
              as String?,
      hatchYear: freezed == hatchYear
          ? _self.hatchYear
          : hatchYear // ignore: cast_nullable_to_non_nullable
              as int?,
      laidAt: freezed == laidAt
          ? _self.laidAt
          : laidAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      hatchedAt: freezed == hatchedAt
          ? _self.hatchedAt
          : hatchedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      fledgedAt: freezed == fledgedAt
          ? _self.fledgedAt
          : fledgedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      bornAt: freezed == bornAt
          ? _self.bornAt
          : bornAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      diedAt: freezed == diedAt
          ? _self.diedAt
          : diedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deathCause: freezed == deathCause
          ? _self.deathCause
          : deathCause // ignore: cast_nullable_to_non_nullable
              as String?,
      breederName: freezed == breederName
          ? _self.breederName
          : breederName // ignore: cast_nullable_to_non_nullable
              as String?,
      bredBySeller: null == bredBySeller
          ? _self.bredBySeller
          : bredBySeller // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      health: null == health
          ? _self._health
          : health // ignore: cast_nullable_to_non_nullable
              as List<PassportHealthRecord>,
      images: null == images
          ? _self._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
mixin _$PassportManifest {
  int get format;
  DateTime get createdAt;
  PassportOptions get options;
  String? get appVersion;
  PassportSeller? get seller;
  PassportPrice? get price;

  /// SHA-256 of the JSON entries, keyed by entry name.
  Map<String, String> get checksums;

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportManifestCopyWith<PassportManifest> get copyWith =>
      _$PassportManifestCopyWithImpl<PassportManifest>(
          this as PassportManifest, _$identity);

  /// Serializes this PassportManifest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportManifest &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.options, options) || other.options == options) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.seller, seller) || other.seller == seller) &&
            (identical(other.price, price) || other.price == price) &&
            const DeepCollectionEquality().equals(other.checksums, checksums));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      format,
      createdAt,
      options,
      appVersion,
      seller,
      price,
      const DeepCollectionEquality().hash(checksums));

  @override
  String toString() {
    return 'PassportManifest(format: $format, createdAt: $createdAt, options: $options, appVersion: $appVersion, seller: $seller, price: $price, checksums: $checksums)';
  }
}

/// @nodoc
abstract mixin class $PassportManifestCopyWith<$Res> {
  factory $PassportManifestCopyWith(
          PassportManifest value, $Res Function(PassportManifest) _then) =
      _$PassportManifestCopyWithImpl;
  @useResult
  $Res call(
      {int format,
      DateTime createdAt,
      PassportOptions options,
      String? appVersion,
      PassportSeller? seller,
      PassportPrice? price,
      Map<String, String> checksums});

  $PassportOptionsCopyWith<$Res> get options;
  $PassportSellerCopyWith<$Res>? get seller;
  $PassportPriceCopyWith<$Res>? get price;
}

/// @nodoc
class _$PassportManifestCopyWithImpl<$Res>
    implements $PassportManifestCopyWith<$Res> {
  _$PassportManifestCopyWithImpl(this._self, this._then);

  final PassportManifest _self;
  final $Res Function(PassportManifest) _then;

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? format = null,
    Object? createdAt = null,
    Object? options = null,
    Object? appVersion = freezed,
    Object? seller = freezed,
    Object? price = freezed,
    Object? checksums = null,
  }) {
    return _then(_self.copyWith(
      format: null == format
          ? _self.format
          : format // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      options: null == options
          ? _self.options
          : options // ignore: cast_nullable_to_non_nullable
              as PassportOptions,
      appVersion: freezed == appVersion
          ? _self.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      seller: freezed == seller
          ? _self.seller
          : seller // ignore: cast_nullable_to_non_nullable
              as PassportSeller?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as PassportPrice?,
      checksums: null == checksums
          ? _self.checksums
          : checksums // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ));
  }

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportOptionsCopyWith<$Res> get options {
    return $PassportOptionsCopyWith<$Res>(_self.options, (value) {
      return _then(_self.copyWith(options: value));
    });
  }

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportSellerCopyWith<$Res>? get seller {
    if (_self.seller == null) {
      return null;
    }

    return $PassportSellerCopyWith<$Res>(_self.seller!, (value) {
      return _then(_self.copyWith(seller: value));
    });
  }

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportPriceCopyWith<$Res>? get price {
    if (_self.price == null) {
      return null;
    }

    return $PassportPriceCopyWith<$Res>(_self.price!, (value) {
      return _then(_self.copyWith(price: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PassportManifest].
extension PassportManifestPatterns on PassportManifest {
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
    TResult Function(_PassportManifest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportManifest() when $default != null:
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
    TResult Function(_PassportManifest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportManifest():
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
    TResult? Function(_PassportManifest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportManifest() when $default != null:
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
            int format,
            DateTime createdAt,
            PassportOptions options,
            String? appVersion,
            PassportSeller? seller,
            PassportPrice? price,
            Map<String, String> checksums)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PassportManifest() when $default != null:
        return $default(_that.format, _that.createdAt, _that.options,
            _that.appVersion, _that.seller, _that.price, _that.checksums);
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
            int format,
            DateTime createdAt,
            PassportOptions options,
            String? appVersion,
            PassportSeller? seller,
            PassportPrice? price,
            Map<String, String> checksums)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportManifest():
        return $default(_that.format, _that.createdAt, _that.options,
            _that.appVersion, _that.seller, _that.price, _that.checksums);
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
            int format,
            DateTime createdAt,
            PassportOptions options,
            String? appVersion,
            PassportSeller? seller,
            PassportPrice? price,
            Map<String, String> checksums)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PassportManifest() when $default != null:
        return $default(_that.format, _that.createdAt, _that.options,
            _that.appVersion, _that.seller, _that.price, _that.checksums);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _PassportManifest implements PassportManifest {
  const _PassportManifest(
      {required this.format,
      required this.createdAt,
      required this.options,
      this.appVersion,
      this.seller,
      this.price,
      final Map<String, String> checksums = const {}})
      : _checksums = checksums;
  factory _PassportManifest.fromJson(Map<String, dynamic> json) =>
      _$PassportManifestFromJson(json);

  @override
  final int format;
  @override
  final DateTime createdAt;
  @override
  final PassportOptions options;
  @override
  final String? appVersion;
  @override
  final PassportSeller? seller;
  @override
  final PassportPrice? price;

  /// SHA-256 of the JSON entries, keyed by entry name.
  final Map<String, String> _checksums;

  /// SHA-256 of the JSON entries, keyed by entry name.
  @override
  @JsonKey()
  Map<String, String> get checksums {
    if (_checksums is EqualUnmodifiableMapView) return _checksums;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_checksums);
  }

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PassportManifestCopyWith<_PassportManifest> get copyWith =>
      __$PassportManifestCopyWithImpl<_PassportManifest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PassportManifestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PassportManifest &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.options, options) || other.options == options) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.seller, seller) || other.seller == seller) &&
            (identical(other.price, price) || other.price == price) &&
            const DeepCollectionEquality()
                .equals(other._checksums, _checksums));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      format,
      createdAt,
      options,
      appVersion,
      seller,
      price,
      const DeepCollectionEquality().hash(_checksums));

  @override
  String toString() {
    return 'PassportManifest(format: $format, createdAt: $createdAt, options: $options, appVersion: $appVersion, seller: $seller, price: $price, checksums: $checksums)';
  }
}

/// @nodoc
abstract mixin class _$PassportManifestCopyWith<$Res>
    implements $PassportManifestCopyWith<$Res> {
  factory _$PassportManifestCopyWith(
          _PassportManifest value, $Res Function(_PassportManifest) _then) =
      __$PassportManifestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int format,
      DateTime createdAt,
      PassportOptions options,
      String? appVersion,
      PassportSeller? seller,
      PassportPrice? price,
      Map<String, String> checksums});

  @override
  $PassportOptionsCopyWith<$Res> get options;
  @override
  $PassportSellerCopyWith<$Res>? get seller;
  @override
  $PassportPriceCopyWith<$Res>? get price;
}

/// @nodoc
class __$PassportManifestCopyWithImpl<$Res>
    implements _$PassportManifestCopyWith<$Res> {
  __$PassportManifestCopyWithImpl(this._self, this._then);

  final _PassportManifest _self;
  final $Res Function(_PassportManifest) _then;

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? format = null,
    Object? createdAt = null,
    Object? options = null,
    Object? appVersion = freezed,
    Object? seller = freezed,
    Object? price = freezed,
    Object? checksums = null,
  }) {
    return _then(_PassportManifest(
      format: null == format
          ? _self.format
          : format // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      options: null == options
          ? _self.options
          : options // ignore: cast_nullable_to_non_nullable
              as PassportOptions,
      appVersion: freezed == appVersion
          ? _self.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      seller: freezed == seller
          ? _self.seller
          : seller // ignore: cast_nullable_to_non_nullable
              as PassportSeller?,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as PassportPrice?,
      checksums: null == checksums
          ? _self._checksums
          : checksums // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ));
  }

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportOptionsCopyWith<$Res> get options {
    return $PassportOptionsCopyWith<$Res>(_self.options, (value) {
      return _then(_self.copyWith(options: value));
    });
  }

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportSellerCopyWith<$Res>? get seller {
    if (_self.seller == null) {
      return null;
    }

    return $PassportSellerCopyWith<$Res>(_self.seller!, (value) {
      return _then(_self.copyWith(seller: value));
    });
  }

  /// Create a copy of PassportManifest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportPriceCopyWith<$Res>? get price {
    if (_self.price == null) {
      return null;
    }

    return $PassportPriceCopyWith<$Res>(_self.price!, (value) {
      return _then(_self.copyWith(price: value));
    });
  }
}

/// @nodoc
mixin _$BirdPassport {
  PassportManifest get manifest;
  PassportBird get bird;
  List<PassportBird> get ancestors;

  /// Photo originals keyed by content hash.
  Map<String, List<int>> get images;

  /// Photo previews keyed by the hash of their original.
  Map<String, List<int>> get thumbnails;

  /// Create a copy of BirdPassport
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BirdPassportCopyWith<BirdPassport> get copyWith =>
      _$BirdPassportCopyWithImpl<BirdPassport>(
          this as BirdPassport, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BirdPassport &&
            (identical(other.manifest, manifest) ||
                other.manifest == manifest) &&
            (identical(other.bird, bird) || other.bird == bird) &&
            const DeepCollectionEquality().equals(other.ancestors, ancestors) &&
            const DeepCollectionEquality().equals(other.images, images) &&
            const DeepCollectionEquality()
                .equals(other.thumbnails, thumbnails));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      manifest,
      bird,
      const DeepCollectionEquality().hash(ancestors),
      const DeepCollectionEquality().hash(images),
      const DeepCollectionEquality().hash(thumbnails));

  @override
  String toString() {
    return 'BirdPassport(manifest: $manifest, bird: $bird, ancestors: $ancestors, images: $images, thumbnails: $thumbnails)';
  }
}

/// @nodoc
abstract mixin class $BirdPassportCopyWith<$Res> {
  factory $BirdPassportCopyWith(
          BirdPassport value, $Res Function(BirdPassport) _then) =
      _$BirdPassportCopyWithImpl;
  @useResult
  $Res call(
      {PassportManifest manifest,
      PassportBird bird,
      List<PassportBird> ancestors,
      Map<String, List<int>> images,
      Map<String, List<int>> thumbnails});

  $PassportManifestCopyWith<$Res> get manifest;
  $PassportBirdCopyWith<$Res> get bird;
}

/// @nodoc
class _$BirdPassportCopyWithImpl<$Res> implements $BirdPassportCopyWith<$Res> {
  _$BirdPassportCopyWithImpl(this._self, this._then);

  final BirdPassport _self;
  final $Res Function(BirdPassport) _then;

  /// Create a copy of BirdPassport
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? manifest = null,
    Object? bird = null,
    Object? ancestors = null,
    Object? images = null,
    Object? thumbnails = null,
  }) {
    return _then(_self.copyWith(
      manifest: null == manifest
          ? _self.manifest
          : manifest // ignore: cast_nullable_to_non_nullable
              as PassportManifest,
      bird: null == bird
          ? _self.bird
          : bird // ignore: cast_nullable_to_non_nullable
              as PassportBird,
      ancestors: null == ancestors
          ? _self.ancestors
          : ancestors // ignore: cast_nullable_to_non_nullable
              as List<PassportBird>,
      images: null == images
          ? _self.images
          : images // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
      thumbnails: null == thumbnails
          ? _self.thumbnails
          : thumbnails // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
    ));
  }

  /// Create a copy of BirdPassport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportManifestCopyWith<$Res> get manifest {
    return $PassportManifestCopyWith<$Res>(_self.manifest, (value) {
      return _then(_self.copyWith(manifest: value));
    });
  }

  /// Create a copy of BirdPassport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportBirdCopyWith<$Res> get bird {
    return $PassportBirdCopyWith<$Res>(_self.bird, (value) {
      return _then(_self.copyWith(bird: value));
    });
  }
}

/// Adds pattern-matching-related methods to [BirdPassport].
extension BirdPassportPatterns on BirdPassport {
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
    TResult Function(_BirdPassport value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BirdPassport() when $default != null:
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
    TResult Function(_BirdPassport value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BirdPassport():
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
    TResult? Function(_BirdPassport value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BirdPassport() when $default != null:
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
            PassportManifest manifest,
            PassportBird bird,
            List<PassportBird> ancestors,
            Map<String, List<int>> images,
            Map<String, List<int>> thumbnails)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BirdPassport() when $default != null:
        return $default(_that.manifest, _that.bird, _that.ancestors,
            _that.images, _that.thumbnails);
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
            PassportManifest manifest,
            PassportBird bird,
            List<PassportBird> ancestors,
            Map<String, List<int>> images,
            Map<String, List<int>> thumbnails)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BirdPassport():
        return $default(_that.manifest, _that.bird, _that.ancestors,
            _that.images, _that.thumbnails);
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
            PassportManifest manifest,
            PassportBird bird,
            List<PassportBird> ancestors,
            Map<String, List<int>> images,
            Map<String, List<int>> thumbnails)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BirdPassport() when $default != null:
        return $default(_that.manifest, _that.bird, _that.ancestors,
            _that.images, _that.thumbnails);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BirdPassport extends BirdPassport {
  const _BirdPassport(
      {required this.manifest,
      required this.bird,
      final List<PassportBird> ancestors = const [],
      final Map<String, List<int>> images = const {},
      final Map<String, List<int>> thumbnails = const {}})
      : _ancestors = ancestors,
        _images = images,
        _thumbnails = thumbnails,
        super._();

  @override
  final PassportManifest manifest;
  @override
  final PassportBird bird;
  final List<PassportBird> _ancestors;
  @override
  @JsonKey()
  List<PassportBird> get ancestors {
    if (_ancestors is EqualUnmodifiableListView) return _ancestors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ancestors);
  }

  /// Photo originals keyed by content hash.
  final Map<String, List<int>> _images;

  /// Photo originals keyed by content hash.
  @override
  @JsonKey()
  Map<String, List<int>> get images {
    if (_images is EqualUnmodifiableMapView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_images);
  }

  /// Photo previews keyed by the hash of their original.
  final Map<String, List<int>> _thumbnails;

  /// Photo previews keyed by the hash of their original.
  @override
  @JsonKey()
  Map<String, List<int>> get thumbnails {
    if (_thumbnails is EqualUnmodifiableMapView) return _thumbnails;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_thumbnails);
  }

  /// Create a copy of BirdPassport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BirdPassportCopyWith<_BirdPassport> get copyWith =>
      __$BirdPassportCopyWithImpl<_BirdPassport>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BirdPassport &&
            (identical(other.manifest, manifest) ||
                other.manifest == manifest) &&
            (identical(other.bird, bird) || other.bird == bird) &&
            const DeepCollectionEquality()
                .equals(other._ancestors, _ancestors) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            const DeepCollectionEquality()
                .equals(other._thumbnails, _thumbnails));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      manifest,
      bird,
      const DeepCollectionEquality().hash(_ancestors),
      const DeepCollectionEquality().hash(_images),
      const DeepCollectionEquality().hash(_thumbnails));

  @override
  String toString() {
    return 'BirdPassport(manifest: $manifest, bird: $bird, ancestors: $ancestors, images: $images, thumbnails: $thumbnails)';
  }
}

/// @nodoc
abstract mixin class _$BirdPassportCopyWith<$Res>
    implements $BirdPassportCopyWith<$Res> {
  factory _$BirdPassportCopyWith(
          _BirdPassport value, $Res Function(_BirdPassport) _then) =
      __$BirdPassportCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PassportManifest manifest,
      PassportBird bird,
      List<PassportBird> ancestors,
      Map<String, List<int>> images,
      Map<String, List<int>> thumbnails});

  @override
  $PassportManifestCopyWith<$Res> get manifest;
  @override
  $PassportBirdCopyWith<$Res> get bird;
}

/// @nodoc
class __$BirdPassportCopyWithImpl<$Res>
    implements _$BirdPassportCopyWith<$Res> {
  __$BirdPassportCopyWithImpl(this._self, this._then);

  final _BirdPassport _self;
  final $Res Function(_BirdPassport) _then;

  /// Create a copy of BirdPassport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? manifest = null,
    Object? bird = null,
    Object? ancestors = null,
    Object? images = null,
    Object? thumbnails = null,
  }) {
    return _then(_BirdPassport(
      manifest: null == manifest
          ? _self.manifest
          : manifest // ignore: cast_nullable_to_non_nullable
              as PassportManifest,
      bird: null == bird
          ? _self.bird
          : bird // ignore: cast_nullable_to_non_nullable
              as PassportBird,
      ancestors: null == ancestors
          ? _self._ancestors
          : ancestors // ignore: cast_nullable_to_non_nullable
              as List<PassportBird>,
      images: null == images
          ? _self._images
          : images // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
      thumbnails: null == thumbnails
          ? _self._thumbnails
          : thumbnails // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
    ));
  }

  /// Create a copy of BirdPassport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportManifestCopyWith<$Res> get manifest {
    return $PassportManifestCopyWith<$Res>(_self.manifest, (value) {
      return _then(_self.copyWith(manifest: value));
    });
  }

  /// Create a copy of BirdPassport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PassportBirdCopyWith<$Res> get bird {
    return $PassportBirdCopyWith<$Res>(_self.bird, (value) {
      return _then(_self.copyWith(bird: value));
    });
  }
}

// dart format on
