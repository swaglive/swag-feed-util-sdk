import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../../repository/domain_tracker_repository.dart' as legacy;
import '../../repository/domain_tracker_resource_status_probe.dart';

/// Keeps record-based implementers working without changing transport ownership.
final class LegacyRepositoryAdapter implements kit.DomainTrackerRepository {
  const LegacyRepositoryAdapter(this.repository);

  final legacy.DomainTrackerRepository repository;

  static kit.DomainTrackerHealth _health(legacy.Health value) =>
      kit.DomainTrackerHealth(
        fullyDownloaded: value.fullyDownloaded,
        requestHeaders: value.requestHeaders,
        responseHeaders: value.responseHeaders,
        rtt: value.rtt,
        ttfb: value.ttfb,
        eoLogUuid: value.eoLogUuid,
        eoCacheStatus: value.eoCacheStatus,
        receivedBytes: value.receivedBytes,
      );

  @override
  Future<kit.DomainTrackerHealth> checkHealth() =>
      repository.checkHealth().then(_health);

  @override
  Future<String?> echo() => repository.echo();

  @override
  Future<List<String>> getResourceTypes({List<String>? labels}) =>
      repository.getResourceTypes(labels: labels);

  @override
  Future<List<kit.DomainTrackerResource>> getResourceList({
    int page = 1,
    int limit = 100,
    String? type,
    List<String>? labels,
    int? freshness,
  }) => repository.getResourceList(
    page: page,
    limit: limit,
    type: type,
    labels: labels,
    freshness: freshness,
  );

  @override
  Future<kit.DomainTrackerResource> updateResourceStatus({
    required String url,
    required kit.ResourceStatus status,
    Duration? rtt,
    Map<String, dynamic>? metadata,
  }) => repository.updateResourceStatus(
    url: url,
    status: status,
    rtt: rtt,
    metadata: metadata,
  );

  /// Status-reporting repositories hand the verdict to the kit; record-based
  /// ones keep judging health themselves.
  @override
  Future<kit.DomainTrackerHealth> checkResourceHealth({
    required Uri uri,
    required String httpMethod,
    int? rangeInBytes,
    Duration? maxMeasureDuration,
  }) => switch (repository) {
    final DomainTrackerResourceStatusProbe probe => probe.probeResourceHealth(
      uri: uri,
      httpMethod: httpMethod,
      rangeInBytes: rangeInBytes,
      maxMeasureDuration: maxMeasureDuration,
    ),
    _ =>
      repository
          .checkResourceHealth(
            uri: uri,
            httpMethod: httpMethod,
            rangeInBytes: rangeInBytes,
            maxMeasureDuration: maxMeasureDuration,
          )
          .then(_health),
  };
}
