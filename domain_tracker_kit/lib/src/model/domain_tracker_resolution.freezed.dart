// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'domain_tracker_resolution.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DomainTrackerServerResolution {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DomainTrackerServerResolution);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DomainTrackerServerResolution()';
  }
}

/// @nodoc
class $DomainTrackerServerResolutionCopyWith<$Res> {
  $DomainTrackerServerResolutionCopyWith(DomainTrackerServerResolution _,
      $Res Function(DomainTrackerServerResolution) __);
}

/// Adds pattern-matching-related methods to [DomainTrackerServerResolution].
extension DomainTrackerServerResolutionPatterns
    on DomainTrackerServerResolution {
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
    TResult Function(TrackerServerSelected value)? selected,
    TResult Function(TrackerBypassedForGlobalRegion value)?
        bypassedForGlobalRegion,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TrackerServerSelected() when selected != null:
        return selected(_that);
      case TrackerBypassedForGlobalRegion()
          when bypassedForGlobalRegion != null:
        return bypassedForGlobalRegion(_that);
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
    required TResult Function(TrackerServerSelected value) selected,
    required TResult Function(TrackerBypassedForGlobalRegion value)
        bypassedForGlobalRegion,
  }) {
    final _that = this;
    switch (_that) {
      case TrackerServerSelected():
        return selected(_that);
      case TrackerBypassedForGlobalRegion():
        return bypassedForGlobalRegion(_that);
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
    TResult? Function(TrackerServerSelected value)? selected,
    TResult? Function(TrackerBypassedForGlobalRegion value)?
        bypassedForGlobalRegion,
  }) {
    final _that = this;
    switch (_that) {
      case TrackerServerSelected() when selected != null:
        return selected(_that);
      case TrackerBypassedForGlobalRegion()
          when bypassedForGlobalRegion != null:
        return bypassedForGlobalRegion(_that);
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
    TResult Function(Uri server)? selected,
    TResult Function()? bypassedForGlobalRegion,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case TrackerServerSelected() when selected != null:
        return selected(_that.server);
      case TrackerBypassedForGlobalRegion()
          when bypassedForGlobalRegion != null:
        return bypassedForGlobalRegion();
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
    required TResult Function(Uri server) selected,
    required TResult Function() bypassedForGlobalRegion,
  }) {
    final _that = this;
    switch (_that) {
      case TrackerServerSelected():
        return selected(_that.server);
      case TrackerBypassedForGlobalRegion():
        return bypassedForGlobalRegion();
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
    TResult? Function(Uri server)? selected,
    TResult? Function()? bypassedForGlobalRegion,
  }) {
    final _that = this;
    switch (_that) {
      case TrackerServerSelected() when selected != null:
        return selected(_that.server);
      case TrackerBypassedForGlobalRegion()
          when bypassedForGlobalRegion != null:
        return bypassedForGlobalRegion();
      case _:
        return null;
    }
  }
}

/// @nodoc

class TrackerServerSelected implements DomainTrackerServerResolution {
  const TrackerServerSelected(this.server);

  final Uri server;

  /// Create a copy of DomainTrackerServerResolution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TrackerServerSelectedCopyWith<TrackerServerSelected> get copyWith =>
      _$TrackerServerSelectedCopyWithImpl<TrackerServerSelected>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrackerServerSelected &&
            (identical(other.server, server) || other.server == server));
  }

  @override
  int get hashCode => Object.hash(runtimeType, server);

  @override
  String toString() {
    return 'DomainTrackerServerResolution.selected(server: $server)';
  }
}

/// @nodoc
abstract mixin class $TrackerServerSelectedCopyWith<$Res>
    implements $DomainTrackerServerResolutionCopyWith<$Res> {
  factory $TrackerServerSelectedCopyWith(TrackerServerSelected value,
          $Res Function(TrackerServerSelected) _then) =
      _$TrackerServerSelectedCopyWithImpl;
  @useResult
  $Res call({Uri server});
}

/// @nodoc
class _$TrackerServerSelectedCopyWithImpl<$Res>
    implements $TrackerServerSelectedCopyWith<$Res> {
  _$TrackerServerSelectedCopyWithImpl(this._self, this._then);

  final TrackerServerSelected _self;
  final $Res Function(TrackerServerSelected) _then;

  /// Create a copy of DomainTrackerServerResolution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? server = null,
  }) {
    return _then(TrackerServerSelected(
      null == server
          ? _self.server
          : server // ignore: cast_nullable_to_non_nullable
              as Uri,
    ));
  }
}

/// @nodoc

class TrackerBypassedForGlobalRegion implements DomainTrackerServerResolution {
  const TrackerBypassedForGlobalRegion();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrackerBypassedForGlobalRegion);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DomainTrackerServerResolution.bypassedForGlobalRegion()';
  }
}

/// @nodoc
mixin _$DomainTrackerResolution {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DomainTrackerResolution);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DomainTrackerResolution()';
  }
}

/// @nodoc
class $DomainTrackerResolutionCopyWith<$Res> {
  $DomainTrackerResolutionCopyWith(
      DomainTrackerResolution _, $Res Function(DomainTrackerResolution) __);
}

