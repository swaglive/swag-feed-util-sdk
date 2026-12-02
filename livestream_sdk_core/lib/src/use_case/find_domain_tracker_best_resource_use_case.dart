import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../compatibility/domain_tracker/legacy_health_reporter_adapter.dart';
import '../compatibility/domain_tracker/legacy_logger_adapter.dart';
import '../compatibility/domain_tracker/legacy_repository_adapter.dart';
import '../compatibility/domain_tracker/legacy_use_case_adapters.dart';
import '../model/domain_tracker_resource.dart';
import '../model/domain_tracker_resource_result.dart';
import '../port/domain_tracker_health_reporter.dart';
import '../port/domain_tracker_logger.dart';
import '../repository/domain_tracker_repository.dart';
import 'measure_domain_tracker_resource_use_case.dart';

/// Preserves injectable legacy measurement overrides while sharing selection.
class FindDomainTrackerBestResourceUseCase {
  FindDomainTrackerBestResourceUseCase({
    required MeasureDomainTrackerResourceUseCase measureResourceUseCase,
    DomainTrackerHealthReporter healthReporter =
        const NoopDomainTrackerHealthReporter(),
    DomainTrackerLogger logger = const NoopDomainTrackerLogger(),
  }) : _findBest = kit.FindDomainTrackerBestResourceUseCase(
         measureResourceUseCase: LegacyMeasureResourceAdapter(
           measureResourceUseCase,
         ),
         healthReporter: LegacyHealthReporterAdapter(healthReporter),
         eventSink: LegacyLoggerAdapter(logger),
       );

  final kit.FindDomainTrackerBestResourceUseCase _findBest;

  Future<DomainTrackerResourceResult> call({
    required String resourceType,
    required List<DomainTrackerResource> resources,
    required DomainTrackerRepository repository,
  }) async => _findBest.call(
    resourceType: resourceType,
    resources: resources,
    repository: LegacyRepositoryAdapter(repository),
    context: kit.DomainTrackerOperationContext(),
  );
}
