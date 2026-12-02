import '../model/domain_tracker_event.dart';
import '../model/domain_tracker_resource_result.dart';

enum DomainTrackerLogLevel { debug, warning }

typedef DomainTrackerLogEntry = ({
  DomainTrackerLogLevel level,
  String message,
  Object? error,
  Map<String, dynamic>? context,
});

/// Optional, synchronous projection of historical SDK diagnostics.
///
/// This does not emit or sanitize logs. Consumers own the logging backend and
/// any app-specific projections; semantic events alone never become uploads.
DomainTrackerLogEntry? formatLegacyDomainTrackerLog(DomainTrackerEvent event) {
  switch (event.diagnostic) {
    case DomainTrackerDiagnostic.serverHealthy:
      return _debug('Found healthy config server: ${event.server}', context: {
        'rtt': event.health?.rtt,
        'responseHeaders': event.health?.responseHeaders,
      });
    case DomainTrackerDiagnostic.serverSelected:
      return _debug('Selected healthy config server: ${event.server}');
    case DomainTrackerDiagnostic.serverHealthFailed:
      return (
        level: DomainTrackerLogLevel.warning,
        message: 'Failed to check health of config server: ${event.server}',
        error: event.error,
        context: null,
      );
    case DomainTrackerDiagnostic.serversExhausted:
      return (
        level: DomainTrackerLogLevel.warning,
        message:
            'After all health checks, no healthy config server found, ${event.attemptedServers}',
        error: null,
        context: null,
      );
    case DomainTrackerDiagnostic.resourceListFailed:
      return _debug(
        'Failed to get resource list from config server ("${event.server?.host}") for type: ${event.resourceType}',
        error: event.error,
      );
    case DomainTrackerDiagnostic.resourceSelectionSummary:
      final summary = StringBuffer();
      for (final result in event.results ?? <DomainTrackerResourceResult>[]) {
        switch (result) {
          case DomainTrackerResourceHealthyResult(
              :final resourceType,
              :final resource,
              :final measurement,
            ):
            final attributes = [
              resource.uri.toString(),
              if (measurement?.rtt case final rtt?) 'rtt: $rtt',
              if (measurement?.eoLogUuid case final uuid?) 'eoLogUuid: $uuid',
              if (measurement?.eoCacheStatus case final status?)
                'eoCacheStatus: $status',
            ];
            summary.writeln(
              'Best [$resourceType] Resource Found: ${attributes.join(',')}',
            );
          case DomainTrackerResourceUnhealthyResult(:final resourceType):
            summary.writeln('Best [$resourceType] Resource Not Found');
        }
      }
      return _debug(summary.toString());
    case DomainTrackerDiagnostic.overridesSelected:
      return _debug('Remote config overrides: ${event.overrides}');
    case DomainTrackerDiagnostic.measurementSucceeded:
      final health = event.health;
      return _debug(
        'Measure RTT success for [${event.healthCheckUri}], rtt: ${health?.rtt}, ttfb: ${health?.ttfb}, eoLogUuid: ${health?.eoLogUuid}, eoCacheStatus: ${health?.eoCacheStatus}, receivedBytes: ${health?.receivedBytes}',
        context: {
          'processId': event.processId,
          'responseHeaders': health?.responseHeaders,
        },
      );
    case DomainTrackerDiagnostic.measurementFailed:
      return _debug(
        'Measure RTT for [${event.healthCheckUri}] failed, ${event.error}',
        context: {'processId': event.processId},
      );
    case DomainTrackerDiagnostic.statusUpdateFailed:
      return _debug(
        'Failed to update domain tracker resource status for [${event.resourceUri}]',
        error: event.error,
      );
    case DomainTrackerDiagnostic.healthReportFailed:
      return (
        level: DomainTrackerLogLevel.warning,
        message:
            'Failed to report domain tracker health for type: ${event.resourceType}',
        error: event.error,
        context: null,
      );
    case DomainTrackerDiagnostic.globalBypass:
    case null:
      return null;
  }
}

DomainTrackerLogEntry _debug(String message,
        {Object? error, Map<String, dynamic>? context}) =>
    (
      level: DomainTrackerLogLevel.debug,
      message: message,
      error: error,
      context: context,
    );
