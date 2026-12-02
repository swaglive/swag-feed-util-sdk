import 'dart:async';

import '../exception/domain_tracker_exceptions.dart';
import '../model/domain_tracker_event.dart';
import '../model/domain_tracker_operation_context.dart';
import '../model/domain_tracker_resolution.dart';
import '../port/domain_tracker_event_sink.dart';
import '../repository/domain_tracker_repository.dart';

class FindDomainTrackerServerUseCase {
  FindDomainTrackerServerUseCase({
    required DomainTrackerRepositoryFactory repositoryFactory,
    DomainTrackerEventSink eventSink = const NoopDomainTrackerEventSink(),
  })  : _repositoryFactory = repositoryFactory,
        _eventSink = eventSink;

  final DomainTrackerRepositoryFactory _repositoryFactory;
  final DomainTrackerEventSink _eventSink;

  Future<DomainTrackerServerResolution> call({
    required List<Uri> servers,
    required DomainTrackerOperationContext context,
  }) async {
    if (servers.isEmpty) {
      throw const DomainTrackerServerNotFoundException(
        message: 'There is no config server define in env variable',
      );
    }
    final completer = Completer<DomainTrackerServerResolution>();
    unawaited(Future.wait<void>(servers.map((server) =>
        _repositoryFactory(server.host).checkHealth().then<void>((health) {
          _eventSink.emit(DomainTrackerEvent(
            context: context,
            kind: DomainTrackerEventKind.serverHealth,
            stage: DomainTrackerStage.server,
            outcome: DomainTrackerOutcome.success,
            diagnostic: DomainTrackerDiagnostic.serverHealthy,
            server: server,
            health: health,
          ));
          if (!completer.isCompleted) {
            final bypass = health.isGlobal == true;
            _eventSink.emit(DomainTrackerEvent(
              context: context,
              kind: DomainTrackerEventKind.serverSelection,
              stage: DomainTrackerStage.server,
              outcome: bypass
                  ? DomainTrackerOutcome.bypass
                  : DomainTrackerOutcome.success,
              diagnostic: bypass
                  ? DomainTrackerDiagnostic.globalBypass
                  : DomainTrackerDiagnostic.serverSelected,
              server: server,
            ));
            completer.complete(bypass
                ? const DomainTrackerServerResolution.bypassedForGlobalRegion()
                : DomainTrackerServerResolution.selected(server));
          }
        }).catchError((Object error, StackTrace stackTrace) {
          _eventSink.emit(DomainTrackerEvent(
            context: context,
            kind: DomainTrackerEventKind.serverHealth,
            stage: DomainTrackerStage.server,
            outcome: DomainTrackerOutcome.failure,
            diagnostic: DomainTrackerDiagnostic.serverHealthFailed,
            server: server,
            error: error,
            stackTrace: stackTrace,
          ));
        }))).whenComplete(() {
      if (!completer.isCompleted) {
        final failure = DomainTrackerServerNotFoundException(
          message: 'No healthy config server found, $servers',
          servers: servers,
        );
        // Settle even if the sink throws; its error still surfaces as uncaught.
        try {
          _eventSink.emit(DomainTrackerEvent(
            context: context,
            kind: DomainTrackerEventKind.serverSelection,
            stage: DomainTrackerStage.server,
            outcome: DomainTrackerOutcome.failure,
            diagnostic: DomainTrackerDiagnostic.serversExhausted,
            attemptedServers: servers,
            error: failure,
          ));
        } finally {
          completer.completeError(failure);
        }
      }
    }));
    return completer.future;
  }
}
