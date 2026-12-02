import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../compatibility/domain_tracker/legacy_logger_adapter.dart';
import '../compatibility/domain_tracker/legacy_repository_adapter.dart';
import '../port/domain_tracker_logger.dart';
import '../repository/domain_tracker_repository.dart';

/// Legacy signature over shared server selection. Keeps caller-owned lists live.
final class FindDomainTrackerServerUseCase {
  FindDomainTrackerServerUseCase({
    required List<Uri> servers,
    required DomainTrackerRepositoryFactory repositoryFactory,
    DomainTrackerLogger logger = const NoopDomainTrackerLogger(),
  }) : _servers = servers,
       _findServer = kit.FindDomainTrackerServerUseCase(
         repositoryFactory: (host) =>
             LegacyRepositoryAdapter(repositoryFactory(host)),
         eventSink: LegacyLoggerAdapter(logger),
       );

  final List<Uri> _servers;
  final kit.FindDomainTrackerServerUseCase _findServer;

  Future<Uri> call() async {
    final result = await _findServer.call(
      servers: _servers,
      context: kit.DomainTrackerOperationContext(),
    );
    // Legacy record health has no global field, so this bridge never bypasses.
    return (result as kit.TrackerServerSelected).server;
  }
}
