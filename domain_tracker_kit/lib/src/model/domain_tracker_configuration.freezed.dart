// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'domain_tracker_configuration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DomainTrackerConfiguration {
  List<Uri> get servers;
  List<String>? get resourceLabels;

  /// Create a copy of DomainTrackerConfiguration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DomainTrackerConfigurationCopyWith<DomainTrackerConfiguration>
      get copyWith =>
          _$DomainTrackerConfigurationCopyWithImpl<DomainTrackerConfiguration>(
              this as DomainTrackerConfiguration, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DomainTrackerConfiguration &&
            const DeepCollectionEquality().equals(other.servers, servers) &&
            const DeepCollectionEquality()
                .equals(other.resourceLabels, resourceLabels));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(servers),
      const DeepCollectionEquality().hash(resourceLabels));

  @override
  String toString() {
    return 'DomainTrackerConfiguration(servers: $servers, resourceLabels: $resourceLabels)';
  }
}

/// @nodoc
abstract mixin class $DomainTrackerConfigurationCopyWith<$Res> {
  factory $DomainTrackerConfigurationCopyWith(DomainTrackerConfiguration value,
          $Res Function(DomainTrackerConfiguration) _then) =
      _$DomainTrackerConfigurationCopyWithImpl;
  @useResult
  $Res call({List<Uri> servers, List<String>? resourceLabels});
}

/// @nodoc
class _$DomainTrackerConfigurationCopyWithImpl<$Res>
    implements $DomainTrackerConfigurationCopyWith<$Res> {
  _$DomainTrackerConfigurationCopyWithImpl(this._self, this._then);

  final DomainTrackerConfiguration _self;
  final $Res Function(DomainTrackerConfiguration) _then;

  /// Create a copy of DomainTrackerConfiguration
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? servers = null,
    Object? resourceLabels = freezed,
  }) {
    return _then(DomainTrackerConfiguration(
      servers: null == servers
          ? _self.servers
          : servers // ignore: cast_nullable_to_non_nullable
              as List<Uri>,
      resourceLabels: freezed == resourceLabels
          ? _self.resourceLabels
          : resourceLabels // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DomainTrackerConfiguration].
extension DomainTrackerConfigurationPatterns on DomainTrackerConfiguration {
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
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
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
  TResult map<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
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
  TResult? mapOrNull<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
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
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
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
  TResult when<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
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
  TResult? whenOrNull<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
      case _:
        return null;
    }
  }
}

// dart format on
