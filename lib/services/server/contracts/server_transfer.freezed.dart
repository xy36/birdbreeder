// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_transfer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServerTransfer {
  String get id;
  String get code;
  String get birdId;
  TransferStatus get status;
  DateTime get expiresAt;
  String get packagePath;
  String get previewPath;
  Map<String, dynamic> get options;
  Map<String, dynamic> get preview;
  double? get price;
  String? get currency;
  Map<String, dynamic>? get buyerProfile;
  DateTime? get createdAt;
  DateTime? get acceptedAt;
  DateTime? get sellerAckAt;

  /// The linked contact a direct transfer goes to.
  String? get toContact;

  /// Name and breeder number the seller shares, on incoming transfers.
  String? get fromName;
  String? get fromBreederNumber;

  /// Create a copy of ServerTransfer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ServerTransferCopyWith<ServerTransfer> get copyWith =>
      _$ServerTransferCopyWithImpl<ServerTransfer>(
          this as ServerTransfer, _$identity);

  /// Serializes this ServerTransfer to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ServerTransfer &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.birdId, birdId) || other.birdId == birdId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.packagePath, packagePath) ||
                other.packagePath == packagePath) &&
            (identical(other.previewPath, previewPath) ||
                other.previewPath == previewPath) &&
            const DeepCollectionEquality().equals(other.options, options) &&
            const DeepCollectionEquality().equals(other.preview, preview) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            const DeepCollectionEquality()
                .equals(other.buyerProfile, buyerProfile) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.acceptedAt, acceptedAt) ||
                other.acceptedAt == acceptedAt) &&
            (identical(other.sellerAckAt, sellerAckAt) ||
                other.sellerAckAt == sellerAckAt) &&
            (identical(other.toContact, toContact) ||
                other.toContact == toContact) &&
            (identical(other.fromName, fromName) ||
                other.fromName == fromName) &&
            (identical(other.fromBreederNumber, fromBreederNumber) ||
                other.fromBreederNumber == fromBreederNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      birdId,
      status,
      expiresAt,
      packagePath,
      previewPath,
      const DeepCollectionEquality().hash(options),
      const DeepCollectionEquality().hash(preview),
      price,
      currency,
      const DeepCollectionEquality().hash(buyerProfile),
      createdAt,
      acceptedAt,
      sellerAckAt,
      toContact,
      fromName,
      fromBreederNumber);

  @override
  String toString() {
    return 'ServerTransfer(id: $id, code: $code, birdId: $birdId, status: $status, expiresAt: $expiresAt, packagePath: $packagePath, previewPath: $previewPath, options: $options, preview: $preview, price: $price, currency: $currency, buyerProfile: $buyerProfile, createdAt: $createdAt, acceptedAt: $acceptedAt, sellerAckAt: $sellerAckAt, toContact: $toContact, fromName: $fromName, fromBreederNumber: $fromBreederNumber)';
  }
}

/// @nodoc
abstract mixin class $ServerTransferCopyWith<$Res> {
  factory $ServerTransferCopyWith(
          ServerTransfer value, $Res Function(ServerTransfer) _then) =
      _$ServerTransferCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String code,
      String birdId,
      TransferStatus status,
      DateTime expiresAt,
      String packagePath,
      String previewPath,
      Map<String, dynamic> options,
      Map<String, dynamic> preview,
      double? price,
      String? currency,
      Map<String, dynamic>? buyerProfile,
      DateTime? createdAt,
      DateTime? acceptedAt,
      DateTime? sellerAckAt,
      String? toContact,
      String? fromName,
      String? fromBreederNumber});
}

