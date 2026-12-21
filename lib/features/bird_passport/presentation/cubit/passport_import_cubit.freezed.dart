// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'passport_import_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PassportImportState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PassportImportState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PassportImportState()';
  }
}

/// @nodoc
class $PassportImportStateCopyWith<$Res> {
  $PassportImportStateCopyWith(
      PassportImportState _, $Res Function(PassportImportState) __);
}

/// Adds pattern-matching-related methods to [PassportImportState].
extension PassportImportStatePatterns on PassportImportState {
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
    TResult Function(PassportImportIdle value)? idle,
    TResult Function(PassportImportReading value)? reading,
    TResult Function(PassportImportPreview value)? preview,
    TResult Function(PassportImportProblem value)? problem,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PassportImportIdle() when idle != null:
        return idle(_that);
      case PassportImportReading() when reading != null:
        return reading(_that);
      case PassportImportPreview() when preview != null:
        return preview(_that);
      case PassportImportProblem() when problem != null:
        return problem(_that);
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
    required TResult Function(PassportImportIdle value) idle,
    required TResult Function(PassportImportReading value) reading,
    required TResult Function(PassportImportPreview value) preview,
    required TResult Function(PassportImportProblem value) problem,
  }) {
    final _that = this;
    switch (_that) {
      case PassportImportIdle():
        return idle(_that);
      case PassportImportReading():
        return reading(_that);
      case PassportImportPreview():
        return preview(_that);
      case PassportImportProblem():
        return problem(_that);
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
    TResult? Function(PassportImportIdle value)? idle,
    TResult? Function(PassportImportReading value)? reading,
    TResult? Function(PassportImportPreview value)? preview,
    TResult? Function(PassportImportProblem value)? problem,
  }) {
    final _that = this;
    switch (_that) {
      case PassportImportIdle() when idle != null:
        return idle(_that);
      case PassportImportReading() when reading != null:
        return reading(_that);
      case PassportImportPreview() when preview != null:
        return preview(_that);
      case PassportImportProblem() when problem != null:
        return problem(_that);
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
    TResult Function()? idle,
    TResult Function()? reading,
    TResult Function(PassportImportPlan plan, PassportImportChoices choices,
            bool importing)?
        preview,
    TResult Function(PassportProblem problem)? problem,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PassportImportIdle() when idle != null:
        return idle();
      case PassportImportReading() when reading != null:
        return reading();
      case PassportImportPreview() when preview != null:
        return preview(_that.plan, _that.choices, _that.importing);
      case PassportImportProblem() when problem != null:
        return problem(_that.problem);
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
    required TResult Function() idle,
    required TResult Function() reading,
    required TResult Function(PassportImportPlan plan,
            PassportImportChoices choices, bool importing)
        preview,
    required TResult Function(PassportProblem problem) problem,
  }) {
    final _that = this;
    switch (_that) {
      case PassportImportIdle():
        return idle();
      case PassportImportReading():
        return reading();
      case PassportImportPreview():
        return preview(_that.plan, _that.choices, _that.importing);
      case PassportImportProblem():
        return problem(_that.problem);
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
    TResult? Function()? idle,
    TResult? Function()? reading,
    TResult? Function(PassportImportPlan plan, PassportImportChoices choices,
            bool importing)?
        preview,
    TResult? Function(PassportProblem problem)? problem,
  }) {
    final _that = this;
    switch (_that) {
      case PassportImportIdle() when idle != null:
        return idle();
      case PassportImportReading() when reading != null:
        return reading();
      case PassportImportPreview() when preview != null:
        return preview(_that.plan, _that.choices, _that.importing);
      case PassportImportProblem() when problem != null:
        return problem(_that.problem);
      case _:
        return null;
    }
  }
}

/// @nodoc

class PassportImportIdle implements PassportImportState {
  const PassportImportIdle();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PassportImportIdle);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PassportImportState.idle()';
  }
}

/// @nodoc

class PassportImportReading implements PassportImportState {
  const PassportImportReading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PassportImportReading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PassportImportState.reading()';
  }
}

/// @nodoc

class PassportImportPreview implements PassportImportState {
  const PassportImportPreview(
      {required this.plan, required this.choices, this.importing = false});

