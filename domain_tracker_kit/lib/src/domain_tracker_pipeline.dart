import 'model/domain_tracker_operation_context.dart';
import 'model/domain_tracker_resolution.dart';
import 'model/selected_domain_tracker_resources.dart';

/// Combined and staged surfaces share one implementation during extraction.
/// A result is not a signal that late health/echo/status work has drained.
abstract interface class DomainTrackerPipeline {
  DomainTrackerOperationContext createOperationContext();

  Future<DomainTrackerServerResolution> findServer({
    required DomainTrackerOperationContext context,
  });

  /// Keeps the synchronous invocation seam; no reporter means no echo request.
  void startEcho({
    required Uri server,
    required DomainTrackerOperationContext context,
  });

  Future<SelectedDomainTrackerResources> findResources({
    required Uri server,
    required DomainTrackerOperationContext context,
  });

  Future<DomainTrackerResolution> resolveSelectedResources();
}
