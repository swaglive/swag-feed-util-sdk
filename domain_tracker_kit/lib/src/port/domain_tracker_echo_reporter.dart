import '../model/domain_tracker_operation_context.dart';

abstract interface class DomainTrackerEchoReporter {
  /// Receives late echo completion for its original operation; null means failure.
  void reportEcho({
    required DomainTrackerOperationContext context,
    required Uri server,
    required String? echo,
  });
}