/// @nodoc
class _$ServerTransferCopyWithImpl<$Res>
    implements $ServerTransferCopyWith<$Res> {
  _$ServerTransferCopyWithImpl(this._self, this._then);

  final ServerTransfer _self;
  final $Res Function(ServerTransfer) _then;

  /// Create a copy of ServerTransfer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? birdId = null,
    Object? status = null,
    Object? expiresAt = null,
    Object? packagePath = null,
    Object? previewPath = null,
    Object? options = null,
    Object? preview = null,
    Object? price = freezed,
    Object? currency = freezed,
    Object? buyerProfile = freezed,
    Object? createdAt = freezed,
    Object? acceptedAt = freezed,
    Object? sellerAckAt = freezed,
    Object? toContact = freezed,
    Object? fromName = freezed,
    Object? fromBreederNumber = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      birdId: null == birdId
          ? _self.birdId
          : birdId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as TransferStatus,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      packagePath: null == packagePath
          ? _self.packagePath
          : packagePath // ignore: cast_nullable_to_non_nullable
              as String,
      previewPath: null == previewPath
          ? _self.previewPath
          : previewPath // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _self.options
          : options // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      preview: null == preview
          ? _self.preview
          : preview // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      currency: freezed == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      buyerProfile: freezed == buyerProfile
          ? _self.buyerProfile
          : buyerProfile // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      acceptedAt: freezed == acceptedAt
          ? _self.acceptedAt
          : acceptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      sellerAckAt: freezed == sellerAckAt
          ? _self.sellerAckAt
          : sellerAckAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      toContact: freezed == toContact
          ? _self.toContact
          : toContact // ignore: cast_nullable_to_non_nullable
              as String?,
      fromName: freezed == fromName
          ? _self.fromName
          : fromName // ignore: cast_nullable_to_non_nullable
              as String?,
      fromBreederNumber: freezed == fromBreederNumber
          ? _self.fromBreederNumber
          : fromBreederNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ServerTransfer].
