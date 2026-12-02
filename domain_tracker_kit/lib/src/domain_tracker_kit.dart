import 'dart:async';

import 'domain_tracker_pipeline.dart';
import 'exception/domain_tracker_exceptions.dart';
import 'model/domain_tracker_configuration.dart';
import 'model/domain_tracker_event.dart';
import 'model/domain_tracker_operation_context.dart';
import 'model/domain_tracker_resolution.dart';
import 'model/selected_domain_tracker_resources.dart';
import 'port/domain_tracker_best_servers_store.dart';
import 'port/domain_tracker_echo_reporter.dart';
import 'port/domain_tracker_event_sink.dart';
import 'port/domain_tracker_health_reporter.dart';
import 'repository/domain_tracker_repository.dart';
import 'use_case/find_domain_tracker_best_resource_use_case.dart';
import 'use_case/fetch_domain_tracker_server_echo_use_case.dart';
import 'use_case/find_domain_tracker_resource_use_case.dart';
import 'use_case/find_domain_tracker_server_use_case.dart';
import 'use_case/measure_domain_tracker_resource_use_case.dart';

/// Owns no clients, global state, timers or subscriptions. Consumers keep its
/// injected dependencies alive while work continues beyond an early result.
final class DomainTrackerKit implements DomainTrackerPipeline {
  DomainTrackerKit({
    required DomainTrackerConfiguration configuration,
    required DomainTrackerRepositoryFactory repositoryFactory,
    DomainTrackerBestServersStore? bestServersStore,
    DomainTrackerEventSink eventSink = const NoopDomainTrackerEventSink(),
    DomainTrackerHealthReporter healthReporter =
        const NoopDomainTrackerHealthReporter(),
    DomainTrackerEchoReporter? echoReporter,
    DomainTrackerProcessIdProvider? processIdProvider,
  })  : _configuration = configuration,
        _repositoryFactory = repositoryFactory,
        _bestServersStore = bestServersStore,
        _eventSink = eventSink,
        _echoReporter = echoReporter,
        _findServer = FindDomainTrackerServerUseCase(
            repositoryFactory: repositoryFactory, eventSink: eventSink),
        _findBest = FindDomainTrackerBestResourceUseCase(
            measureResourceUseCase: MeasureDomainTrackerResourceUseCase(
                eventSink: eventSink, processIdProvider: processIdProvider),
            healthReporter: healthReporter,
            eventSink: eventSink);

  final DomainTrackerConfiguration _configuration;
  final DomainTrackerRepositoryFactory _repositoryFactory;
  final DomainTrackerBestServersStore? _bestServersStore;
  final DomainTrackerEventSink _eventSink;
  final DomainTrackerEchoReporter? _echoReporter;
  final FindDomainTrackerServerUseCase _findServer;
  final FindDomainTrackerBestResourceUseCase _findBest;

  @override
  DomainTrackerOperationContext createOperationContext() =>
      DomainTrackerOperationContext();

  @override
  Future<DomainTrackerServerResolution> findServer(
          {required DomainTrackerOperationContext context}) =>
      _findServer.call(servers: _configuration.servers, context: context);

  @override
  void startEcho(
      {required Uri server, required DomainTrackerOperationContext context}) {
    final reporter = _echoReporter;
    if (reporter == null) return;
    unawaited(FetchDomainTrackerServerEchoUseCase(
            repositoryFactory: _repositoryFactory, eventSink: _eventSink)
        .call(domainTracker: server, context: context)
        .then<void>((echo) =>
            reporter.reportEcho(context: context, server: server, echo: echo)));
  }

  @override
  Future<SelectedDomainTrackerResources> findResources(
          {required Uri server,
          required DomainTrackerOperationContext context}) =>
      FindDomainTrackerResourceUseCase(
        domainTracker: server,
        repository: _repositoryFactory(server.host),
        bestResourceUseCase: _findBest,
        bestServersStore: _bestServersStore,
        eventSink: _eventSink,
      ).call(context: context, labels: _configuration.resourceLabels);

  @override
  Future<DomainTrackerResolution> resolveSelectedResources() async {
    final context = createOperationContext();
    Uri? server;
    late DomainTrackerResolution resolution;
    try {
      switch (await findServer(context: context)) {
        case TrackerBypassedForGlobalRegion():
          resolution = const DomainTrackerResolution.bypassedForGlobalRegion();
        case TrackerServerSelected(server: final selectedServer):
          server = selectedServer;
          startEcho(server: selectedServer, context: context);
          resolution = DomainTrackerResolution.resolved(
              await findResources(server: selectedServer, context: context));
      }
    } catch (error, stackTrace) {
      _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.resolution,
          stage: DomainTrackerStage.resolution,
          outcome: DomainTrackerOutcome.failure,
          server: server,
          attemptedServers: error is DomainTrackerServerNotFoundException
              ? error.servers ?? _configuration.servers
              : null,
          resourceTypes: error is HealthyResourceNotFoundException
              ? error.resourceTypes
              : null,
          error: error,
          stackTrace: stackTrace));
      rethrow;
    }
    _eventSink.emit(DomainTrackerEvent(
        context: context,
        kind: DomainTrackerEventKind.resolution,
        stage: DomainTrackerStage.resolution,
        outcome: resolution is DomainTrackerBypassedForGlobalRegion
            ? DomainTrackerOutcome.bypass
            : DomainTrackerOutcome.success,
        server: server));
    return resolution;
  }
}
