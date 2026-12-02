import 'package:freezed_annotation/freezed_annotation.dart';

part 'domain_tracker_resource.freezed.dart';

enum ResourceStatus { available, unavailable }

@Freezed(equal: true)
abstract class DomainTrackerResource with _$DomainTrackerResource {
  const DomainTrackerResource._();

  const factory DomainTrackerResource({
    required String type,
    required Uri uri,
    required String healthCheckPath,
    required String healthCheckMethod,
    required int priority,
    required int score,
    DateTime? lastChecked,
    DateTime? createdAt,
    DomainTrackerResourceMetadata? metadata,
  }) = _DomainTrackerResource;

  Uri get healthCheckUri => uri.replace(path: healthCheckPath);
}

@Freezed(equal: true)
abstract class DomainTrackerResourceMetadata
    with _$DomainTrackerResourceMetadata {
  const factory DomainTrackerResourceMetadata({
    bool? skipHealthCheck,
    Map<String, String>? remoteConfigOverrides,
    DomainTrackerResourceHealthCheckConfig? healthCheckConfig,
  }) = _DomainTrackerResourceMetadata;
}

@Freezed(equal: true)
abstract class DomainTrackerResourceHealthCheckConfig
    with _$DomainTrackerResourceHealthCheckConfig {
  const factory DomainTrackerResourceHealthCheckConfig({
    int? rangeInBytes,
    Duration? measureDuration,
  }) = _DomainTrackerResourceHealthCheckConfig;
}
