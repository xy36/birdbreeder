// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Contact {
  String get id;
  String? get number;
  String? get phone;
  String? get cellPhoneNumber;
  String? get firstName;
  String? get lastName;
  String? get email;
  String? get address;
  String? get city;
  String? get postalCode;
  String? get country;
  String? get website;
  ContactTitle? get title;
  bool get isAppUser;

  /// The content hash of the photo in the local ImageStore.
  String? get photoHash;
  DateTime? get created;
  DateTime? get updated;

  /// Create a copy of Contact
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ContactCopyWith<Contact> get copyWith =>
      _$ContactCopyWithImpl<Contact>(this as Contact, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Contact &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.cellPhoneNumber, cellPhoneNumber) ||
                other.cellPhoneNumber == cellPhoneNumber) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.website, website) || other.website == website) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.isAppUser, isAppUser) ||
                other.isAppUser == isAppUser) &&
            (identical(other.photoHash, photoHash) ||
                other.photoHash == photoHash) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      number,
      phone,
      cellPhoneNumber,
      firstName,
      lastName,
      email,
      address,
      city,
      postalCode,
      country,
      website,
      title,
      isAppUser,
      photoHash,
      created,
      updated);

  @override
  String toString() {
    return 'Contact(id: $id, number: $number, phone: $phone, cellPhoneNumber: $cellPhoneNumber, firstName: $firstName, lastName: $lastName, email: $email, address: $address, city: $city, postalCode: $postalCode, country: $country, website: $website, title: $title, isAppUser: $isAppUser, photoHash: $photoHash, created: $created, updated: $updated)';
  }
}

/// @nodoc
abstract mixin class $ContactCopyWith<$Res> {
  factory $ContactCopyWith(Contact value, $Res Function(Contact) _then) =
      _$ContactCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String? number,
      String? phone,
      String? cellPhoneNumber,
      String? firstName,
      String? lastName,
      String? email,
      String? address,
      String? city,
      String? postalCode,
      String? country,
      String? website,
      ContactTitle? title,
      bool isAppUser,
      String? photoHash,
      DateTime? created,
      DateTime? updated});
}

/// @nodoc
class _$ContactCopyWithImpl<$Res> implements $ContactCopyWith<$Res> {
  _$ContactCopyWithImpl(this._self, this._then);

  final Contact _self;
  final $Res Function(Contact) _then;

  /// Create a copy of Contact
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? number = freezed,
    Object? phone = freezed,
    Object? cellPhoneNumber = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? postalCode = freezed,
    Object? country = freezed,
    Object? website = freezed,
    Object? title = freezed,
    Object? isAppUser = null,
    Object? photoHash = freezed,
    Object? created = freezed,
    Object? updated = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      number: freezed == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      cellPhoneNumber: freezed == cellPhoneNumber
          ? _self.cellPhoneNumber
          : cellPhoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      postalCode: freezed == postalCode
          ? _self.postalCode
          : postalCode // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _self.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as ContactTitle?,
      isAppUser: null == isAppUser
          ? _self.isAppUser
          : isAppUser // ignore: cast_nullable_to_non_nullable
              as bool,
      photoHash: freezed == photoHash
          ? _self.photoHash
          : photoHash // ignore: cast_nullable_to_non_nullable
              as String?,
      created: freezed == created
          ? _self.created
          : created // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updated: freezed == updated
          ? _self.updated
          : updated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Contact].
