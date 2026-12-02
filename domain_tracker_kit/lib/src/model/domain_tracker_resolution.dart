import 'package:freezed_annotation/freezed_annotation.dart';

import 'selected_domain_tracker_resources.dart';

part 'domain_tracker_resolution.freezed.dart';

@Freezed(equal: true)
sealed class DomainTrackerServerResolution
    with _$DomainTrackerServerResolution {
  const factory DomainTrackerServerResolution.selected(Uri server) =
      TrackerServerSelected;

  const factory DomainTrackerServerResolution.bypassedForGlobalRegion() =
      TrackerBypassedForGlobalRegion;
}

/// Bypass is distinct from an empty resolved selection and must not save cache.
/// Failures remain exceptions, not additional success-union variants.
@Freezed(equal: true)
sealed class DomainTrackerResolution with _$DomainTrackerResolution {
  const factory DomainTrackerResolution.resolved(
      SelectedDomainTrackerResources resources) = DomainTrackerResolved;

  const factory DomainTrackerResolution.bypassedForGlobalRegion() =
      DomainTrackerBypassedForGlobalRegion;
}
