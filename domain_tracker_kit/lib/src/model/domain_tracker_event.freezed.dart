// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'domain_tracker_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DomainTrackerEvent {
  DomainTrackerOperationContext get context;
  DomainTrackerEventKind get kind;
  DomainTrackerStage get stage;
  DomainTrackerOutcome get outcome;
  DomainTrackerDiagnostic? get diagnostic;
  Uri? get server;
  String? get resourceType;
  Uri? get resourceUri;
  Uri? get healthCheckUri;
  String? get processId;
  DomainTrackerHealth? get health;
  List<DomainTrackerResourceResult>? get results;
  List<Uri>? get attemptedServers;
  List<String>? get resourceTypes;
  Map<String, String>? get overrides;
  String? get echo;
  Object? get error;
  StackTrace? get stackTrace;

  /// Create a copy of DomainTrackerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DomainTrackerEventCopyWith<DomainTrackerEvent> get copyWith =>
      _$DomainTrackerEventCopyWithImpl<DomainTrackerEvent>(
          this as DomainTrackerEvent, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DomainTrackerEvent &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.stage, stage) || other.stage == stage) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.diagnostic, diagnostic) ||
                other.diagnostic == diagnostic) &&
            (identical(other.server, server) || other.server == server) &&
            (identical(other.resourceType, resourceType) ||
                other.resourceType == resourceType) &&
            (identical(other.resourceUri, resourceUri) ||
                other.resourceUri == resourceUri) &&
            (identical(other.healthCheckUri, healthCheckUri) ||
                other.healthCheckUri == healthCheckUri) &&
            (identical(other.processId, processId) ||
                other.processId == processId) &&
            (identical(other.health, health) || other.health == health) &&
            const DeepCollectionEquality().equals(other.results, results) &&
            const DeepCollectionEquality()
                .equals(other.attemptedServers, attemptedServers) &&
            const DeepCollectionEquality()
                .equals(other.resourceTypes, resourceTypes) &&
            const DeepCollectionEquality().equals(other.overrides, overrides) &&
            (identical(other.echo, echo) || other.echo == echo) &&
            const DeepCollectionEquality().equals(other.error, error) &&
            (identical(other.stackTrace, stackTrace) ||
                other.stackTrace == stackTrace));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      context,
      kind,
      stage,
      outcome,
      diagnostic,
      server,
      resourceType,
      resourceUri,
      healthCheckUri,
      processId,
      health,
      const DeepCollectionEquality().hash(results),
      const DeepCollectionEquality().hash(attemptedServers),
      const DeepCollectionEquality().hash(resourceTypes),
      const DeepCollectionEquality().hash(overrides),
      echo,
      const DeepCollectionEquality().hash(error),
      stackTrace);

  @override
  String toString() {
    return 'DomainTrackerEvent(context: $context, kind: $kind, stage: $stage, outcome: $outcome, diagnostic: $diagnostic, server: $server, resourceType: $resourceType, resourceUri: $resourceUri, healthCheckUri: $healthCheckUri, processId: $processId, health: $health, results: $results, attemptedServers: $attemptedServers, resourceTypes: $resourceTypes, overrides: $overrides, echo: $echo, error: $error, stackTrace: $stackTrace)';
  }
}

/// @nodoc
abstract mixin class $DomainTrackerEventCopyWith<$Res> {
  factory $DomainTrackerEventCopyWith(
          DomainTrackerEvent value, $Res Function(DomainTrackerEvent) _then) =
      _$DomainTrackerEventCopyWithImpl;
  @useResult
  $Res call(
      {DomainTrackerOperationContext context,
      DomainTrackerEventKind kind,
      DomainTrackerStage stage,
      DomainTrackerOutcome outcome,
      DomainTrackerDiagnostic? diagnostic,
      Uri? server,
      String? resourceType,
      Uri? resourceUri,
      Uri? healthCheckUri,
      String? processId,
      DomainTrackerHealth? health,
      List<DomainTrackerResourceResult>? results,
      List<Uri>? attemptedServers,
      List<String>? resourceTypes,
      Map<String, String>? overrides,
      String? echo,
      Object? error,
      StackTrace? stackTrace});

  $DomainTrackerHealthCopyWith<$Res>? get health;
}

