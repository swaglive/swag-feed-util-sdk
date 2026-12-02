/// Live value read at the start of each measurement, not once per resolution.
typedef DomainTrackerProcessIdProvider = String? Function();

/// Identity-only attribution shared by one operation and its late callbacks.
/// This token is not a process ID, persisted key, or cloud serialization format.
final class DomainTrackerOperationContext {
  DomainTrackerOperationContext() : token = Object();

  final Object token;
}