extension ServerTransferPatterns on ServerTransfer {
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
    TResult Function(_ServerTransfer value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ServerTransfer() when $default != null:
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
    TResult Function(_ServerTransfer value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ServerTransfer():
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
    TResult? Function(_ServerTransfer value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ServerTransfer() when $default != null:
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
            String id,
            String code,
            String birdId,
            TransferStatus status,
            DateTime expiresAt,
            String packagePath,
            String previewPath,
            Map<String, dynamic> options,
            Map<String, dynamic> preview,
            double? price,
            String? currency,
            Map<String, dynamic>? buyerProfile,
            DateTime? createdAt,
            DateTime? acceptedAt,
            DateTime? sellerAckAt,
            String? toContact,
            String? fromName,
            String? fromBreederNumber)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ServerTransfer() when $default != null:
        return $default(
            _that.id,
            _that.code,
            _that.birdId,
            _that.status,
            _that.expiresAt,
            _that.packagePath,
            _that.previewPath,
            _that.options,
            _that.preview,
            _that.price,
            _that.currency,
            _that.buyerProfile,
            _that.createdAt,
            _that.acceptedAt,
            _that.sellerAckAt,
            _that.toContact,
            _that.fromName,
            _that.fromBreederNumber);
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
            String id,
            String code,
            String birdId,
            TransferStatus status,
            DateTime expiresAt,
            String packagePath,
            String previewPath,
            Map<String, dynamic> options,
            Map<String, dynamic> preview,
            double? price,
            String? currency,
            Map<String, dynamic>? buyerProfile,
            DateTime? createdAt,
            DateTime? acceptedAt,
            DateTime? sellerAckAt,
            String? toContact,
            String? fromName,
            String? fromBreederNumber)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ServerTransfer():
        return $default(
            _that.id,
            _that.code,
            _that.birdId,
            _that.status,
            _that.expiresAt,
            _that.packagePath,
            _that.previewPath,
            _that.options,
            _that.preview,
            _that.price,
            _that.currency,
            _that.buyerProfile,
            _that.createdAt,
            _that.acceptedAt,
            _that.sellerAckAt,
            _that.toContact,
            _that.fromName,
            _that.fromBreederNumber);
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
            String id,
            String code,
            String birdId,
            TransferStatus status,
            DateTime expiresAt,
            String packagePath,
            String previewPath,
            Map<String, dynamic> options,
            Map<String, dynamic> preview,
            double? price,
            String? currency,
            Map<String, dynamic>? buyerProfile,
            DateTime? createdAt,
            DateTime? acceptedAt,
            DateTime? sellerAckAt,
            String? toContact,
            String? fromName,
            String? fromBreederNumber)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ServerTransfer() when $default != null:
        return $default(
            _that.id,
            _that.code,
            _that.birdId,
            _that.status,
            _that.expiresAt,
            _that.packagePath,
            _that.previewPath,
            _that.options,
            _that.preview,
            _that.price,
            _that.currency,
            _that.buyerProfile,
            _that.createdAt,
            _that.acceptedAt,
            _that.sellerAckAt,
            _that.toContact,
            _that.fromName,
            _that.fromBreederNumber);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ServerTransfer implements ServerTransfer {
  const _ServerTransfer(
      {required this.id,
      required this.code,
      required this.birdId,
      required this.status,
      required this.expiresAt,
      required this.packagePath,
      required this.previewPath,
      final Map<String, dynamic> options = const <String, dynamic>{},
      final Map<String, dynamic> preview = const <String, dynamic>{},
      this.price,
      this.currency,
      final Map<String, dynamic>? buyerProfile,
      this.createdAt,
      this.acceptedAt,
      this.sellerAckAt,
      this.toContact,
      this.fromName,
      this.fromBreederNumber})
      : _options = options,
        _preview = preview,
        _buyerProfile = buyerProfile;
  factory _ServerTransfer.fromJson(Map<String, dynamic> json) =>
      _$ServerTransferFromJson(json);

  @override
  final String id;
  @override
  final String code;
  @override
  final String birdId;
  @override
  final TransferStatus status;
  @override
  final DateTime expiresAt;
  @override
  final String packagePath;
  @override
  final String previewPath;
  final Map<String, dynamic> _options;
  @override
  @JsonKey()
  Map<String, dynamic> get options {
    if (_options is EqualUnmodifiableMapView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_options);
  }

  final Map<String, dynamic> _preview;
  @override
  @JsonKey()
  Map<String, dynamic> get preview {
    if (_preview is EqualUnmodifiableMapView) return _preview;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_preview);
  }

  @override
  final double? price;
  @override
  final String? currency;
  final Map<String, dynamic>? _buyerProfile;
  @override
  Map<String, dynamic>? get buyerProfile {
    final value = _buyerProfile;
    if (value == null) return null;
    if (_buyerProfile is EqualUnmodifiableMapView) return _buyerProfile;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final DateTime? createdAt;
  @override
  final DateTime? acceptedAt;
  @override
  final DateTime? sellerAckAt;

  /// The linked contact a direct transfer goes to.
  @override
  final String? toContact;

  /// Name and breeder number the seller shares, on incoming transfers.
  @override
  final String? fromName;
  @override
  final String? fromBreederNumber;

  /// Create a copy of ServerTransfer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ServerTransferCopyWith<_ServerTransfer> get copyWith =>
      __$ServerTransferCopyWithImpl<_ServerTransfer>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ServerTransferToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ServerTransfer &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.birdId, birdId) || other.birdId == birdId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.packagePath, packagePath) ||
                other.packagePath == packagePath) &&
            (identical(other.previewPath, previewPath) ||
                other.previewPath == previewPath) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            const DeepCollectionEquality().equals(other._preview, _preview) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            const DeepCollectionEquality()
                .equals(other._buyerProfile, _buyerProfile) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.acceptedAt, acceptedAt) ||
                other.acceptedAt == acceptedAt) &&
            (identical(other.sellerAckAt, sellerAckAt) ||
                other.sellerAckAt == sellerAckAt) &&
            (identical(other.toContact, toContact) ||
                other.toContact == toContact) &&
            (identical(other.fromName, fromName) ||
                other.fromName == fromName) &&
            (identical(other.fromBreederNumber, fromBreederNumber) ||
                other.fromBreederNumber == fromBreederNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      birdId,
      status,
      expiresAt,
      packagePath,
      previewPath,
      const DeepCollectionEquality().hash(_options),
      const DeepCollectionEquality().hash(_preview),
      price,
      currency,
      const DeepCollectionEquality().hash(_buyerProfile),
      createdAt,
      acceptedAt,
      sellerAckAt,
      toContact,
      fromName,
      fromBreederNumber);

  @override
  String toString() {
    return 'ServerTransfer(id: $id, code: $code, birdId: $birdId, status: $status, expiresAt: $expiresAt, packagePath: $packagePath, previewPath: $previewPath, options: $options, preview: $preview, price: $price, currency: $currency, buyerProfile: $buyerProfile, createdAt: $createdAt, acceptedAt: $acceptedAt, sellerAckAt: $sellerAckAt, toContact: $toContact, fromName: $fromName, fromBreederNumber: $fromBreederNumber)';
  }
}

