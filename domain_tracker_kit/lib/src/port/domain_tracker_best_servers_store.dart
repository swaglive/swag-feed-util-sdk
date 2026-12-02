import '../model/domain_tracker_resource_result.dart';

abstract interface class DomainTrackerBestServersStore {
  Uri? getCachedFrontendUri();

  /// Replaces the snapshot. The consumer owns asynchronous persistence/errors.
  /// Invocation is synchronous; the kit does not await or guard a save.
  void saveBestResources(List<DomainTrackerResourceHealthyResult> results);
}
