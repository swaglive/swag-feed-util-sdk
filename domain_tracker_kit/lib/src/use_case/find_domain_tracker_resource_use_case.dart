import '../exception/domain_tracker_exceptions.dart';
import '../model/domain_tracker_event.dart';
import '../model/domain_tracker_operation_context.dart';
import '../model/domain_tracker_resource.dart';
import '../model/domain_tracker_resource_result.dart';
import '../model/selected_domain_tracker_resources.dart';
import '../port/domain_tracker_best_servers_store.dart';
import '../port/domain_tracker_event_sink.dart';
import '../repository/domain_tracker_repository.dart';
import 'find_domain_tracker_best_resource_use_case.dart';

class FindDomainTrackerResourceUseCase {
  FindDomainTrackerResourceUseCase({
    required this.domainTracker,
    required DomainTrackerRepository repository,
    required FindDomainTrackerBestResourceUseCase bestResourceUseCase,
    DomainTrackerBestServersStore? bestServersStore,
    DomainTrackerEventSink eventSink = const NoopDomainTrackerEventSink(),
  })  : _repository = repository,
        _bestResourceUseCase = bestResourceUseCase,
        _bestServersStore = bestServersStore,
        _eventSink = eventSink;

  final Uri domainTracker;
  final DomainTrackerRepository _repository;
  final FindDomainTrackerBestResourceUseCase _bestResourceUseCase;
  final DomainTrackerBestServersStore? _bestServersStore;
  final DomainTrackerEventSink _eventSink;

  Future<SelectedDomainTrackerResources> call({
    required DomainTrackerOperationContext context,
    List<String>? labels,
  }) async {
    late List<String> types;
    try {
      types = await _repository.getResourceTypes(labels: labels);
    } catch (error, stackTrace) {
      _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.resourceTypes,
          stage: DomainTrackerStage.resources,
          outcome: DomainTrackerOutcome.failure,
          server: domainTracker,
          error: error,
          stackTrace: stackTrace));
      rethrow;
    }
    _eventSink.emit(DomainTrackerEvent(
        context: context,
        kind: DomainTrackerEventKind.resourceTypes,
        stage: DomainTrackerStage.resources,
        outcome: DomainTrackerOutcome.success,
        server: domainTracker,
        resourceTypes: types));
    final lists = await Future.wait(
        types.map((type) => _fetchList(type, labels, context)));
    final groups = <String, Map<int, List<DomainTrackerResource>>>{};
    for (final (index, type) in types.indexed) {
      final byPriority = <int, List<DomainTrackerResource>>{};
      for (final resource in lists[index]) {
        byPriority.putIfAbsent(resource.priority, () => []).add(resource);
      }
      groups[type] = byPriority;
    }
    final emptyTypes = groups.entries
        .where((entry) => entry.value.isEmpty)
        .map((entry) => entry.key)
        .toList();
    if (emptyTypes.isNotEmpty) {
      throw HealthyResourceNotFoundException(
          code: HealthyResourceNotFoundException.codeServerResourceNotFound,
          message:
              'Cannot get server resources from config server ("${domainTracker.host}") for [${emptyTypes.join(', ')}]',
          resourceTypes: emptyTypes);
    }
    final results = await Future.wait(types.map((type) async {
      final group = groups[type];
      if (group != null && group.isNotEmpty) {
        final priorities = group.keys.toList()..sort();
        for (final priority in priorities) {
          final result = await _bestResourceUseCase.call(
              resourceType: type,
              resources: group[priority] ?? [],
              repository: _repository,
              server: domainTracker,
              context: context);
          if (result is DomainTrackerResourceHealthyResult) return result;
        }
      }
      return DomainTrackerResourceUnhealthyResult(resourceType: type);
    }));
    final bestResults = <DomainTrackerResourceHealthyResult>[];
    final missingTypes = <String>[];
    DomainTrackerResource? frontend;
    for (final result in results) {
      switch (result) {
        case DomainTrackerResourceHealthyResult(:final resource):
          bestResults.add(result);
          if (resource.type == 'frontend') frontend = resource;
        case DomainTrackerResourceUnhealthyResult(:final resourceType):
          missingTypes.add(resourceType);
      }
    }
    _eventSink.emit(DomainTrackerEvent(
        context: context,
        kind: DomainTrackerEventKind.resourceSelection,
        stage: DomainTrackerStage.resources,
        outcome: missingTypes.isEmpty
            ? DomainTrackerOutcome.success
            : DomainTrackerOutcome.failure,
        diagnostic: DomainTrackerDiagnostic.resourceSelectionSummary,
        server: domainTracker,
        results: results,
        resourceTypes: missingTypes));
    if (missingTypes.isNotEmpty) {
      throw HealthyResourceNotFoundException(
          code: HealthyResourceNotFoundException.codeHealthyResourceNotFound,
          message:
              'Can not find healthy resource, type is [${missingTypes.join(', ')}]',
          resourceTypes: missingTypes);
    }
    final cachedFrontend = _bestServersStore?.getCachedFrontendUri();
    _bestServersStore?.saveBestResources(bestResults);
    final overrides = <String, String>{};
    for (final result in bestResults) {
      overrides.addAll(result.resource.metadata?.remoteConfigOverrides ?? {});
    }
    _eventSink.emit(DomainTrackerEvent(
        context: context,
        kind: DomainTrackerEventKind.resourceSelection,
        stage: DomainTrackerStage.resources,
        outcome: DomainTrackerOutcome.success,
        diagnostic: DomainTrackerDiagnostic.overridesSelected,
        server: domainTracker,
        overrides: overrides));
    return SelectedDomainTrackerResources(
        uris: {
          for (final result in bestResults)
            result.resource.type: result.resource.uri
        },
        overrideRemoteConfigs: overrides,
        isFrontendChanged: frontend?.uri != cachedFrontend);
  }

  // Not async: a synchronous repository throw must stop starting later list
  // requests, whereas a Future error becomes an empty list after all are started.
  Future<List<DomainTrackerResource>> _fetchList(String type,
      List<String>? labels, DomainTrackerOperationContext context) {
    late Future<List<DomainTrackerResource>> request;
    try {
      request = _repository.getResourceList(type: type, labels: labels);
    } catch (error, stackTrace) {
      _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.resourceList,
          stage: DomainTrackerStage.resources,
          outcome: DomainTrackerOutcome.failure,
          server: domainTracker,
          resourceType: type,
          error: error,
          stackTrace: stackTrace));
      rethrow;
    }
    return request.then((resources) {
      _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.resourceList,
          stage: DomainTrackerStage.resources,
          outcome: DomainTrackerOutcome.success,
          server: domainTracker,
          resourceType: type));
      return resources;
    }, onError: (Object error, StackTrace stackTrace) {
      _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.resourceList,
          stage: DomainTrackerStage.resources,
          outcome: DomainTrackerOutcome.failure,
          diagnostic: DomainTrackerDiagnostic.resourceListFailed,
          server: domainTracker,
          resourceType: type,
          error: error,
          stackTrace: stackTrace));
      return <DomainTrackerResource>[];
    });
  }
}
