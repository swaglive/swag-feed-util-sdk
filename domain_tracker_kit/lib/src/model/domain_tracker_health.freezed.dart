// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'domain_tracker_health.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DomainTrackerHealth {
  bool get fullyDownloaded;
  Map<String, dynamic>? get requestHeaders;
  Map<String, dynamic>? get responseHeaders;
  Duration? get rtt;
  Duration? get ttfb;
  String? get eoLogUuid;
  String? get eoCacheStatus;
  int? get receivedBytes;
  bool? get isGlobal;

  /// Null keeps the legacy contract, where the consumer completes only for
  /// responses it already judged healthy.
  int? get statusCode;

  /// Create a copy of DomainTrackerHealth
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DomainTrackerHealthCopyWith<DomainTrackerHealth> get copyWith =>
      _$DomainTrackerHealthCopyWithImpl<DomainTrackerHealth>(
          this as DomainTrackerHealth, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DomainTrackerHealth &&
            (identical(other.fullyDownloaded, fullyDownloaded) ||
                other.fullyDownloaded == fullyDownloaded) &&
            const DeepCollectionEquality()
                .equals(other.requestHeaders, requestHeaders) &&
            const DeepCollectionEquality()
                .equals(other.responseHeaders, responseHeaders) &&
            (identical(other.rtt, rtt) || other.rtt == rtt) &&
            (identical(other.ttfb, ttfb) || other.ttfb == ttfb) &&
            (identical(other.eoLogUuid, eoLogUuid) ||
                other.eoLogUuid == eoLogUuid) &&
            (identical(other.eoCacheStatus, eoCacheStatus) ||
                other.eoCacheStatus == eoCacheStatus) &&
            (identical(other.receivedBytes, receivedBytes) ||
                other.receivedBytes == receivedBytes) &&
            (identical(other.isGlobal, isGlobal) ||
                other.isGlobal == isGlobal) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      fullyDownloaded,
      const DeepCollectionEquality().hash(requestHeaders),
      const DeepCollectionEquality().hash(responseHeaders),
      rtt,
      ttfb,
      eoLogUuid,
      eoCacheStatus,
      receivedBytes,
      isGlobal,
      statusCode);

  @override
  String toString() {
    return 'DomainTrackerHealth(fullyDownloaded: $fullyDownloaded, requestHeaders: $requestHeaders, responseHeaders: $responseHeaders, rtt: $rtt, ttfb: $ttfb, eoLogUuid: $eoLogUuid, eoCacheStatus: $eoCacheStatus, receivedBytes: $receivedBytes, isGlobal: $isGlobal, statusCode: $statusCode)';
  }
}

/// @nodoc
abstract mixin class $DomainTrackerHealthCopyWith<$Res> {
  factory $DomainTrackerHealthCopyWith(
          DomainTrackerHealth value, $Res Function(DomainTrackerHealth) _then) =
      _$DomainTrackerHealthCopyWithImpl;
  @useResult
  $Res call(
      {bool fullyDownloaded,
      Map<String, dynamic>? requestHeaders,
      Map<String, dynamic>? responseHeaders,
      Duration? rtt,
      Duration? ttfb,
      String? eoLogUuid,
      String? eoCacheStatus,
      int? receivedBytes,
      bool? isGlobal,
      int? statusCode});
}

