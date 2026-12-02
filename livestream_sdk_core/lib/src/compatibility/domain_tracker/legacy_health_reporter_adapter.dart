import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../../port/domain_tracker_health_reporter.dart' as legacy;

final class LegacyHealthReporterAdapter
    implements kit.DomainTrackerHealthReporter {
  const LegacyHealthReporterAdapter(this._reporter);

  final legacy.DomainTrackerHealthReporter _reporter;

  @override
  void reportHealthy({
    required kit.DomainTrackerOperationContext context,
    required String resourceType,
    required List<kit.DomainTrackerResourceMeasurement> measurements,
  }) => _reporter.reportHealthy(
    resourceType: resourceType,
    measurements: measurements,
  );

  @override
  void reportUnhealthy({
    required kit.DomainTrackerOperationContext context,
    required String resourceType,
    required List<kit.DomainTrackerResourceMeasurement> measurements,
  }) => _reporter.reportUnhealthy(
    resourceType: resourceType,
    measurements: measurements,
  );
}
