import 'dart:async';

import '../exception/domain_tracker_exceptions.dart';
import '../model/domain_tracker_event.dart';
import '../model/domain_tracker_health.dart';
import '../model/domain_tracker_operation_context.dart';
import '../model/domain_tracker_resource.dart';
import '../model/domain_tracker_resource_measurement.dart';
import '../port/domain_tracker_event_sink.dart';
import '../repository/domain_tracker_repository.dart';

class MeasureDomainTrackerResourceUseCase {
  MeasureDomainTrackerResourceUseCase({
    DomainTrackerEventSink eventSink = const NoopDomainTrackerEventSink(),
    DomainTrackerProcessIdProvider? processIdProvider,
  })  : _eventSink = eventSink,
        _processIdProvider = processIdProvider;

  final DomainTrackerEventSink _eventSink;
  final DomainTrackerProcessIdProvider? _processIdProvider;

  /// Standalone callers may omit unknown tracker/type attribution; orchestration
  /// supplies it when available. Missing attribution stays null in events.
  Future<DomainTrackerResourceMeasurement> call({
    required DomainTrackerRepository repository,
    required DomainTrackerOperationContext context,
    Uri? server,
    String? resourceType,
    required Uri uri,
    required Uri healthCheckUri,
    required String httpMethod,
    int? rangeInBytes,
    Duration? measureDuration,
  }) async {
    final processId = _processIdProvider?.call();
    var isHealthy = false;
    DomainTrackerHealth? health;
    try {
      health = await repository.checkResourceHealth(
        uri: healthCheckUri,
        httpMethod: httpMethod,
        rangeInBytes: rangeInBytes,
        maxMeasureDuration: measureDuration,
      );
      final rangeNotSatisfiable = _checkStatus(
        health,
        healthCheckUri: healthCheckUri,
        sentRange: rangeInBytes != null,
      );
      isHealthy = true;
      _eventSink.emit(DomainTrackerEvent(
        context: context,
        kind: DomainTrackerEventKind.measurement,
        stage: DomainTrackerStage.measurement,
        outcome: DomainTrackerOutcome.success,
        diagnostic: DomainTrackerDiagnostic.measurementSucceeded,
        server: server,
        resourceType: resourceType,
        resourceUri: uri,
        healthCheckUri: healthCheckUri,
        processId: processId,
        health: health,
      ));
      return DomainTrackerResourceMeasurement(
        uri: uri,
        isHealthy: true,
        rtt: health.rtt,
        eoLogUuid: health.eoLogUuid,
        eoCacheStatus: health.eoCacheStatus,
        debugMessage: rangeNotSatisfiable
            ? 'Measure RTT reachable for [$healthCheckUri] but range not satisfiable (416), rtt: ${health.rtt}, eoLogUuid: ${health.eoLogUuid}, eoCacheStatus: ${health.eoCacheStatus}'
            : 'Measure RTT success for [$healthCheckUri], rtt: ${health.rtt}, eoLogUuid: ${health.eoLogUuid}, eoCacheStatus: ${health.eoCacheStatus}, receivedBytes: ${health.receivedBytes}',
        receivedBytes: rangeNotSatisfiable ? 0 : health.receivedBytes,
        fullyDownloaded: !rangeNotSatisfiable && health.fullyDownloaded,
        rangeNotSatisfiable: rangeNotSatisfiable,
      );
    } catch (error, stackTrace) {
      _eventSink.emit(DomainTrackerEvent(
        context: context,
        kind: DomainTrackerEventKind.measurement,
        stage: DomainTrackerStage.measurement,
        outcome: DomainTrackerOutcome.failure,
        diagnostic: DomainTrackerDiagnostic.measurementFailed,
        server: server,
        resourceType: resourceType,
        resourceUri: uri,
        healthCheckUri: healthCheckUri,
        processId: processId,
        error: error,
        stackTrace: stackTrace,
      ));
      return DomainTrackerResourceMeasurement(
        uri: uri,
        isHealthy: false,
        rtt: Duration.zero,
        debugMessage: 'Measure RTT for [$healthCheckUri] failed, $error',
      );
    } finally {
      // Invocation stays outside a guard: a synchronous throw overrides the
      // measurement return, unlike an error on the already-returned Future.
      unawaited(repository.updateResourceStatus(
        url: uri.toString(),
        status:
            isHealthy ? ResourceStatus.available : ResourceStatus.unavailable,
        rtt: health?.rtt,
        metadata: {
          'processId': processId,
          'httpMethod': httpMethod,
          'requestHeaders': health?.requestHeaders,
          'responseHeaders': health?.responseHeaders,
        },
      ).then<void>((_) {
        _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.statusUpdate,
          stage: DomainTrackerStage.statusUpdate,
          outcome: DomainTrackerOutcome.success,
          server: server,
          resourceType: resourceType,
          resourceUri: uri,
          healthCheckUri: healthCheckUri,
          processId: processId,
        ));
      }).catchError((Object error, StackTrace stackTrace) {
        _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.statusUpdate,
          stage: DomainTrackerStage.statusUpdate,
          outcome: DomainTrackerOutcome.failure,
          diagnostic: DomainTrackerDiagnostic.statusUpdateFailed,
          server: server,
          resourceType: resourceType,
          resourceUri: uri,
          healthCheckUri: healthCheckUri,
          processId: processId,
          error: error,
          stackTrace: stackTrace,
        ));
      }));
    }
  }

  /// Returns whether the resource is reachable only because a CDN rejected the
  /// throughput Range (416); throws for any other non-2xx status.
  static bool _checkStatus(
    DomainTrackerHealth health, {
    required Uri healthCheckUri,
    required bool sentRange,
  }) {
    final statusCode = health.statusCode;
    if (statusCode == null || (statusCode >= 200 && statusCode < 300)) {
      return false;
    }
    if (statusCode == _rangeNotSatisfiable && sentRange) return true;
    throw DomainTrackerResourceStatusException(
      statusCode: statusCode,
      uri: healthCheckUri,
      eoLogUuid: health.eoLogUuid,
      eoCacheStatus: health.eoCacheStatus,
    );
  }

  static const int _rangeNotSatisfiable = 416;
}
