import 'package:freezed_annotation/freezed_annotation.dart';

import 'domain_tracker_health.dart';
import 'domain_tracker_operation_context.dart';
import 'domain_tracker_resource_result.dart';

part 'domain_tracker_event.freezed.dart';

enum DomainTrackerEventKind {
  serverHealth,
  serverSelection,
  resourceTypes,
  resourceList,
  resourceSelection,
  measurement,
  statusUpdate,
  echo,
  resolution,
}

enum DomainTrackerStage {
  server,
  resources,
  measurement,
  statusUpdate,
  echo,
  resolution
}

enum DomainTrackerOutcome { success, failure, bypass }

/// Only these positions map to existing consumer logs. Additional semantic
/// events must not automatically become legacy logs or cloud uploads.
enum DomainTrackerDiagnostic {
  serverHealthy,
  serverHealthFailed,
  serverSelected,
  globalBypass,
  serversExhausted,
  resourceListFailed,
  resourceSelectionSummary,
  overridesSelected,
  measurementSucceeded,
  measurementFailed,
  statusUpdateFailed,

  /// A health reporter threw; logged so the error is not lost.
  healthReportFailed,
}

/// In-process diagnostics, not a cloud DTO. Consumers explicitly project and
/// sanitize URI queries, headers and errors; this type has no JSON serializer.
@Freezed(equal: true)
abstract class DomainTrackerEvent with _$DomainTrackerEvent {
  const factory DomainTrackerEvent({
    required DomainTrackerOperationContext context,
    required DomainTrackerEventKind kind,
    required DomainTrackerStage stage,
    required DomainTrackerOutcome outcome,
    DomainTrackerDiagnostic? diagnostic,
    Uri? server,
    String? resourceType,
    Uri? resourceUri,
    Uri? healthCheckUri,
    String? processId,
    DomainTrackerHealth? health,
    List<DomainTrackerResourceResult>? results,
    List<Uri>? attemptedServers,
    List<String>? resourceTypes,
    Map<String, String>? overrides,
    String? echo,
    Object? error,
    StackTrace? stackTrace,
  }) = _DomainTrackerEvent;
}