/// @nodoc
class _$DomainTrackerEventCopyWithImpl<$Res>
    implements $DomainTrackerEventCopyWith<$Res> {
  _$DomainTrackerEventCopyWithImpl(this._self, this._then);

  final DomainTrackerEvent _self;
  final $Res Function(DomainTrackerEvent) _then;

  /// Create a copy of DomainTrackerEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? context = null,
    Object? kind = null,
    Object? stage = null,
    Object? outcome = null,
    Object? diagnostic = freezed,
    Object? server = freezed,
    Object? resourceType = freezed,
    Object? resourceUri = freezed,
    Object? healthCheckUri = freezed,
    Object? processId = freezed,
    Object? health = freezed,
    Object? results = freezed,
    Object? attemptedServers = freezed,
    Object? resourceTypes = freezed,
    Object? overrides = freezed,
    Object? echo = freezed,
    Object? error = freezed,
    Object? stackTrace = freezed,
  }) {
    return _then(_self.copyWith(
      context: null == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as DomainTrackerOperationContext,
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as DomainTrackerEventKind,
      stage: null == stage
          ? _self.stage
          : stage // ignore: cast_nullable_to_non_nullable
              as DomainTrackerStage,
      outcome: null == outcome
          ? _self.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as DomainTrackerOutcome,
      diagnostic: freezed == diagnostic
          ? _self.diagnostic
          : diagnostic // ignore: cast_nullable_to_non_nullable
              as DomainTrackerDiagnostic?,
      server: freezed == server
          ? _self.server
          : server // ignore: cast_nullable_to_non_nullable
              as Uri?,
      resourceType: freezed == resourceType
          ? _self.resourceType
          : resourceType // ignore: cast_nullable_to_non_nullable
              as String?,
      resourceUri: freezed == resourceUri
          ? _self.resourceUri
          : resourceUri // ignore: cast_nullable_to_non_nullable
              as Uri?,
      healthCheckUri: freezed == healthCheckUri
          ? _self.healthCheckUri
          : healthCheckUri // ignore: cast_nullable_to_non_nullable
              as Uri?,
      processId: freezed == processId
          ? _self.processId
          : processId // ignore: cast_nullable_to_non_nullable
              as String?,
      health: freezed == health
          ? _self.health
          : health // ignore: cast_nullable_to_non_nullable
              as DomainTrackerHealth?,
      results: freezed == results
          ? _self.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<DomainTrackerResourceResult>?,
      attemptedServers: freezed == attemptedServers
          ? _self.attemptedServers
          : attemptedServers // ignore: cast_nullable_to_non_nullable
              as List<Uri>?,
      resourceTypes: freezed == resourceTypes
          ? _self.resourceTypes
          : resourceTypes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      overrides: freezed == overrides
          ? _self.overrides
          : overrides // ignore: cast_nullable_to_non_nullable
              as Map<String, String>?,
      echo: freezed == echo
          ? _self.echo
          : echo // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error ? _self.error : error,
      stackTrace: freezed == stackTrace
          ? _self.stackTrace
          : stackTrace // ignore: cast_nullable_to_non_nullable
              as StackTrace?,
    ));
  }

  /// Create a copy of DomainTrackerEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DomainTrackerHealthCopyWith<$Res>? get health {
    if (_self.health == null) {
      return null;
    }

    return $DomainTrackerHealthCopyWith<$Res>(_self.health!, (value) {
      return _then(_self.copyWith(health: value));
    });
  }
}

