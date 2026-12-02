import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../compatibility/domain_tracker/legacy_logger_adapter.dart';
import '../compatibility/domain_tracker/legacy_repository_adapter.dart';
import '../compatibility/domain_tracker/legacy_use_case_adapters.dart';
import '../model/selected_domain_tracker_resources.dart';
import '../port/domain_tracker_best_servers_store.dart';
import '../port/domain_tracker_logger.dart';
import '../repository/domain_tracker_repository.dart';
import 'find_domain_tracker_best_resource_use_case.dart';

/// Legacy resource API, preserving constructor-time repository creation and
/// caller-owned labels rather than snapshotting them in a kit configuration.
final class FindDomainTrackerResourceUseCase {
  FindDomainTrackerResourceUseCase({
    required this.domainTracker,
    required DomainTrackerRepositoryFactory repositoryFactory,
    required FindDomainTrackerBestResourceUseCase findBestResourceUseCase,
    List<String>? labels,
    DomainTrackerBestServersStore? bestServersStore,
    DomainTrackerLogger logger = const NoopDomainTrackerLogger(),
  }) : _labels = labels,
       _findResources = kit.FindDomainTrackerResourceUseCase(
         domainTracker: domainTracker,
         repository: LegacyRepositoryAdapter(
           repositoryFactory(domainTracker.host),
         ),
         bestResourceUseCase: LegacyBestResourceAdapter(
           findBestResourceUseCase,
         ),
         bestServersStore: bestServersStore,
         eventSink: LegacyLoggerAdapter(logger),
       );

  final Uri domainTracker;
  final List<String>? _labels;
  final kit.FindDomainTrackerResourceUseCase _findResources;

  Future<SelectedDomainTrackerResources> call() async => _findResources.call(
    context: kit.DomainTrackerOperationContext(),
    labels: _labels,
  );
}