/// @nodoc
class _$DomainTrackerHealthCopyWithImpl<$Res>
    implements $DomainTrackerHealthCopyWith<$Res> {
  _$DomainTrackerHealthCopyWithImpl(this._self, this._then);

  final DomainTrackerHealth _self;
  final $Res Function(DomainTrackerHealth) _then;

  /// Create a copy of DomainTrackerHealth
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullyDownloaded = null,
    Object? requestHeaders = freezed,
    Object? responseHeaders = freezed,
    Object? rtt = freezed,
    Object? ttfb = freezed,
    Object? eoLogUuid = freezed,
    Object? eoCacheStatus = freezed,
    Object? receivedBytes = freezed,
    Object? isGlobal = freezed,
    Object? statusCode = freezed,
  }) {
    return _then(_self.copyWith(
      fullyDownloaded: null == fullyDownloaded
          ? _self.fullyDownloaded
          : fullyDownloaded // ignore: cast_nullable_to_non_nullable
              as bool,
      requestHeaders: freezed == requestHeaders
          ? _self.requestHeaders
          : requestHeaders // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      responseHeaders: freezed == responseHeaders
          ? _self.responseHeaders
          : responseHeaders // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      rtt: freezed == rtt
          ? _self.rtt
          : rtt // ignore: cast_nullable_to_non_nullable
              as Duration?,
      ttfb: freezed == ttfb
          ? _self.ttfb
          : ttfb // ignore: cast_nullable_to_non_nullable
              as Duration?,
      eoLogUuid: freezed == eoLogUuid
          ? _self.eoLogUuid
          : eoLogUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      eoCacheStatus: freezed == eoCacheStatus
          ? _self.eoCacheStatus
          : eoCacheStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      receivedBytes: freezed == receivedBytes
          ? _self.receivedBytes
          : receivedBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      isGlobal: freezed == isGlobal
          ? _self.isGlobal
          : isGlobal // ignore: cast_nullable_to_non_nullable
              as bool?,
      statusCode: freezed == statusCode
          ? _self.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DomainTrackerHealth].
extension DomainTrackerHealthPatterns on DomainTrackerHealth {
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
    TResult Function(_DomainTrackerHealth value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerHealth() when $default != null:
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
    TResult Function(_DomainTrackerHealth value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerHealth():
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
    TResult? Function(_DomainTrackerHealth value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerHealth() when $default != null:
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
            bool fullyDownloaded,
            Map<String, dynamic>? requestHeaders,
            Map<String, dynamic>? responseHeaders,
            Duration? rtt,
            Duration? ttfb,
            String? eoLogUuid,
            String? eoCacheStatus,
            int? receivedBytes,
            bool? isGlobal,
            int? statusCode)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerHealth() when $default != null:
        return $default(
            _that.fullyDownloaded,
            _that.requestHeaders,
            _that.responseHeaders,
            _that.rtt,
            _that.ttfb,
            _that.eoLogUuid,
            _that.eoCacheStatus,
            _that.receivedBytes,
            _that.isGlobal,
            _that.statusCode);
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
            bool fullyDownloaded,
            Map<String, dynamic>? requestHeaders,
            Map<String, dynamic>? responseHeaders,
            Duration? rtt,
            Duration? ttfb,
            String? eoLogUuid,
            String? eoCacheStatus,
            int? receivedBytes,
            bool? isGlobal,
            int? statusCode)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerHealth():
        return $default(
            _that.fullyDownloaded,
            _that.requestHeaders,
            _that.responseHeaders,
            _that.rtt,
            _that.ttfb,
            _that.eoLogUuid,
            _that.eoCacheStatus,
            _that.receivedBytes,
            _that.isGlobal,
            _that.statusCode);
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
            bool fullyDownloaded,
            Map<String, dynamic>? requestHeaders,
            Map<String, dynamic>? responseHeaders,
            Duration? rtt,
            Duration? ttfb,
            String? eoLogUuid,
            String? eoCacheStatus,
            int? receivedBytes,
            bool? isGlobal,
            int? statusCode)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DomainTrackerHealth() when $default != null:
        return $default(
            _that.fullyDownloaded,
            _that.requestHeaders,
            _that.responseHeaders,
            _that.rtt,
            _that.ttfb,
            _that.eoLogUuid,
            _that.eoCacheStatus,
            _that.receivedBytes,
            _that.isGlobal,
            _that.statusCode);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DomainTrackerHealth implements DomainTrackerHealth {
  const _DomainTrackerHealth(
      {required this.fullyDownloaded,
      final Map<String, dynamic>? requestHeaders,
      final Map<String, dynamic>? responseHeaders,
      this.rtt,
      this.ttfb,
      this.eoLogUuid,
      this.eoCacheStatus,
      this.receivedBytes,
      this.isGlobal,
      this.statusCode})
      : _requestHeaders = requestHeaders,
        _responseHeaders = responseHeaders;

  @override
  final bool fullyDownloaded;
  final Map<String, dynamic>? _requestHeaders;
  @override
  Map<String, dynamic>? get requestHeaders {
    final value = _requestHeaders;
    if (value == null) return null;
    if (_requestHeaders is EqualUnmodifiableMapView) return _requestHeaders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _responseHeaders;
  @override
  Map<String, dynamic>? get responseHeaders {
    final value = _responseHeaders;
    if (value == null) return null;
    if (_responseHeaders is EqualUnmodifiableMapView) return _responseHeaders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final Duration? rtt;
  @override
  final Duration? ttfb;
  @override
  final String? eoLogUuid;
  @override
  final String? eoCacheStatus;
  @override
  final int? receivedBytes;
  @override
  final bool? isGlobal;

  /// Null keeps the legacy contract, where the consumer completes only for
  /// responses it already judged healthy.
  @override
  final int? statusCode;

  /// Create a copy of DomainTrackerHealth
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DomainTrackerHealthCopyWith<_DomainTrackerHealth> get copyWith =>
      __$DomainTrackerHealthCopyWithImpl<_DomainTrackerHealth>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DomainTrackerHealth &&
            (identical(other.fullyDownloaded, fullyDownloaded) ||
                other.fullyDownloaded == fullyDownloaded) &&
            const DeepCollectionEquality()
                .equals(other._requestHeaders, _requestHeaders) &&
            const DeepCollectionEquality()
                .equals(other._responseHeaders, _responseHeaders) &&
            (identical(other.rtt, rtt) || other.rtt == rtt) &&
            (identical(other.ttfb, ttfb) || other.ttfb == ttfb) &&
            (identical(other.eoLogUuid, eoLogUuid) ||
                other.eoLogUuid == eoLogUuid) &&
            (identical(other.eoCacheStatus, eoCacheStatus) ||
                other.eoCacheStatus == eoCacheStatus) &&
            (identical(other.receivedBytes, receivedBytes) ||
                other.receivedBytes == receivedBytes) &&
            (identical(other.isGlobal, isGlobal) ||
                other.isGlobal == isGlobal) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      fullyDownloaded,
      const DeepCollectionEquality().hash(_requestHeaders),
      const DeepCollectionEquality().hash(_responseHeaders),
      rtt,
      ttfb,
      eoLogUuid,
      eoCacheStatus,
      receivedBytes,
      isGlobal,
      statusCode);

  @override
  String toString() {
    return 'DomainTrackerHealth(fullyDownloaded: $fullyDownloaded, requestHeaders: $requestHeaders, responseHeaders: $responseHeaders, rtt: $rtt, ttfb: $ttfb, eoLogUuid: $eoLogUuid, eoCacheStatus: $eoCacheStatus, receivedBytes: $receivedBytes, isGlobal: $isGlobal, statusCode: $statusCode)';
  }
}

/// @nodoc
abstract mixin class _$DomainTrackerHealthCopyWith<$Res>
    implements $DomainTrackerHealthCopyWith<$Res> {
  factory _$DomainTrackerHealthCopyWith(_DomainTrackerHealth value,
          $Res Function(_DomainTrackerHealth) _then) =
      __$DomainTrackerHealthCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool fullyDownloaded,
      Map<String, dynamic>? requestHeaders,
      Map<String, dynamic>? responseHeaders,
      Duration? rtt,
      Duration? ttfb,
      String? eoLogUuid,
      String? eoCacheStatus,
      int? receivedBytes,
      bool? isGlobal,
      int? statusCode});
}

/// @nodoc
class __$DomainTrackerHealthCopyWithImpl<$Res>
    implements _$DomainTrackerHealthCopyWith<$Res> {
  __$DomainTrackerHealthCopyWithImpl(this._self, this._then);

  final _DomainTrackerHealth _self;
  final $Res Function(_DomainTrackerHealth) _then;

  /// Create a copy of DomainTrackerHealth
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fullyDownloaded = null,
    Object? requestHeaders = freezed,
    Object? responseHeaders = freezed,
    Object? rtt = freezed,
    Object? ttfb = freezed,
    Object? eoLogUuid = freezed,
    Object? eoCacheStatus = freezed,
    Object? receivedBytes = freezed,
    Object? isGlobal = freezed,
    Object? statusCode = freezed,
  }) {
    return _then(_DomainTrackerHealth(
      fullyDownloaded: null == fullyDownloaded
          ? _self.fullyDownloaded
          : fullyDownloaded // ignore: cast_nullable_to_non_nullable
              as bool,
      requestHeaders: freezed == requestHeaders
          ? _self._requestHeaders
          : requestHeaders // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      responseHeaders: freezed == responseHeaders
          ? _self._responseHeaders
          : responseHeaders // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      rtt: freezed == rtt
          ? _self.rtt
          : rtt // ignore: cast_nullable_to_non_nullable
              as Duration?,
      ttfb: freezed == ttfb
          ? _self.ttfb
          : ttfb // ignore: cast_nullable_to_non_nullable
              as Duration?,
      eoLogUuid: freezed == eoLogUuid
          ? _self.eoLogUuid
          : eoLogUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      eoCacheStatus: freezed == eoCacheStatus
          ? _self.eoCacheStatus
          : eoCacheStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      receivedBytes: freezed == receivedBytes
          ? _self.receivedBytes
          : receivedBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      isGlobal: freezed == isGlobal
          ? _self.isGlobal
          : isGlobal // ignore: cast_nullable_to_non_nullable
              as bool?,
      statusCode: freezed == statusCode
          ? _self.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
