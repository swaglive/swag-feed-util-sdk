import '../model/domain_tracker_health.dart';
import '../model/domain_tracker_resource.dart';

/// Factories receive hosts, preserving existing consumer HTTPS/client policies.
typedef DomainTrackerRepositoryFactory = DomainTrackerRepository Function(
    String host);

abstract interface class DomainTrackerRepository {
  Future<DomainTrackerHealth> checkHealth();

  Future<String?> echo();

  Future<List<String>> getResourceTypes({List<String>? labels});

  Future<List<DomainTrackerResource>> getResourceList({
    int page = 1,
    int limit = 100,
    String? type,
    List<String>? labels,
    int? freshness,
  });

  Future<DomainTrackerResource> updateResourceStatus({
    required String url,
    required ResourceStatus status,
    Duration? rtt,
    Map<String, dynamic>? metadata,
  });

  Future<DomainTrackerHealth> checkResourceHealth({
    required Uri uri,
    required String httpMethod,
    int? rangeInBytes,
    Duration? maxMeasureDuration,
  });
}
