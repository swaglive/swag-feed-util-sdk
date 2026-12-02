import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../compatibility/domain_tracker/legacy_logger_adapter.dart';
import '../compatibility/domain_tracker/legacy_repository_adapter.dart';
import '../model/domain_tracker_resource_measurement.dart';
import '../port/domain_tracker_logger.dart';
import '../repository/domain_tracker_repository.dart';

typedef DomainTrackerProcessIdProvider = String? Function();

/// Legacy measurement API; all measurement/status logic is owned by the kit.
class MeasureDomainTrackerResourceUseCase {
  MeasureDomainTrackerResourceUseCase({
    DomainTrackerLogger logger = const NoopDomainTrackerLogger(),
    DomainTrackerProcessIdProvider? processIdProvider,
  }) : _measure = kit.MeasureDomainTrackerResourceUseCase(
         eventSink: LegacyLoggerAdapter(logger),
         processIdProvider: processIdProvider,
       );

  final kit.MeasureDomainTrackerResourceUseCase _measure;

  Future<DomainTrackerResourceMeasurement> call({
    required DomainTrackerRepository repository,
    required Uri uri,
    required Uri healthCheckUri,
    required String httpMethod,
    int? rangeInBytes,
    Duration? measureDuration,
  }) async => _measure.call(
    repository: LegacyRepositoryAdapter(repository),
    context: kit.DomainTrackerOperationContext(),
    uri: uri,
    healthCheckUri: healthCheckUri,
    httpMethod: httpMethod,
    rangeInBytes: rangeInBytes,
    measureDuration: measureDuration,
  );
}
