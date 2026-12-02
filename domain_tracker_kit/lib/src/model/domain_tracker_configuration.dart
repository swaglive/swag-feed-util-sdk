import 'package:freezed_annotation/freezed_annotation.dart';

part 'domain_tracker_configuration.freezed.dart';

/// New kit inputs are snapshots; legacy SDK list ownership stays in its bridge.
@Freezed(equal: true)
class DomainTrackerConfiguration with _$DomainTrackerConfiguration {
  DomainTrackerConfiguration({
    required List<Uri> servers,
    List<String>? resourceLabels,
  })  : servers = List.unmodifiable(servers),
        resourceLabels =
            resourceLabels == null ? null : List.unmodifiable(resourceLabels);

  @override
  final List<Uri> servers;

  @override
  final List<String>? resourceLabels;
}