/// Adds pattern-matching-related methods to [DomainTrackerResolution].
extension DomainTrackerResolutionPatterns on DomainTrackerResolution {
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
    TResult Function(DomainTrackerResolved value)? resolved,
    TResult Function(DomainTrackerBypassedForGlobalRegion value)?
        bypassedForGlobalRegion,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DomainTrackerResolved() when resolved != null:
        return resolved(_that);
      case DomainTrackerBypassedForGlobalRegion()
          when bypassedForGlobalRegion != null:
        return bypassedForGlobalRegion(_that);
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
    required TResult Function(DomainTrackerResolved value) resolved,
    required TResult Function(DomainTrackerBypassedForGlobalRegion value)
        bypassedForGlobalRegion,
  }) {
    final _that = this;
    switch (_that) {
      case DomainTrackerResolved():
        return resolved(_that);
      case DomainTrackerBypassedForGlobalRegion():
        return bypassedForGlobalRegion(_that);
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
    TResult? Function(DomainTrackerResolved value)? resolved,
    TResult? Function(DomainTrackerBypassedForGlobalRegion value)?
        bypassedForGlobalRegion,
  }) {
    final _that = this;
    switch (_that) {
      case DomainTrackerResolved() when resolved != null:
        return resolved(_that);
      case DomainTrackerBypassedForGlobalRegion()
          when bypassedForGlobalRegion != null:
        return bypassedForGlobalRegion(_that);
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
    TResult Function(SelectedDomainTrackerResources resources)? resolved,
    TResult Function()? bypassedForGlobalRegion,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DomainTrackerResolved() when resolved != null:
        return resolved(_that.resources);
      case DomainTrackerBypassedForGlobalRegion()
          when bypassedForGlobalRegion != null:
        return bypassedForGlobalRegion();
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
    required TResult Function(SelectedDomainTrackerResources resources)
        resolved,
    required TResult Function() bypassedForGlobalRegion,
  }) {
    final _that = this;
    switch (_that) {
      case DomainTrackerResolved():
        return resolved(_that.resources);
      case DomainTrackerBypassedForGlobalRegion():
        return bypassedForGlobalRegion();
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
    TResult? Function(SelectedDomainTrackerResources resources)? resolved,
    TResult? Function()? bypassedForGlobalRegion,
  }) {
    final _that = this;
    switch (_that) {
      case DomainTrackerResolved() when resolved != null:
        return resolved(_that.resources);
      case DomainTrackerBypassedForGlobalRegion()
          when bypassedForGlobalRegion != null:
        return bypassedForGlobalRegion();
      case _:
        return null;
    }
  }
}

/// @nodoc

class DomainTrackerResolved implements DomainTrackerResolution {
  const DomainTrackerResolved(this.resources);

  final SelectedDomainTrackerResources resources;

  /// Create a copy of DomainTrackerResolution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DomainTrackerResolvedCopyWith<DomainTrackerResolved> get copyWith =>
      _$DomainTrackerResolvedCopyWithImpl<DomainTrackerResolved>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DomainTrackerResolved &&
            (identical(other.resources, resources) ||
                other.resources == resources));
  }

  @override
  int get hashCode => Object.hash(runtimeType, resources);

  @override
  String toString() {
    return 'DomainTrackerResolution.resolved(resources: $resources)';
  }
}

/// @nodoc
abstract mixin class $DomainTrackerResolvedCopyWith<$Res>
    implements $DomainTrackerResolutionCopyWith<$Res> {
  factory $DomainTrackerResolvedCopyWith(DomainTrackerResolved value,
          $Res Function(DomainTrackerResolved) _then) =
      _$DomainTrackerResolvedCopyWithImpl;
  @useResult
  $Res call({SelectedDomainTrackerResources resources});

  $SelectedDomainTrackerResourcesCopyWith<$Res> get resources;
}

/// @nodoc
class _$DomainTrackerResolvedCopyWithImpl<$Res>
    implements $DomainTrackerResolvedCopyWith<$Res> {
  _$DomainTrackerResolvedCopyWithImpl(this._self, this._then);

  final DomainTrackerResolved _self;
  final $Res Function(DomainTrackerResolved) _then;

  /// Create a copy of DomainTrackerResolution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? resources = null,
  }) {
    return _then(DomainTrackerResolved(
      null == resources
          ? _self.resources
          : resources // ignore: cast_nullable_to_non_nullable
              as SelectedDomainTrackerResources,
    ));
  }

  /// Create a copy of DomainTrackerResolution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SelectedDomainTrackerResourcesCopyWith<$Res> get resources {
    return $SelectedDomainTrackerResourcesCopyWith<$Res>(_self.resources,
        (value) {
      return _then(_self.copyWith(resources: value));
    });
  }
}

/// @nodoc

class DomainTrackerBypassedForGlobalRegion implements DomainTrackerResolution {
  const DomainTrackerBypassedForGlobalRegion();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DomainTrackerBypassedForGlobalRegion);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DomainTrackerResolution.bypassedForGlobalRegion()';
  }
}

// dart format on
