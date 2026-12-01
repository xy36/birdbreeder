// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthRecord {
  String get id;
  BirdId get birdId;
  HealthRecordKind get kind;
  DateTime get date;

  /// Medicine, vaccine, diagnosis or care given.
  String? get name;

  /// How much of the medicine, as the breeder writes it ("2 drops").
  String? get dose;

  /// Body weight in grams, for [HealthRecordKind.weight].
  double? get weightGrams;

  /// Last day of a medication course; null for a single dose.
  DateTime? get endsAt;
  String? get notes;
  DateTime? get created;
  DateTime? get updated;

  /// Create a copy of HealthRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HealthRecordCopyWith<HealthRecord> get copyWith =>
      _$HealthRecordCopyWithImpl<HealthRecord>(
          this as HealthRecord, _$identity);

  /// Serializes this HealthRecord to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HealthRecord &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.birdId, birdId) || other.birdId == birdId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dose, dose) || other.dose == dose) &&
            (identical(other.weightGrams, weightGrams) ||
                other.weightGrams == weightGrams) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, birdId, kind, date, name,
      dose, weightGrams, endsAt, notes, created, updated);

  @override
  String toString() {
    return 'HealthRecord(id: $id, birdId: $birdId, kind: $kind, date: $date, name: $name, dose: $dose, weightGrams: $weightGrams, endsAt: $endsAt, notes: $notes, created: $created, updated: $updated)';
  }
}

/// @nodoc
abstract mixin class $HealthRecordCopyWith<$Res> {
  factory $HealthRecordCopyWith(
          HealthRecord value, $Res Function(HealthRecord) _then) =
      _$HealthRecordCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      BirdId birdId,
      HealthRecordKind kind,
      DateTime date,
      String? name,
      String? dose,
      double? weightGrams,
      DateTime? endsAt,
      String? notes,
      DateTime? created,
      DateTime? updated});
}

/// @nodoc
class _$HealthRecordCopyWithImpl<$Res> implements $HealthRecordCopyWith<$Res> {
  _$HealthRecordCopyWithImpl(this._self, this._then);

  final HealthRecord _self;
  final $Res Function(HealthRecord) _then;

  /// Create a copy of HealthRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? birdId = null,
    Object? kind = null,
    Object? date = null,
    Object? name = freezed,
    Object? dose = freezed,
    Object? weightGrams = freezed,
    Object? endsAt = freezed,
    Object? notes = freezed,
    Object? created = freezed,
    Object? updated = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      birdId: null == birdId
          ? _self.birdId
          : birdId // ignore: cast_nullable_to_non_nullable
              as BirdId,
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

/// Adds pattern-matching-related methods to [HealthRecord].
extension HealthRecordPatterns on HealthRecord {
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
    TResult Function(_HealthRecord value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HealthRecord() when $default != null:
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
    TResult Function(_HealthRecord value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HealthRecord():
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
    TResult? Function(_HealthRecord value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HealthRecord() when $default != null:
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
            BirdId birdId,
            HealthRecordKind kind,
            DateTime date,
            String? name,
            String? dose,
            double? weightGrams,
            DateTime? endsAt,
            String? notes,
            DateTime? created,
            DateTime? updated)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HealthRecord() when $default != null:
        return $default(
            _that.id,
            _that.birdId,
            _that.kind,
            _that.date,
            _that.name,
            _that.dose,
            _that.weightGrams,
            _that.endsAt,
            _that.notes,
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
            BirdId birdId,
            HealthRecordKind kind,
            DateTime date,
            String? name,
            String? dose,
            double? weightGrams,
            DateTime? endsAt,
            String? notes,
            DateTime? created,
            DateTime? updated)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HealthRecord():
        return $default(
            _that.id,
            _that.birdId,
            _that.kind,
            _that.date,
            _that.name,
            _that.dose,
            _that.weightGrams,
            _that.endsAt,
            _that.notes,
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
            BirdId birdId,
            HealthRecordKind kind,
            DateTime date,
            String? name,
            String? dose,
            double? weightGrams,
            DateTime? endsAt,
            String? notes,
            DateTime? created,
            DateTime? updated)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HealthRecord() when $default != null:
        return $default(
            _that.id,
            _that.birdId,
            _that.kind,
            _that.date,
            _that.name,
            _that.dose,
            _that.weightGrams,
            _that.endsAt,
            _that.notes,
            _that.created,
            _that.updated);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _HealthRecord extends HealthRecord {
  const _HealthRecord(
      {required this.id,
      required this.birdId,
      required this.kind,
      required this.date,
      this.name,
      this.dose,
      this.weightGrams,
      this.endsAt,
      this.notes,
      this.created,
      this.updated})
      : super._();
  factory _HealthRecord.fromJson(Map<String, dynamic> json) =>
      _$HealthRecordFromJson(json);

  @override
  final String id;
  @override
  final BirdId birdId;
  @override
  final HealthRecordKind kind;
  @override
  final DateTime date;

  /// Medicine, vaccine, diagnosis or care given.
  @override
  final String? name;

  /// How much of the medicine, as the breeder writes it ("2 drops").
  @override
  final String? dose;

  /// Body weight in grams, for [HealthRecordKind.weight].
  @override
  final double? weightGrams;

  /// Last day of a medication course; null for a single dose.
  @override
  final DateTime? endsAt;
  @override
  final String? notes;
  @override
  final DateTime? created;
  @override
  final DateTime? updated;

  /// Create a copy of HealthRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HealthRecordCopyWith<_HealthRecord> get copyWith =>
      __$HealthRecordCopyWithImpl<_HealthRecord>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HealthRecordToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HealthRecord &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.birdId, birdId) || other.birdId == birdId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dose, dose) || other.dose == dose) &&
            (identical(other.weightGrams, weightGrams) ||
                other.weightGrams == weightGrams) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, birdId, kind, date, name,
      dose, weightGrams, endsAt, notes, created, updated);

  @override
  String toString() {
    return 'HealthRecord(id: $id, birdId: $birdId, kind: $kind, date: $date, name: $name, dose: $dose, weightGrams: $weightGrams, endsAt: $endsAt, notes: $notes, created: $created, updated: $updated)';
  }
}

/// @nodoc
abstract mixin class _$HealthRecordCopyWith<$Res>
    implements $HealthRecordCopyWith<$Res> {
  factory _$HealthRecordCopyWith(
          _HealthRecord value, $Res Function(_HealthRecord) _then) =
      __$HealthRecordCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      BirdId birdId,
      HealthRecordKind kind,
      DateTime date,
      String? name,
      String? dose,
      double? weightGrams,
      DateTime? endsAt,
      String? notes,
      DateTime? created,
      DateTime? updated});
}

/// @nodoc
class __$HealthRecordCopyWithImpl<$Res>
    implements _$HealthRecordCopyWith<$Res> {
  __$HealthRecordCopyWithImpl(this._self, this._then);

  final _HealthRecord _self;
  final $Res Function(_HealthRecord) _then;

  /// Create a copy of HealthRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? birdId = null,
    Object? kind = null,
    Object? date = null,
    Object? name = freezed,
    Object? dose = freezed,
    Object? weightGrams = freezed,
    Object? endsAt = freezed,
    Object? notes = freezed,
    Object? created = freezed,
    Object? updated = freezed,
  }) {
    return _then(_HealthRecord(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      birdId: null == birdId
          ? _self.birdId
          : birdId // ignore: cast_nullable_to_non_nullable
              as BirdId,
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
