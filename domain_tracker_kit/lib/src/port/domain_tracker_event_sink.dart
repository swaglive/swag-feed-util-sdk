import '../model/domain_tracker_event.dart';

abstract interface class DomainTrackerEventSink {
  /// Synchronous on purpose: adapters retain legacy callback error placement.
  /// Upload queues, sanitization and upload-error handling are consumer-owned.
  void emit(DomainTrackerEvent event);
}

final class NoopDomainTrackerEventSink implements DomainTrackerEventSink {
  const NoopDomainTrackerEventSink();

  @override
  void emit(DomainTrackerEvent event) {}
}
