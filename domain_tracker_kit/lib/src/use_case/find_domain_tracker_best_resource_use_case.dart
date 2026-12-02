import 'dart:async';

import '../model/domain_tracker_event.dart';
import '../model/domain_tracker_operation_context.dart';
import '../model/domain_tracker_resource.dart';
import '../model/domain_tracker_resource_measurement.dart';
import '../model/domain_tracker_resource_result.dart';
import '../port/domain_tracker_event_sink.dart';
import '../port/domain_tracker_health_reporter.dart';
import '../repository/domain_tracker_repository.dart';
import 'measure_domain_tracker_resource_use_case.dart';

class FindDomainTrackerBestResourceUseCase {
  FindDomainTrackerBestResourceUseCase({
    required MeasureDomainTrackerResourceUseCase measureResourceUseCase,
    DomainTrackerHealthReporter healthReporter =
        const NoopDomainTrackerHealthReporter(),
    DomainTrackerEventSink eventSink = const NoopDomainTrackerEventSink(),
  })  : _measureResourceUseCase = measureResourceUseCase,
        _healthReporter = healthReporter,
        _eventSink = eventSink;

  final MeasureDomainTrackerResourceUseCase _measureResourceUseCase;
  final DomainTrackerHealthReporter _healthReporter;
  final DomainTrackerEventSink _eventSink;

  Future<DomainTrackerResourceResult> call({
    required String resourceType,
    required List<DomainTrackerResource> resources,
    required DomainTrackerRepository repository,
    Uri? server,
    required DomainTrackerOperationContext context,
  }) async {
    final first = resources.firstOrNull;
    if (first != null && first.metadata?.skipHealthCheck == true) {
      return DomainTrackerResourceResult.healthy(
          resourceType: resourceType, resource: first, measurement: null);
    }
    final fullyDownloaded = <DomainTrackerResourceMeasurement>[];
    final partial = <DomainTrackerResourceMeasurement>[];
    final rangeNotSatisfiable = <DomainTrackerResourceMeasurement>[];
    final unhealthy = <DomainTrackerResourceMeasurement>[];
    final completer = Completer<DomainTrackerResourceResult>();
    final tasks = resources.map((resource) async {
      final measurement = await _measureResourceUseCase.call(
        repository: repository,
        context: context,
        server: server,
        resourceType: resourceType,
        uri: resource.uri,
        healthCheckUri: resource.healthCheckUri,
        httpMethod: resource.healthCheckMethod,
        rangeInBytes: resource.metadata?.healthCheckConfig?.rangeInBytes,
        measureDuration: resource.metadata?.healthCheckConfig?.measureDuration,
      );
      if (measurement.fullyDownloaded) {
        fullyDownloaded.add(measurement);
        if (!completer.isCompleted) {
          completer.complete(DomainTrackerResourceResult.healthy(
              resourceType: resourceType,
              resource: resource,
              measurement: measurement));
        }
      } else if (measurement.rangeNotSatisfiable) {
        rangeNotSatisfiable.add(measurement);
      } else if (measurement.receivedBytes != null &&
          measurement.receivedBytes! > 0) {
        partial.add(measurement);
      } else {
        unhealthy.add(measurement);
      }
    }).toList();

    // Reporters run before completion; a throwing reporter is emitted as a
    // failure event and never leaves the result pending. Resolution does not
    // drain this background work.
    unawaited(Future.wait<void>(tasks).whenComplete(() {
      final healthy = [
        ...fullyDownloaded,
        ...partial
          ..sort(
              (a, b) => (b.receivedBytes ?? 0).compareTo(a.receivedBytes ?? 0)),
        ...rangeNotSatisfiable..sort(_byRttNullsLast),
      ];
      final DomainTrackerResourceResult result;
      if (healthy.isEmpty) {
        result =
            DomainTrackerResourceResult.unhealthy(resourceType: resourceType);
      } else {
        final best = healthy.first;
        final resource = resources.firstWhere(
            (resource) => resource.uri == best.uri,
            orElse: () => resources.first);
        result = DomainTrackerResourceResult.healthy(
            resourceType: resourceType, resource: resource, measurement: best);
      }
      try {
        _report(
            context,
            server,
            resourceType,
            () => _healthReporter.reportHealthy(
                context: context,
                resourceType: resourceType,
                measurements: healthy));
        _report(
            context,
            server,
            resourceType,
            () => _healthReporter.reportUnhealthy(
                context: context,
                resourceType: resourceType,
                measurements: unhealthy));
      } finally {
        // A throwing event sink still surfaces as an uncaught error, after completion.
        if (!completer.isCompleted) completer.complete(result);
      }
    }));
    return completer.future;
  }

  void _report(DomainTrackerOperationContext context, Uri? server,
      String resourceType, void Function() report) {
    try {
      report();
    } catch (error, stackTrace) {
      _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.resourceSelection,
          stage: DomainTrackerStage.resources,
          outcome: DomainTrackerOutcome.failure,
          diagnostic: DomainTrackerDiagnostic.healthReportFailed,
          server: server,
          resourceType: resourceType,
          error: error,
          stackTrace: stackTrace));
    }
  }

  static int _byRttNullsLast(
      DomainTrackerResourceMeasurement a, DomainTrackerResourceMeasurement b) {
    final aRtt = a.rtt;
    final bRtt = b.rtt;
    if (aRtt == null) return bRtt == null ? 0 : 1;
    if (bRtt == null) return -1;
    return aRtt.compareTo(bRtt);
  }
}
