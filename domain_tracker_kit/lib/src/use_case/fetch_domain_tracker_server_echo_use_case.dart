import '../model/domain_tracker_event.dart';
import '../model/domain_tracker_operation_context.dart';
import '../port/domain_tracker_event_sink.dart';
import '../repository/domain_tracker_repository.dart';

class FetchDomainTrackerServerEchoUseCase {
  FetchDomainTrackerServerEchoUseCase({
    required DomainTrackerRepositoryFactory repositoryFactory,
    DomainTrackerEventSink eventSink = const NoopDomainTrackerEventSink(),
  })  : _repositoryFactory = repositoryFactory,
        _eventSink = eventSink;

  final DomainTrackerRepositoryFactory _repositoryFactory;
  final DomainTrackerEventSink _eventSink;

  /// Invocation may throw synchronously. Errors on the returned request become
  /// null; consumer callback exceptions remain observable at their call site.
  Future<String?> call(
      {required Uri domainTracker,
      required DomainTrackerOperationContext context}) {
    late Future<String?> request;
    try {
      request = _repositoryFactory(domainTracker.host).echo();
    } catch (error, stackTrace) {
      _failure(domainTracker, context, error, stackTrace);
      rethrow;
    }
    return request.then((echo) {
      _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.echo,
          stage: DomainTrackerStage.echo,
          outcome: DomainTrackerOutcome.success,
          server: domainTracker,
          echo: echo));
      return echo;
    }, onError: (Object error, StackTrace stackTrace) {
      _failure(domainTracker, context, error, stackTrace);
      return null;
    });
  }

  void _failure(Uri server, DomainTrackerOperationContext context, Object error,
          StackTrace stackTrace) =>
      _eventSink.emit(DomainTrackerEvent(
          context: context,
          kind: DomainTrackerEventKind.echo,
          stage: DomainTrackerStage.echo,
          outcome: DomainTrackerOutcome.failure,
          server: server,
          error: error,
          stackTrace: stackTrace));
}