  final PassportImportPlan plan;
  final PassportImportChoices choices;
  @JsonKey()
  final bool importing;

  /// Create a copy of PassportImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportImportPreviewCopyWith<PassportImportPreview> get copyWith =>
      _$PassportImportPreviewCopyWithImpl<PassportImportPreview>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportImportPreview &&
            (identical(other.plan, plan) || other.plan == plan) &&
            (identical(other.choices, choices) || other.choices == choices) &&
            (identical(other.importing, importing) ||
                other.importing == importing));
  }

  @override
  int get hashCode => Object.hash(runtimeType, plan, choices, importing);

  @override
  String toString() {
    return 'PassportImportState.preview(plan: $plan, choices: $choices, importing: $importing)';
  }
}

/// @nodoc
abstract mixin class $PassportImportPreviewCopyWith<$Res>
    implements $PassportImportStateCopyWith<$Res> {
  factory $PassportImportPreviewCopyWith(PassportImportPreview value,
          $Res Function(PassportImportPreview) _then) =
      _$PassportImportPreviewCopyWithImpl;
  @useResult
  $Res call(
      {PassportImportPlan plan, PassportImportChoices choices, bool importing});
}

/// @nodoc
class _$PassportImportPreviewCopyWithImpl<$Res>
    implements $PassportImportPreviewCopyWith<$Res> {
  _$PassportImportPreviewCopyWithImpl(this._self, this._then);

  final PassportImportPreview _self;
  final $Res Function(PassportImportPreview) _then;

  /// Create a copy of PassportImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? plan = null,
    Object? choices = null,
    Object? importing = null,
  }) {
    return _then(PassportImportPreview(
      plan: null == plan
          ? _self.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as PassportImportPlan,
      choices: null == choices
          ? _self.choices
          : choices // ignore: cast_nullable_to_non_nullable
              as PassportImportChoices,
      importing: null == importing
          ? _self.importing
          : importing // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class PassportImportProblem implements PassportImportState {
  const PassportImportProblem(this.problem);

  final PassportProblem problem;

  /// Create a copy of PassportImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportImportProblemCopyWith<PassportImportProblem> get copyWith =>
      _$PassportImportProblemCopyWithImpl<PassportImportProblem>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportImportProblem &&
            (identical(other.problem, problem) || other.problem == problem));
  }

  @override
  int get hashCode => Object.hash(runtimeType, problem);

  @override
  String toString() {
    return 'PassportImportState.problem(problem: $problem)';
  }
}

/// @nodoc
abstract mixin class $PassportImportProblemCopyWith<$Res>
    implements $PassportImportStateCopyWith<$Res> {
  factory $PassportImportProblemCopyWith(PassportImportProblem value,
          $Res Function(PassportImportProblem) _then) =
      _$PassportImportProblemCopyWithImpl;
  @useResult
  $Res call({PassportProblem problem});
}

/// @nodoc
class _$PassportImportProblemCopyWithImpl<$Res>
    implements $PassportImportProblemCopyWith<$Res> {
  _$PassportImportProblemCopyWithImpl(this._self, this._then);

  final PassportImportProblem _self;
  final $Res Function(PassportImportProblem) _then;

  /// Create a copy of PassportImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? problem = null,
  }) {
    return _then(PassportImportProblem(
      null == problem
          ? _self.problem
          : problem // ignore: cast_nullable_to_non_nullable
              as PassportProblem,
    ));
  }
}

/// @nodoc
mixin _$PassportImportEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PassportImportEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PassportImportEvent()';
  }
}

/// @nodoc
class $PassportImportEventCopyWith<$Res> {
  $PassportImportEventCopyWith(
      PassportImportEvent _, $Res Function(PassportImportEvent) __);
}

