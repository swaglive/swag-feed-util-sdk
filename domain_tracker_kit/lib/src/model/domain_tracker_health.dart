import 'package:freezed_annotation/freezed_annotation.dart';

part 'domain_tracker_health.freezed.dart';

/// Only consumer-supplied health data is populated; absent fields stay null.
@Freezed(equal: true)
abstract class DomainTrackerHealth with _$DomainTrackerHealth {
  const factory DomainTrackerHealth({
    required bool fullyDownloaded,
    Map<String, dynamic>? requestHeaders,
    Map<String, dynamic>? responseHeaders,
    Duration? rtt,
    Duration? ttfb,
    String? eoLogUuid,
    String? eoCacheStatus,
    int? receivedBytes,
    bool? isGlobal,

    /// Null keeps the legacy contract, where the consumer completes only for
    /// responses it already judged healthy.
    int? statusCode,
  }) = _DomainTrackerHealth;
}