/// Adds pattern-matching-related methods to [DomainTrackerEvent].
extension DomainTrackerEventPatterns on DomainTrackerEvent {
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
    TResult Function(_DomainTrackerEvent value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerEvent() when $default != null:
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
    TResult Function(_DomainTrackerEvent value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerEvent():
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
    TResult? Function(_DomainTrackerEvent value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerEvent() when $default != null:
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
            DomainTrackerOperationContext context,
            DomainTrackerEventKind kind,
            DomainTrackerStage stage,
            DomainTrackerOutcome outcome,
            DomainTrackerDiagnostic? diagnostic,
            Uri? server,
            String? resourceType,
            Uri? resourceUri,
            Uri? healthCheckUri,
            String? processId,
            DomainTrackerHealth? health,
            List<DomainTrackerResourceResult>? results,
            List<Uri>? attemptedServers,
            List<String>? resourceTypes,
            Map<String, String>? overrides,
            String? echo,
            Object? error,
            StackTrace? stackTrace)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerEvent() when $default != null:
        return $default(
            _that.context,
            _that.kind,
            _that.stage,
            _that.outcome,
            _that.diagnostic,
            _that.server,
            _that.resourceType,
            _that.resourceUri,
            _that.healthCheckUri,
            _that.processId,
            _that.health,
            _that.results,
            _that.attemptedServers,
            _that.resourceTypes,
            _that.overrides,
            _that.echo,
            _that.error,
            _that.stackTrace);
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
            DomainTrackerOperationContext context,
            DomainTrackerEventKind kind,
            DomainTrackerStage stage,
            DomainTrackerOutcome outcome,
            DomainTrackerDiagnostic? diagnostic,
            Uri? server,
            String? resourceType,
            Uri? resourceUri,
            Uri? healthCheckUri,
            String? processId,
            DomainTrackerHealth? health,
            List<DomainTrackerResourceResult>? results,
            List<Uri>? attemptedServers,
            List<String>? resourceTypes,
            Map<String, String>? overrides,
            String? echo,
            Object? error,
            StackTrace? stackTrace)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerEvent():
        return $default(
            _that.context,
            _that.kind,
            _that.stage,
            _that.outcome,
            _that.diagnostic,
            _that.server,
            _that.resourceType,
            _that.resourceUri,
            _that.healthCheckUri,
            _that.processId,
            _that.health,
            _that.results,
            _that.attemptedServers,
            _that.resourceTypes,
            _that.overrides,
            _that.echo,
            _that.error,
            _that.stackTrace);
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
            DomainTrackerOperationContext context,
            DomainTrackerEventKind kind,
            DomainTrackerStage stage,
            DomainTrackerOutcome outcome,
            DomainTrackerDiagnostic? diagnostic,
            Uri? server,
            String? resourceType,
            Uri? resourceUri,
            Uri? healthCheckUri,
            String? processId,
            DomainTrackerHealth? health,
            List<DomainTrackerResourceResult>? results,
            List<Uri>? attemptedServers,
            List<String>? resourceTypes,
            Map<String, String>? overrides,
            String? echo,
            Object? error,
            StackTrace? stackTrace)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerEvent() when $default != null:
        return $default(
            _that.context,
            _that.kind,
            _that.stage,
            _that.outcome,
            _that.diagnostic,
            _that.server,
            _that.resourceType,
            _that.resourceUri,
            _that.healthCheckUri,
            _that.processId,
            _that.health,
            _that.results,
            _that.attemptedServers,
            _that.resourceTypes,
            _that.overrides,
            _that.echo,
            _that.error,
            _that.stackTrace);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DomainTrackerEvent implements DomainTrackerEvent {
  const _DomainTrackerEvent(
      {required this.context,
      required this.kind,
      required this.stage,
      required this.outcome,
      this.diagnostic,
      this.server,
      this.resourceType,
      this.resourceUri,
      this.healthCheckUri,
      this.processId,
      this.health,
      final List<DomainTrackerResourceResult>? results,
      final List<Uri>? attemptedServers,
      final List<String>? resourceTypes,
      final Map<String, String>? overrides,
      this.echo,
      this.error,
      this.stackTrace})
      : _results = results,
        _attemptedServers = attemptedServers,
        _resourceTypes = resourceTypes,
        _overrides = overrides;

  @override
  final DomainTrackerOperationContext context;
  @override
  final DomainTrackerEventKind kind;
  @override
  final DomainTrackerStage stage;
  @override
  final DomainTrackerOutcome outcome;
  @override
  final DomainTrackerDiagnostic? diagnostic;
  @override
  final Uri? server;
  @override
  final String? resourceType;
  @override
  final Uri? resourceUri;
  @override
  final Uri? healthCheckUri;
  @override
  final String? processId;
  @override
  final DomainTrackerHealth? health;
  final List<DomainTrackerResourceResult>? _results;
  @override
  List<DomainTrackerResourceResult>? get results {
    final value = _results;
    if (value == null) return null;
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Uri>? _attemptedServers;
  @override
  List<Uri>? get attemptedServers {
    final value = _attemptedServers;
    if (value == null) return null;
    if (_attemptedServers is EqualUnmodifiableListView)
      return _attemptedServers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _resourceTypes;
  @override
  List<String>? get resourceTypes {
    final value = _resourceTypes;
    if (value == null) return null;
    if (_resourceTypes is EqualUnmodifiableListView) return _resourceTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final Map<String, String>? _overrides;
  @override
  Map<String, String>? get overrides {
    final value = _overrides;
    if (value == null) return null;
    if (_overrides is EqualUnmodifiableMapView) return _overrides;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? echo;
  @override
  final Object? error;
  @override
  final StackTrace? stackTrace;

  /// Create a copy of DomainTrackerEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DomainTrackerEventCopyWith<_DomainTrackerEvent> get copyWith =>
      __$DomainTrackerEventCopyWithImpl<_DomainTrackerEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DomainTrackerEvent &&
            (identical(other.context, context) || other.context == context) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.stage, stage) || other.stage == stage) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.diagnostic, diagnostic) ||
                other.diagnostic == diagnostic) &&
            (identical(other.server, server) || other.server == server) &&
            (identical(other.resourceType, resourceType) ||
                other.resourceType == resourceType) &&
            (identical(other.resourceUri, resourceUri) ||
                other.resourceUri == resourceUri) &&
            (identical(other.healthCheckUri, healthCheckUri) ||
                other.healthCheckUri == healthCheckUri) &&
            (identical(other.processId, processId) ||
                other.processId == processId) &&
            (identical(other.health, health) || other.health == health) &&
            const DeepCollectionEquality().equals(other._results, _results) &&
            const DeepCollectionEquality()
                .equals(other._attemptedServers, _attemptedServers) &&
            const DeepCollectionEquality()
                .equals(other._resourceTypes, _resourceTypes) &&
            const DeepCollectionEquality()
                .equals(other._overrides, _overrides) &&
            (identical(other.echo, echo) || other.echo == echo) &&
            const DeepCollectionEquality().equals(other.error, error) &&
            (identical(other.stackTrace, stackTrace) ||
                other.stackTrace == stackTrace));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      context,
      kind,
      stage,
      outcome,
      diagnostic,
      server,
      resourceType,
      resourceUri,
      healthCheckUri,
      processId,
      health,
      const DeepCollectionEquality().hash(_results),
      const DeepCollectionEquality().hash(_attemptedServers),
      const DeepCollectionEquality().hash(_resourceTypes),
      const DeepCollectionEquality().hash(_overrides),
      echo,
      const DeepCollectionEquality().hash(error),
      stackTrace);

  @override
  String toString() {
    return 'DomainTrackerEvent(context: $context, kind: $kind, stage: $stage, outcome: $outcome, diagnostic: $diagnostic, server: $server, resourceType: $resourceType, resourceUri: $resourceUri, healthCheckUri: $healthCheckUri, processId: $processId, health: $health, results: $results, attemptedServers: $attemptedServers, resourceTypes: $resourceTypes, overrides: $overrides, echo: $echo, error: $error, stackTrace: $stackTrace)';
  }
}

