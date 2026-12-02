import 'package:domain_tracker_kit/domain_tracker_kit.dart'
    show DomainTrackerHealth;

export 'package:domain_tracker_kit/domain_tracker_kit.dart'
    show DomainTrackerHealth;

/// Opt-in for a [DomainTrackerRepository] that reports the raw HTTP status, so
/// domain_tracker_kit owns the verdict: any 2xx is healthy and a 416 after a
/// Range request is reachable but ranked last.
///
/// The record-based `checkResourceHealth` keeps the legacy contract, where
/// completing means the repository already judged the resource healthy.
abstract interface class DomainTrackerResourceStatusProbe {
  /// Completes with [DomainTrackerHealth.statusCode] for any HTTP response.
  /// Errors when no response arrived, or when a 2xx body delivers no bytes
  /// within [maxMeasureDuration] (a stalled CDN is not usable).
  Future<DomainTrackerHealth> probeResourceHealth({
    required Uri uri,
    required String httpMethod,
    int? rangeInBytes,
    Duration? maxMeasureDuration,
  });
}
