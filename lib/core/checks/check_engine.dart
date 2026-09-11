import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import '../../features/monitors/domain/check_result.dart';
import '../../features/monitors/domain/monitor.dart';
import '../domain/enums.dart';

/// Runs a monitor's check against the real network from this device.
abstract class CheckEngine {
  /// Runs [monitor] once and reports what happened.
  ///
  /// [retries] overrides the monitor's own retry count. Pass 0 for the
  /// interactive "test check", where the user is waiting for an answer.
  Future<CheckResult> run(Monitor monitor, {int? retries});
}

/// Reasons a check can fail, used for the message shown against a monitor.
abstract final class CheckErrorType {
  static const timeout = 'timeout';
  static const dns = 'dns';
  static const connection = 'connection';
  static const tls = 'tls';
  static const statusCode = 'status_code';
  static const keyword = 'keyword';
  static const certificateExpired = 'certificate_expired';
  static const unsupported = 'unsupported';
  static const unknown = 'unknown';
}

class DeviceCheckEngine implements CheckEngine {
  DeviceCheckEngine({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;

  @override
  Future<CheckResult> run(Monitor monitor, {int? retries}) async {
    final attempts = (retries ?? monitor.retriesBeforeDown) + 1;

    CheckResult? last;
    for (var attempt = 0; attempt < attempts; attempt++) {
      last = await _runOnce(monitor);
      if (last.isUp) return last;
    }
    return last!;
  }

  Future<CheckResult> _runOnce(Monitor monitor) {
    switch (monitor.monitorType) {
      case MonitorType.http:
      case MonitorType.https:
      case MonitorType.keyword:
        return _httpCheck(monitor);
      case MonitorType.tcpPort:
        return _tcpCheck(monitor);
      case MonitorType.dns:
        return _dnsCheck(monitor);
      case MonitorType.sslExpiry:
        return _sslCheck(monitor);
      case MonitorType.ping:
        // ICMP needs a raw socket, which apps cannot open on iOS or Android.
        // A TCP handshake to the host is the closest reachability signal.
        return _tcpCheck(monitor);
      case MonitorType.heartbeat:
        // Heartbeat is inbound: the monitored service calls us. There is
        // nothing for the device to probe.
        return Future.value(
          _failure(
            monitor,
            CheckErrorType.unsupported,
            'Heartbeat monitors need a server to receive the ping.',
            responseTimeMs: 0,
          ),
        );
    }
  }

  Future<CheckResult> _httpCheck(Monitor monitor) async {
    final stopwatch = Stopwatch()..start();
    final dio = _configured(monitor);

    try {
      final response = await dio.request<String>(
        _normalisedUrl(monitor.url),
        data: monitor.requestBody,
        options: Options(
          method: monitor.httpMethod.name.toUpperCase(),
          headers: _headers(monitor),
          followRedirects: monitor.followRedirects,
          maxRedirects: monitor.followRedirects ? 5 : 1,
          responseType: ResponseType.plain,
          // Status handling is ours: any code is a valid response to inspect.
          validateStatus: (_) => true,
          sendTimeout: Duration(seconds: monitor.timeoutSeconds),
          receiveTimeout: Duration(seconds: monitor.timeoutSeconds),
        ),
      );
      stopwatch.stop();

      final elapsed = stopwatch.elapsedMilliseconds;
      final code = response.statusCode ?? 0;

      if (!monitor.expectedStatusCodes.contains(code)) {
        return _failure(
          monitor,
          CheckErrorType.statusCode,
          'Expected ${monitor.expectedStatusCodes.join(', ')} but got $code.',
          statusCode: code,
          responseTimeMs: elapsed,
        );
      }

      final body = response.data ?? '';
      final mustContain = monitor.keywordMustContain;
      if (mustContain != null &&
          mustContain.isNotEmpty &&
          !body.contains(mustContain)) {
        return _failure(
          monitor,
          CheckErrorType.keyword,
          'Response did not contain "$mustContain".',
          statusCode: code,
          responseTimeMs: elapsed,
        );
      }

      final mustNotContain = monitor.keywordMustNotContain;
      if (mustNotContain != null &&
          mustNotContain.isNotEmpty &&
          body.contains(mustNotContain)) {
        return _failure(
          monitor,
          CheckErrorType.keyword,
          'Response contained "$mustNotContain".',
          statusCode: code,
          responseTimeMs: elapsed,
        );
      }

      return _success(
        monitor,
        statusCode: code,
        responseTimeMs: elapsed,
        headers: _snapshotHeaders(response.headers),
      );
    } on DioException catch (error) {
      stopwatch.stop();
      final (type, message) = _describe(error);
      return _failure(
        monitor,
        type,
        message,
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    } catch (error) {
      stopwatch.stop();
      return _failure(
        monitor,
        CheckErrorType.unknown,
        error.toString(),
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    } finally {
      if (!identical(dio, _dio)) dio.close(force: true);
    }
  }

  Future<CheckResult> _tcpCheck(Monitor monitor) async {
    final target = _hostAndPort(monitor);
    final stopwatch = Stopwatch()..start();
    try {
      final socket = await Socket.connect(
        target.host,
        target.port,
        timeout: Duration(seconds: monitor.timeoutSeconds),
      );
      stopwatch.stop();
      socket.destroy();
      return _success(
        monitor,
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    } on SocketException catch (error) {
      stopwatch.stop();
      return _failure(
        monitor,
        error.osError == null ? CheckErrorType.dns : CheckErrorType.connection,
        error.message.isEmpty ? 'Could not reach the host.' : error.message,
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    } on TimeoutException {
      stopwatch.stop();
      return _failure(
        monitor,
        CheckErrorType.timeout,
        'Timed out after ${monitor.timeoutSeconds}s.',
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    }
  }

  Future<CheckResult> _dnsCheck(Monitor monitor) async {
    final host = _hostAndPort(monitor).host;
    final stopwatch = Stopwatch()..start();
    try {
      final addresses = await InternetAddress.lookup(host)
          .timeout(Duration(seconds: monitor.timeoutSeconds));
      stopwatch.stop();
      if (addresses.isEmpty) {
        return _failure(
          monitor,
          CheckErrorType.dns,
          'No DNS records for $host.',
          responseTimeMs: stopwatch.elapsedMilliseconds,
        );
      }
      return _success(monitor, responseTimeMs: stopwatch.elapsedMilliseconds);
    } on SocketException catch (error) {
      stopwatch.stop();
      return _failure(
        monitor,
        CheckErrorType.dns,
        error.message.isEmpty ? 'DNS lookup failed.' : error.message,
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    } on TimeoutException {
      stopwatch.stop();
      return _failure(
        monitor,
        CheckErrorType.timeout,
        'DNS lookup timed out.',
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    }
  }

  Future<CheckResult> _sslCheck(Monitor monitor) async {
    final target = _hostAndPort(monitor, defaultPort: 443);
    final stopwatch = Stopwatch()..start();
    try {
      final socket = await SecureSocket.connect(
        target.host,
        target.port,
        timeout: Duration(seconds: monitor.timeoutSeconds),
      );
      stopwatch.stop();
      final certificate = socket.peerCertificate;
      socket.destroy();

      if (certificate == null) {
        return _failure(
          monitor,
          CheckErrorType.tls,
          'The server did not present a certificate.',
          responseTimeMs: stopwatch.elapsedMilliseconds,
        );
      }

      final daysLeft =
          certificate.endValidity.difference(DateTime.now()).inDays;
      if (daysLeft < 0) {
        return _failure(
          monitor,
          CheckErrorType.certificateExpired,
          'The certificate expired ${daysLeft.abs()} days ago.',
          responseTimeMs: stopwatch.elapsedMilliseconds,
        );
      }
      // Inside the warning window the site still serves, so this is degraded
      // rather than down: it needs attention, it is not an outage.
      return _success(
        monitor,
        responseTimeMs: stopwatch.elapsedMilliseconds,
        forceDegraded: daysLeft <= monitor.sslExpiryWarningDays,
      );
    } on HandshakeException catch (error) {
      stopwatch.stop();
      return _failure(
        monitor,
        CheckErrorType.tls,
        error.message.isEmpty ? 'TLS handshake failed.' : error.message,
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    } on SocketException catch (error) {
      stopwatch.stop();
      return _failure(
        monitor,
        CheckErrorType.connection,
        error.message.isEmpty ? 'Could not reach the host.' : error.message,
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    } on TimeoutException {
      stopwatch.stop();
      return _failure(
        monitor,
        CheckErrorType.timeout,
        'Timed out after ${monitor.timeoutSeconds}s.',
        responseTimeMs: stopwatch.elapsedMilliseconds,
      );
    }
  }

  /// A dio instance honouring this monitor's TLS setting.
  Dio _configured(Monitor monitor) {
    if (monitor.verifySsl) return _dio;
    final dio = Dio(_dio.options);
    dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () =>
          HttpClient()..badCertificateCallback = (_, _, _) => true,
    );
    return dio;
  }

  Map<String, String> _headers(Monitor monitor) {
    final headers = <String, String>{...monitor.requestHeaders};
    final auth = monitor.basicAuth;
    if (auth != null) {
      final encoded = base64Encode(
        utf8.encode('${auth.username}:${auth.password}'),
      );
      headers['Authorization'] = 'Basic $encoded';
    }
    return headers;
  }

  Map<String, String> _snapshotHeaders(Headers headers) {
    const interesting = ['server', 'content-type', 'content-length'];
    final out = <String, String>{};
    for (final name in interesting) {
      final value = headers.value(name);
      if (value != null) out[name] = value;
    }
    return out;
  }

  (String, String) _describe(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return (CheckErrorType.timeout, 'The request timed out.');
      case DioExceptionType.badCertificate:
        return (CheckErrorType.tls, 'The TLS certificate was rejected.');
      case DioExceptionType.connectionError:
        final inner = error.error;
        if (inner is SocketException && inner.osError == null) {
          return (CheckErrorType.dns, 'The host could not be resolved.');
        }
        return (CheckErrorType.connection, 'Could not connect to the host.');
      case DioExceptionType.cancel:
        return (CheckErrorType.unknown, 'The check was cancelled.');
      case DioExceptionType.badResponse:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.unknown:
        return (
          CheckErrorType.unknown,
          error.message ?? 'The check could not be completed.',
        );
    }
  }

  CheckResult _success(
    Monitor monitor, {
    int? statusCode,
    required int responseTimeMs,
    Map<String, String>? headers,
    bool forceDegraded = false,
  }) {
    final threshold = monitor.degradedThresholdMs;
    final slow = threshold != null && responseTimeMs > threshold;
    return CheckResult(
      id: _id(monitor),
      monitorId: monitor.id,
      timestamp: DateTime.now().toUtc(),
      isUp: true,
      statusCode: statusCode,
      responseTimeMs: responseTimeMs,
      responseHeadersSnapshot: headers,
      isDegraded: forceDegraded || slow,
    );
  }

  CheckResult _failure(
    Monitor monitor,
    String errorType,
    String message, {
    int? statusCode,
    required int responseTimeMs,
  }) {
    return CheckResult(
      id: _id(monitor),
      monitorId: monitor.id,
      timestamp: DateTime.now().toUtc(),
      isUp: false,
      statusCode: statusCode,
      responseTimeMs: responseTimeMs,
      errorType: errorType,
      errorMessage: message,
    );
  }

  String _id(Monitor monitor) =>
      'chk_${monitor.id}_${DateTime.now().microsecondsSinceEpoch}';

  static String _normalisedUrl(String url) {
    final trimmed = url.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return trimmed;
    }
    return 'https://$trimmed';
  }

  static ({String host, int port}) _hostAndPort(
    Monitor monitor, {
    int defaultPort = 80,
  }) {
    final uri = Uri.tryParse(_normalisedUrl(monitor.url));
    final host = (uri?.host.isNotEmpty ?? false)
        ? uri!.host
        : monitor.url.trim();
    final port = uri?.hasPort ?? false
        ? uri!.port
        : (uri?.scheme == 'https' ? 443 : defaultPort);
    return (host: host, port: port);
  }
}