/// @nodoc
abstract mixin class _$DomainTrackerEventCopyWith<$Res>
    implements $DomainTrackerEventCopyWith<$Res> {
  factory _$DomainTrackerEventCopyWith(
          _DomainTrackerEvent value, $Res Function(_DomainTrackerEvent) _then) =
      __$DomainTrackerEventCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DomainTrackerOperationContext context,
      DomainTrackerEventKind kind,
      DomainTrackerStage stage,
      DomainTrackerOutcome outcome,
      DomainTrackerDiagnostic? diagnostic,
      Uri? server,
      String? resourceType,
      Uri? resourceUri,
      Uri? healthCheckUri,
      String? processId,
      DomainTrackerHealth? health,
      List<DomainTrackerResourceResult>? results,
      List<Uri>? attemptedServers,
      List<String>? resourceTypes,
      Map<String, String>? overrides,
      String? echo,
      Object? error,
      StackTrace? stackTrace});

  @override
  $DomainTrackerHealthCopyWith<$Res>? get health;
}

/// @nodoc
class __$DomainTrackerEventCopyWithImpl<$Res>
    implements _$DomainTrackerEventCopyWith<$Res> {
  __$DomainTrackerEventCopyWithImpl(this._self, this._then);

  final _DomainTrackerEvent _self;
  final $Res Function(_DomainTrackerEvent) _then;

  /// Create a copy of DomainTrackerEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? context = null,
    Object? kind = null,
    Object? stage = null,
    Object? outcome = null,
    Object? diagnostic = freezed,
    Object? server = freezed,
    Object? resourceType = freezed,
    Object? resourceUri = freezed,
    Object? healthCheckUri = freezed,
    Object? processId = freezed,
    Object? health = freezed,
    Object? results = freezed,
    Object? attemptedServers = freezed,
    Object? resourceTypes = freezed,
    Object? overrides = freezed,
    Object? echo = freezed,
    Object? error = freezed,
    Object? stackTrace = freezed,
  }) {
    return _then(_DomainTrackerEvent(
      context: null == context
          ? _self.context
          : context // ignore: cast_nullable_to_non_nullable
              as DomainTrackerOperationContext,
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as DomainTrackerEventKind,
      stage: null == stage
          ? _self.stage
          : stage // ignore: cast_nullable_to_non_nullable
              as DomainTrackerStage,
      outcome: null == outcome
          ? _self.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as DomainTrackerOutcome,
      diagnostic: freezed == diagnostic
          ? _self.diagnostic
          : diagnostic // ignore: cast_nullable_to_non_nullable
              as DomainTrackerDiagnostic?,
      server: freezed == server
          ? _self.server
          : server // ignore: cast_nullable_to_non_nullable
              as Uri?,
      resourceType: freezed == resourceType
          ? _self.resourceType
          : resourceType // ignore: cast_nullable_to_non_nullable
              as String?,
      resourceUri: freezed == resourceUri
          ? _self.resourceUri
          : resourceUri // ignore: cast_nullable_to_non_nullable
              as Uri?,
      healthCheckUri: freezed == healthCheckUri
          ? _self.healthCheckUri
          : healthCheckUri // ignore: cast_nullable_to_non_nullable
              as Uri?,
      processId: freezed == processId
          ? _self.processId
          : processId // ignore: cast_nullable_to_non_nullable
              as String?,
      health: freezed == health
          ? _self.health
          : health // ignore: cast_nullable_to_non_nullable
              as DomainTrackerHealth?,
      results: freezed == results
          ? _self._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<DomainTrackerResourceResult>?,
      attemptedServers: freezed == attemptedServers
          ? _self._attemptedServers
          : attemptedServers // ignore: cast_nullable_to_non_nullable
              as List<Uri>?,
      resourceTypes: freezed == resourceTypes
          ? _self._resourceTypes
          : resourceTypes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      overrides: freezed == overrides
          ? _self._overrides
          : overrides // ignore: cast_nullable_to_non_nullable
              as Map<String, String>?,
      echo: freezed == echo
          ? _self.echo
          : echo // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error ? _self.error : error,
      stackTrace: freezed == stackTrace
          ? _self.stackTrace
          : stackTrace // ignore: cast_nullable_to_non_nullable
              as StackTrace?,
    ));
  }

  /// Create a copy of DomainTrackerEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DomainTrackerHealthCopyWith<$Res>? get health {
    if (_self.health == null) {
      return null;
    }

    return $DomainTrackerHealthCopyWith<$Res>(_self.health!, (value) {
      return _then(_self.copyWith(health: value));
    });
  }
}

// dart format on