/// Adds pattern-matching-related methods to [PassportImportEvent].
extension PassportImportEventPatterns on PassportImportEvent {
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
    TResult Function(PassportImported value)? imported,
    TResult Function(PassportImportFailed value)? failed,
    TResult Function(PassportImportLimitReached value)? limitReached,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PassportImported() when imported != null:
        return imported(_that);
      case PassportImportFailed() when failed != null:
        return failed(_that);
      case PassportImportLimitReached() when limitReached != null:
        return limitReached(_that);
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
    required TResult Function(PassportImported value) imported,
    required TResult Function(PassportImportFailed value) failed,
    required TResult Function(PassportImportLimitReached value) limitReached,
  }) {
    final _that = this;
    switch (_that) {
      case PassportImported():
        return imported(_that);
      case PassportImportFailed():
        return failed(_that);
      case PassportImportLimitReached():
        return limitReached(_that);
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
    TResult? Function(PassportImported value)? imported,
    TResult? Function(PassportImportFailed value)? failed,
    TResult? Function(PassportImportLimitReached value)? limitReached,
  }) {
    final _that = this;
    switch (_that) {
      case PassportImported() when imported != null:
        return imported(_that);
      case PassportImportFailed() when failed != null:
        return failed(_that);
      case PassportImportLimitReached() when limitReached != null:
        return limitReached(_that);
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
    TResult Function(Bird bird)? imported,
    TResult Function()? failed,
    TResult Function()? limitReached,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PassportImported() when imported != null:
        return imported(_that.bird);
      case PassportImportFailed() when failed != null:
        return failed();
      case PassportImportLimitReached() when limitReached != null:
        return limitReached();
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
    required TResult Function(Bird bird) imported,
    required TResult Function() failed,
    required TResult Function() limitReached,
  }) {
    final _that = this;
    switch (_that) {
      case PassportImported():
        return imported(_that.bird);
      case PassportImportFailed():
        return failed();
      case PassportImportLimitReached():
        return limitReached();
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
    TResult? Function(Bird bird)? imported,
    TResult? Function()? failed,
    TResult? Function()? limitReached,
  }) {
    final _that = this;
    switch (_that) {
      case PassportImported() when imported != null:
        return imported(_that.bird);
      case PassportImportFailed() when failed != null:
        return failed();
      case PassportImportLimitReached() when limitReached != null:
        return limitReached();
      case _:
        return null;
    }
  }
}

/// @nodoc

class PassportImported implements PassportImportEvent {
  const PassportImported(this.bird);

  final Bird bird;

  /// Create a copy of PassportImportEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PassportImportedCopyWith<PassportImported> get copyWith =>
      _$PassportImportedCopyWithImpl<PassportImported>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportImported &&
            (identical(other.bird, bird) || other.bird == bird));
  }

  @override
  int get hashCode => Object.hash(runtimeType, bird);

  @override
  String toString() {
    return 'PassportImportEvent.imported(bird: $bird)';
  }
}

/// @nodoc
abstract mixin class $PassportImportedCopyWith<$Res>
    implements $PassportImportEventCopyWith<$Res> {
  factory $PassportImportedCopyWith(
          PassportImported value, $Res Function(PassportImported) _then) =
      _$PassportImportedCopyWithImpl;
  @useResult
  $Res call({Bird bird});

  $BirdCopyWith<$Res> get bird;
}

/// @nodoc
class _$PassportImportedCopyWithImpl<$Res>
    implements $PassportImportedCopyWith<$Res> {
  _$PassportImportedCopyWithImpl(this._self, this._then);

  final PassportImported _self;
  final $Res Function(PassportImported) _then;

  /// Create a copy of PassportImportEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? bird = null,
  }) {
    return _then(PassportImported(
      null == bird
          ? _self.bird
          : bird // ignore: cast_nullable_to_non_nullable
              as Bird,
    ));
  }

  /// Create a copy of PassportImportEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BirdCopyWith<$Res> get bird {
    return $BirdCopyWith<$Res>(_self.bird, (value) {
      return _then(_self.copyWith(bird: value));
    });
  }
}

/// @nodoc

class PassportImportFailed implements PassportImportEvent {
  const PassportImportFailed();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PassportImportFailed);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PassportImportEvent.failed()';
  }
}

/// @nodoc

class PassportImportLimitReached implements PassportImportEvent {
  const PassportImportLimitReached();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PassportImportLimitReached);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PassportImportEvent.limitReached()';
  }
}

// dart format on
