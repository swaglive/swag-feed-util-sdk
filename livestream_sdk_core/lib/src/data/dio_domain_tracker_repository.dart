import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../http/time_profiling.dart';
import '../model/domain_tracker_resource.dart';
import '../repository/domain_tracker_repository.dart';
import '../repository/domain_tracker_resource_status_probe.dart';
import 'mapper/domain_tracker_resource_mapper.dart';
import 'model/domain_tracker_resource_response.dart';

/// Plain-Dio [DomainTrackerRepository] for consumers without packages/core
/// (feed_util). Endpoint paths mirror webview-user-app's
/// ApiDomainTrackerRepository; resource health reports the HTTP status so
/// domain_tracker_kit owns the verdict. The injected [httpClient] must carry
/// [TimeProfilingInterceptor] (rtt/ttfb depend on it) and the tracker auth
/// interceptor.
final class DioDomainTrackerRepository
    implements DomainTrackerRepository, DomainTrackerResourceStatusProbe {
  DioDomainTrackerRepository({required this.host, required Dio httpClient})
    : _http = httpClient;

  final String host;
  final Dio _http;

  static const _eoLogUuidHeader = 'EO-LOG-UUID';
  static const _eoCacheStatusHeader = 'EO-CACHE-STATUS';

  /// First value of a (case-insensitive) response header, `null` when absent.
  static String? _firstHeaderValue(Headers? headers, String name) {
    final values = headers?[name];
    return (values == null || values.isEmpty) ? null : values.first;
  }

  String _url(String path, [Map<String, dynamic>? queryParameters]) {
    final query = <String, dynamic>{...?queryParameters}
      ..removeWhere((_, value) => value == null);
    return Uri(
      scheme: 'https',
      host: host,
      path: path,
      queryParameters: query.isEmpty ? null : query,
    ).toString();
  }

  @override
  Future<Health> checkHealth() {
    final options = RequestOptions(path: _url('/health'))
      ..timeProfilingEnable = true;
    return _http
        .fetch(options)
        .then<Health>(
          (response) => (
            fullyDownloaded: true,
            requestHeaders: response.requestOptions.headers,
            responseHeaders: response.headers.map,
            rtt: response.requestOptions.rtt,
            ttfb: response.requestOptions.ttfb,
            eoLogUuid: null,
            eoCacheStatus: null,
            receivedBytes: null,
          ),
        )
        .catchError((Object e) {
          if (e is DioException) {
            throw Exception(
              'Server is not healthy (${e.response?.statusCode}) for $host, error: ${e.error}',
            );
          }
          throw Exception('Server health check error for $host, error: $e');
        });
  }

  @override
  Future<String?> echo() =>
      _http.fetch(RequestOptions(path: _url('/echo'))).then((response) {
        final data = response.data;
        return data is String ? data : jsonEncode(data);
      });

  @override
  Future<List<String>> getResourceTypes({List<String>? labels}) => _http
      .fetch(
        RequestOptions(
          path: _url('/resource-types', {
            if (labels != null && labels.isNotEmpty) 'labels': labels,
          }),
        ),
      )
      .then((response) {
        // Malformed payloads fall back to an empty list — mirrors
        // HttpRequestable's caught-deserializer-error → `?? <String>[]`
        // behavior in the app repository.
        try {
          return (response.data as List<dynamic>?)
                  ?.map((e) => e as String)
                  .toList() ??
              <String>[];
        } catch (_) {
          return <String>[];
        }
      });

  @override
  Future<List<DomainTrackerResource>> getResourceList({
    int page = 1,
    int limit = 100,
    String? type,
    List<String>? labels,
    int? freshness,
  }) => _http
      .fetch(
        RequestOptions(
          path: _url('/resources', {
            'page': page.toString(),
            'limit': limit.toString(),
            'type': type,
            'freshness': freshness?.toString(),
            if (labels != null && labels.isNotEmpty) 'labels': labels,
          }),
        ),
      )
      .then((response) {
        final dynamic data = response.data;
        if (data is List) {
          return data
              .map(
                (element) => DomainTrackerResourceResponse.fromJson(
                  element,
                ).toDomainTrackerResource(),
              )
              .toList();
        }
        throw const FormatException(
          'getResourceList response format is not JSON array',
        );
      });

  @override
  Future<DomainTrackerResource> updateResourceStatus({
    required String url,
    required ResourceStatus status,
    Duration? rtt,
    Map<String, dynamic>? metadata,
  }) => _http
      .fetch(
        RequestOptions(
          path: _url('/resources/status'),
          method: 'PUT',
          data: {
            'url': url,
            'status': status.toRequestPayload(),
            if (rtt != null) 'rtt': rtt.inMilliseconds,
            if (metadata != null) 'metadata': metadata,
          },
        ),
      )
      .then(
        (response) => DomainTrackerResourceResponse.fromJson(
          response.data,
        ).toDomainTrackerResource(),
      );

  /// Legacy record contract: completes only for 200/206, throws otherwise.
  @override
  Future<Health> checkResourceHealth({
    required Uri uri,
    required String httpMethod,
    int? rangeInBytes,
    Duration? maxMeasureDuration,
  }) =>
      probeResourceHealth(
        uri: uri,
        httpMethod: httpMethod,
        rangeInBytes: rangeInBytes,
        maxMeasureDuration: maxMeasureDuration,
      ).then((health) {
        final statusCode = health.statusCode;
        if (statusCode != null && statusCode != 200 && statusCode != 206) {
          throw Exception(
            'Resource is not healthy ($statusCode) for $uri, eoLogUuid: ${health.eoLogUuid}, eoCacheStatus: ${health.eoCacheStatus}',
          );
        }
        return (
          fullyDownloaded: health.fullyDownloaded,
          requestHeaders: health.requestHeaders,
          responseHeaders: health.responseHeaders,
          rtt: health.rtt,
          ttfb: health.ttfb,
          eoLogUuid: health.eoLogUuid,
          eoCacheStatus: health.eoCacheStatus,
          receivedBytes: health.receivedBytes,
        );
      });

  /// Streams the body so the status is known once headers arrive: a partial
  /// body never reaches the transformer, and a slow non-2xx answer still hands
  /// its status to the kit before the time limit.
  @override
  Future<DomainTrackerHealth> probeResourceHealth({
    required Uri uri,
    required String httpMethod,
    int? rangeInBytes,
    Duration? maxMeasureDuration,
  }) {
    final requestCompleter = Completer<DomainTrackerHealth>();
    final stopwatch = Stopwatch()..start();
    var receivedBytes = 0;
    Response<dynamic>? headersResponse;
    StreamSubscription<List<int>>? body;
    Timer? timeoutTimer;
    final cancelToken = CancelToken();

    void finish(DomainTrackerHealth health) {
      timeoutTimer?.cancel();
      if (!requestCompleter.isCompleted) requestCompleter.complete(health);
    }

    void fail(Object error) {
      timeoutTimer?.cancel();
      if (!requestCompleter.isCompleted) {
        requestCompleter.completeError(
          Exception('Resource health check error for $uri, error: $error'),
        );
      }
    }

    final options = RequestOptions(
      path: uri.toString(),
      method: httpMethod,
      headers: {if (rangeInBytes != null) 'Range': 'bytes=0-$rangeInBytes'},
      responseType: ResponseType.stream,
      // Every status reaches the kit, which owns the health verdict.
      validateStatus: (_) => true,
      cancelToken: cancelToken,
      onReceiveProgress: (received, total) {
        receivedBytes = received;
      },
    )..timeProfilingEnable = true;

    _http
        .fetch<dynamic>(options)
        .then((response) {
          final data = response.data;
          if (requestCompleter.isCompleted) {
            if (data is ResponseBody) _discard(data);
            return;
          }
          headersResponse = response;
          final statusCode = response.statusCode;
          final isSuccess =
              statusCode != null && statusCode >= 200 && statusCode < 300;
          if (!isSuccess || data is! ResponseBody) {
            // A non-2xx status is the verdict on its own; its body is not
            // measured.
            if (data is ResponseBody) _discard(data);
            finish(
              _resourceHealth(
                response,
                fullyDownloaded: true,
                receivedBytes: receivedBytes,
                rtt: stopwatch.elapsed,
              ),
            );
            return;
          }
          body = data.stream.listen(
            (_) {},
            onDone: () => finish(
              _resourceHealth(
                response,
                fullyDownloaded: true,
                receivedBytes: receivedBytes,
                rtt: stopwatch.elapsed,
              ),
            ),
            onError: fail,
            cancelOnError: true,
          );
        })
        .catchError((Object error) {
          fail(error);
        });

    if (maxMeasureDuration != null) {
      timeoutTimer = Timer(maxMeasureDuration, () {
        cancelToken.cancel();
        body?.cancel();
        if (requestCompleter.isCompleted) return;
        if (receivedBytes > 0) {
          final response = headersResponse;
          requestCompleter.complete(
            response == null
                ? DomainTrackerHealth(
                    fullyDownloaded: false,
                    requestHeaders: options.headers,
                    receivedBytes: receivedBytes,
                  )
                : _resourceHealth(
                    response,
                    fullyDownloaded: false,
                    receivedBytes: receivedBytes,
                  ),
          );
        } else {
          final response = headersResponse;
          final received = response == null
              ? ''
              : ' (${response.statusCode}), eoLogUuid: ${_firstHeaderValue(response.headers, _eoLogUuidHeader)}, eoCacheStatus: ${_firstHeaderValue(response.headers, _eoCacheStatusHeader)}';
          requestCompleter.completeError(
            Exception(
              'Resource is not healthy because it failed to download any data in the time limit$received',
            ),
          );
        }
      });
    }

    return requestCompleter.future;
  }

  /// Cancelling the only subscription releases the connection.
  static void _discard(ResponseBody body) =>
      unawaited(body.stream.listen(null).cancel());

  /// [rtt] spans the whole download; the interceptor's rtt stops at headers
  /// for a streamed response.
  static DomainTrackerHealth _resourceHealth(
    Response<dynamic> response, {
    required bool fullyDownloaded,
    required int receivedBytes,
    Duration? rtt,
  }) => DomainTrackerHealth(
    fullyDownloaded: fullyDownloaded,
    statusCode: response.statusCode,
    requestHeaders: response.requestOptions.headers,
    responseHeaders: response.headers.map,
    rtt: rtt,
    ttfb: response.requestOptions.ttfb, // From TimeProfilingInterceptor
    eoLogUuid: _firstHeaderValue(response.headers, _eoLogUuidHeader),
    eoCacheStatus: _firstHeaderValue(response.headers, _eoCacheStatusHeader),
    receivedBytes: receivedBytes,
  );
}