extension ContactPatterns on Contact {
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
    TResult Function(_Contact value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Contact() when $default != null:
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
    TResult Function(_Contact value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Contact():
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
    TResult? Function(_Contact value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Contact() when $default != null:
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
            String? number,
            String? phone,
            String? cellPhoneNumber,
            String? firstName,
            String? lastName,
            String? email,
            String? address,
            String? city,
            String? postalCode,
            String? country,
            String? website,
            ContactTitle? title,
            bool isAppUser,
            String? photoHash,
            DateTime? created,
            DateTime? updated)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Contact() when $default != null:
        return $default(
            _that.id,
            _that.number,
            _that.phone,
            _that.cellPhoneNumber,
            _that.firstName,
            _that.lastName,
            _that.email,
            _that.address,
            _that.city,
            _that.postalCode,
            _that.country,
            _that.website,
            _that.title,
            _that.isAppUser,
            _that.photoHash,
            _that.created,
            _that.updated);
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
            String? number,
            String? phone,
            String? cellPhoneNumber,
            String? firstName,
            String? lastName,
            String? email,
            String? address,
            String? city,
            String? postalCode,
            String? country,
            String? website,
            ContactTitle? title,
            bool isAppUser,
            String? photoHash,
            DateTime? created,
            DateTime? updated)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Contact():
        return $default(
            _that.id,
            _that.number,
            _that.phone,
            _that.cellPhoneNumber,
            _that.firstName,
            _that.lastName,
            _that.email,
            _that.address,
            _that.city,
            _that.postalCode,
            _that.country,
            _that.website,
            _that.title,
            _that.isAppUser,
            _that.photoHash,
            _that.created,
            _that.updated);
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
            String? number,
            String? phone,
            String? cellPhoneNumber,
            String? firstName,
            String? lastName,
            String? email,
            String? address,
            String? city,
            String? postalCode,
            String? country,
            String? website,
            ContactTitle? title,
            bool isAppUser,
            String? photoHash,
            DateTime? created,
            DateTime? updated)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Contact() when $default != null:
        return $default(
            _that.id,
            _that.number,
            _that.phone,
            _that.cellPhoneNumber,
            _that.firstName,
            _that.lastName,
            _that.email,
            _that.address,
            _that.city,
            _that.postalCode,
            _that.country,
            _that.website,
            _that.title,
            _that.isAppUser,
            _that.photoHash,
            _that.created,
            _that.updated);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Contact extends Contact {
  _Contact(
      {required this.id,
      required this.number,
      required this.phone,
      required this.cellPhoneNumber,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.address,
      required this.city,
      required this.postalCode,
      required this.country,
      required this.website,
      this.title = ContactTitle.none,
      this.isAppUser = false,
      this.photoHash,
      this.created,
      this.updated})
      : super._();

  @override
  final String id;
  @override
  final String? number;
  @override
  final String? phone;
  @override
  final String? cellPhoneNumber;
  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? email;
  @override
  final String? address;
  @override
  final String? city;
  @override
  final String? postalCode;
  @override
  final String? country;
  @override
  final String? website;
  @override
  @JsonKey()
  final ContactTitle? title;
  @override
  @JsonKey()
  final bool isAppUser;

  /// The content hash of the photo in the local ImageStore.
  @override
  final String? photoHash;
  @override
  final DateTime? created;
  @override
  final DateTime? updated;

  /// Create a copy of Contact
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ContactCopyWith<_Contact> get copyWith =>
      __$ContactCopyWithImpl<_Contact>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Contact &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.cellPhoneNumber, cellPhoneNumber) ||
                other.cellPhoneNumber == cellPhoneNumber) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.website, website) || other.website == website) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.isAppUser, isAppUser) ||
                other.isAppUser == isAppUser) &&
            (identical(other.photoHash, photoHash) ||
                other.photoHash == photoHash) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      number,
      phone,
      cellPhoneNumber,
      firstName,
      lastName,
      email,
      address,
      city,
      postalCode,
      country,
      website,
      title,
      isAppUser,
      photoHash,
      created,
      updated);

  @override
  String toString() {
    return 'Contact(id: $id, number: $number, phone: $phone, cellPhoneNumber: $cellPhoneNumber, firstName: $firstName, lastName: $lastName, email: $email, address: $address, city: $city, postalCode: $postalCode, country: $country, website: $website, title: $title, isAppUser: $isAppUser, photoHash: $photoHash, created: $created, updated: $updated)';
  }
}

/// @nodoc
abstract mixin class _$ContactCopyWith<$Res> implements $ContactCopyWith<$Res> {
  factory _$ContactCopyWith(_Contact value, $Res Function(_Contact) _then) =
      __$ContactCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String? number,
      String? phone,
      String? cellPhoneNumber,
      String? firstName,
      String? lastName,
      String? email,
      String? address,
      String? city,
      String? postalCode,
      String? country,
      String? website,
      ContactTitle? title,
      bool isAppUser,
      String? photoHash,
      DateTime? created,
      DateTime? updated});
}

/// @nodoc
class __$ContactCopyWithImpl<$Res> implements _$ContactCopyWith<$Res> {
  __$ContactCopyWithImpl(this._self, this._then);

  final _Contact _self;
  final $Res Function(_Contact) _then;

  /// Create a copy of Contact
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? number = freezed,
    Object? phone = freezed,
    Object? cellPhoneNumber = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? postalCode = freezed,
    Object? country = freezed,
    Object? website = freezed,
    Object? title = freezed,
    Object? isAppUser = null,
    Object? photoHash = freezed,
    Object? created = freezed,
    Object? updated = freezed,
  }) {
    return _then(_Contact(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      number: freezed == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _self.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      cellPhoneNumber: freezed == cellPhoneNumber
          ? _self.cellPhoneNumber
          : cellPhoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      postalCode: freezed == postalCode
          ? _self.postalCode
          : postalCode // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _self.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as ContactTitle?,
      isAppUser: null == isAppUser
          ? _self.isAppUser
          : isAppUser // ignore: cast_nullable_to_non_nullable
              as bool,
      photoHash: freezed == photoHash
          ? _self.photoHash
          : photoHash // ignore: cast_nullable_to_non_nullable
              as String?,
      created: freezed == created
          ? _self.created
          : created // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updated: freezed == updated
          ? _self.updated
          : updated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