/// @nodoc
abstract mixin class _$ServerTransferCopyWith<$Res>
    implements $ServerTransferCopyWith<$Res> {
  factory _$ServerTransferCopyWith(
          _ServerTransfer value, $Res Function(_ServerTransfer) _then) =
      __$ServerTransferCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String code,
      String birdId,
      TransferStatus status,
      DateTime expiresAt,
      String packagePath,
      String previewPath,
      Map<String, dynamic> options,
      Map<String, dynamic> preview,
      double? price,
      String? currency,
      Map<String, dynamic>? buyerProfile,
      DateTime? createdAt,
      DateTime? acceptedAt,
      DateTime? sellerAckAt,
      String? toContact,
      String? fromName,
      String? fromBreederNumber});
}

/// @nodoc
class __$ServerTransferCopyWithImpl<$Res>
    implements _$ServerTransferCopyWith<$Res> {
  __$ServerTransferCopyWithImpl(this._self, this._then);

  final _ServerTransfer _self;
  final $Res Function(_ServerTransfer) _then;

  /// Create a copy of ServerTransfer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? birdId = null,
    Object? status = null,
    Object? expiresAt = null,
    Object? packagePath = null,
    Object? previewPath = null,
    Object? options = null,
    Object? preview = null,
    Object? price = freezed,
    Object? currency = freezed,
    Object? buyerProfile = freezed,
    Object? createdAt = freezed,
    Object? acceptedAt = freezed,
    Object? sellerAckAt = freezed,
    Object? toContact = freezed,
    Object? fromName = freezed,
    Object? fromBreederNumber = freezed,
  }) {
    return _then(_ServerTransfer(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      birdId: null == birdId
          ? _self.birdId
          : birdId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as TransferStatus,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      packagePath: null == packagePath
          ? _self.packagePath
          : packagePath // ignore: cast_nullable_to_non_nullable
              as String,
      previewPath: null == previewPath
          ? _self.previewPath
          : previewPath // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _self._options
          : options // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      preview: null == preview
          ? _self._preview
          : preview // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      currency: freezed == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      buyerProfile: freezed == buyerProfile
          ? _self._buyerProfile
          : buyerProfile // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      acceptedAt: freezed == acceptedAt
          ? _self.acceptedAt
          : acceptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      sellerAckAt: freezed == sellerAckAt
          ? _self.sellerAckAt
          : sellerAckAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      toContact: freezed == toContact
          ? _self.toContact
          : toContact // ignore: cast_nullable_to_non_nullable
              as String?,
      fromName: freezed == fromName
          ? _self.fromName
          : fromName // ignore: cast_nullable_to_non_nullable
              as String?,
      fromBreederNumber: freezed == fromBreederNumber
          ? _self.fromBreederNumber
          : fromBreederNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
