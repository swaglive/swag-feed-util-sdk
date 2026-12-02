class DomainTrackerServerNotFoundException implements Exception {
  const DomainTrackerServerNotFoundException({this.message = '', this.servers});

  final String message;
  final List<Uri>? servers;

  @override
  String toString() => message;
}

final class HealthyResourceNotFoundException implements Exception {
  const HealthyResourceNotFoundException({
    required this.code,
    this.message,
    this.resourceTypes,
  });

  final String code;
  final String? message;
  final List<String>? resourceTypes;

  static const String codeServerResourceNotFound = 'server-resources-not-found';
  static const String codeHealthyResourceNotFound =
      'healthy-resource-not-found';

  @override
  String toString() =>
      'No healthy servers found ($code), $message, $resourceTypes';
}

final class DomainTrackerResourceStatusException implements Exception {
  const DomainTrackerResourceStatusException({
    required this.statusCode,
    required this.uri,
    this.eoLogUuid,
    this.eoCacheStatus,
  });

  final int statusCode;
  final Uri uri;
  final String? eoLogUuid;
  final String? eoCacheStatus;

  @override
  String toString() =>
      'Resource is not healthy ($statusCode) for $uri, eoLogUuid: $eoLogUuid, eoCacheStatus: $eoCacheStatus';
}
