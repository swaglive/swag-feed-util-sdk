import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../../use_case/find_domain_tracker_best_resource_use_case.dart'
    as legacy_best;
import '../../use_case/measure_domain_tracker_resource_use_case.dart'
    as legacy_measure;
import 'legacy_repository_adapter.dart';

// Preserve legacy subclass/mock overrides and the original repository identity.
// The kit still owns each algorithm; these adapters only translate call shapes.
final class LegacyMeasureResourceAdapter
    extends kit.MeasureDomainTrackerResourceUseCase {
  LegacyMeasureResourceAdapter(this._measure);

  final legacy_measure.MeasureDomainTrackerResourceUseCase _measure;

  @override
  Future<kit.DomainTrackerResourceMeasurement> call({
    required kit.DomainTrackerRepository repository,
    required kit.DomainTrackerOperationContext context,
    Uri? server,
    String? resourceType,
    required Uri uri,
    required Uri healthCheckUri,
    required String httpMethod,
    int? rangeInBytes,
    Duration? measureDuration,
  }) => _measure.call(
    repository: (repository as LegacyRepositoryAdapter).repository,
    uri: uri,
    healthCheckUri: healthCheckUri,
    httpMethod: httpMethod,
    rangeInBytes: rangeInBytes,
    measureDuration: measureDuration,
  );
}

final class LegacyBestResourceAdapter
    extends kit.FindDomainTrackerBestResourceUseCase {
  LegacyBestResourceAdapter(this._findBest)
    : super(measureResourceUseCase: kit.MeasureDomainTrackerResourceUseCase());

  final legacy_best.FindDomainTrackerBestResourceUseCase _findBest;

  @override
  Future<kit.DomainTrackerResourceResult> call({
    required String resourceType,
    required List<kit.DomainTrackerResource> resources,
    required kit.DomainTrackerRepository repository,
    Uri? server,
    required kit.DomainTrackerOperationContext context,
  }) => _findBest.call(
    resourceType: resourceType,
    resources: resources,
    repository: (repository as LegacyRepositoryAdapter).repository,
  );
}
