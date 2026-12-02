import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../compatibility/domain_tracker/legacy_repository_adapter.dart';
import '../repository/domain_tracker_repository.dart';

/// Legacy echo API: synchronous invocation failures propagate, Future errors map to null.
class FetchDomainTrackerServerEchoUseCase {
  FetchDomainTrackerServerEchoUseCase({
    required DomainTrackerRepositoryFactory repositoryFactory,
  }) : _fetchEcho = kit.FetchDomainTrackerServerEchoUseCase(
         repositoryFactory: (host) =>
             LegacyRepositoryAdapter(repositoryFactory(host)),
       );

  final kit.FetchDomainTrackerServerEchoUseCase _fetchEcho;

  Future<String?> call({required Uri domainTracker}) => _fetchEcho.call(
    domainTracker: domainTracker,
    context: kit.DomainTrackerOperationContext(),
  );
}
