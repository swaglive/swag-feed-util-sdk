import 'package:domain_tracker_kit/domain_tracker_kit.dart' as kit;

import '../../port/domain_tracker_logger.dart';

/// Projects only historical log positions, preserving text, level and payload.
final class LegacyLoggerAdapter implements kit.DomainTrackerEventSink {
  const LegacyLoggerAdapter(this._logger);

  final DomainTrackerLogger _logger;

  @override
  void emit(kit.DomainTrackerEvent event) {
    final entry = kit.formatLegacyDomainTrackerLog(event);
    if (entry == null) return;

    switch (entry.level) {
      case kit.DomainTrackerLogLevel.debug:
        _logger.debug(
          entry.message,
          error: entry.error,
          context: entry.context,
        );
      case kit.DomainTrackerLogLevel.warning:
        _logger.warning(
          entry.message,
          error: entry.error,
          context: entry.context,
        );
    }
  }
}
