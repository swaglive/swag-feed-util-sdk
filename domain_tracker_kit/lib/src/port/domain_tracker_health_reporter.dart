import '../model/domain_tracker_operation_context.dart';
import '../model/domain_tracker_resource_measurement.dart';

abstract interface class DomainTrackerHealthReporter {
  void reportHealthy({
    required DomainTrackerOperationContext context,
    required String resourceType,
    required List<DomainTrackerResourceMeasurement> measurements,
  });

  void reportUnhealthy({
    required DomainTrackerOperationContext context,
    required String resourceType,
    required List<DomainTrackerResourceMeasurement> measurements,
  });
}

final class NoopDomainTrackerHealthReporter
    implements DomainTrackerHealthReporter {
  const NoopDomainTrackerHealthReporter();

  @override
  void reportHealthy({
    required DomainTrackerOperationContext context,
    required String resourceType,
    required List<DomainTrackerResourceMeasurement> measurements,
  }) {}

  @override
  void reportUnhealthy({
    required DomainTrackerOperationContext context,
    required String resourceType,
    required List<DomainTrackerResourceMeasurement> measurements,
  }) {}
}
