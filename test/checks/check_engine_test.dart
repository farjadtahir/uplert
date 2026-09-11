import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/checks/check_engine.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';

late HttpServer server;
late String base;

Monitor _monitor({
  String? url,
  MonitorType type = MonitorType.https,
  List<int> expect = const [200],
  String? mustContain,
  String? mustNotContain,
  int timeout = 5,
  int? degradedMs,
  HttpMethod method = HttpMethod.get,
}) {
  final now = DateTime.utc(2026, 1, 1);
  return Monitor(
    id: 'mon_test',
    name: 'test',
    url: url ?? base,
    monitorType: type,
    httpMethod: method,
    expectedStatusCodes: expect,
    keywordMustContain: mustContain,
    keywordMustNotContain: mustNotContain,
    timeoutSeconds: timeout,
    degradedThresholdMs: degradedMs,
    retriesBeforeDown: 0,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  late DeviceCheckEngine engine;

  setUpAll(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    base = 'http://127.0.0.1:${server.port}';
    server.listen((request) async {
      switch (request.uri.path) {
        case '/ok':
          request.response.statusCode = 200;
          request.response.write('<html>welcome aboard</html>');
        case '/boom':
          request.response.statusCode = 500;
          request.response.write('server error');
        case '/slow':
          await Future<void>.delayed(const Duration(milliseconds: 300));
          request.response.statusCode = 200;
          request.response.write('slow but fine');
        case '/hang':
          await Future<void>.delayed(const Duration(seconds: 30));
        case '/auth':
          final header = request.headers.value('authorization');
          request.response.statusCode = header == null ? 401 : 200;
          request.response.write(header ?? 'no auth');
        default:
          request.response.statusCode = 404;
      }
      await request.response.close();
    });
  });

  tearDownAll(() => server.close(force: true));

  setUp(() => engine = DeviceCheckEngine());

  test('a reachable URL returning an expected code is up', () async {
    final result = await engine.run(_monitor(url: '$base/ok'));

    expect(result.isUp, isTrue);
    expect(result.statusCode, 200);
    expect(result.responseTimeMs, isNotNull);
    expect(result.errorType, isNull);
  });

  test('an unexpected status code is down and says what it got', () async {
    final result = await engine.run(_monitor(url: '$base/boom'));

    expect(result.isUp, isFalse);
    expect(result.statusCode, 500);
    expect(result.errorType, CheckErrorType.statusCode);
    expect(result.errorMessage, contains('500'));
  });

  test('a host that does not resolve is down, not a crash', () async {
    final result = await engine.run(
      _monitor(url: 'https://this-host-does-not-exist.invalid'),
    );

    expect(result.isUp, isFalse);
    expect(
      result.errorType,
      anyOf(CheckErrorType.dns, CheckErrorType.connection),
    );
  });

  test('a missing required keyword marks the monitor down', () async {
    final result = await engine.run(
      _monitor(url: '$base/ok', mustContain: 'not-on-this-page'),
    );

    expect(result.isUp, isFalse);
    expect(result.errorType, CheckErrorType.keyword);
  });

  test('a present required keyword keeps the monitor up', () async {
    final result = await engine.run(
      _monitor(url: '$base/ok', mustContain: 'welcome aboard'),
    );

    expect(result.isUp, isTrue);
  });

  test('a forbidden keyword that appears marks the monitor down', () async {
    final result = await engine.run(
      _monitor(url: '$base/ok', mustNotContain: 'welcome'),
    );

    expect(result.isUp, isFalse);
    expect(result.errorType, CheckErrorType.keyword);
  });

  test('a slow response under the threshold is up but degraded', () async {
    final result = await engine.run(
      _monitor(url: '$base/slow', degradedMs: 50),
    );

    expect(result.isUp, isTrue);
    expect(result.isDegraded, isTrue);
  });

  test('a request that never answers times out rather than hanging', () async {
    final result = await engine.run(
      _monitor(url: '$base/hang', timeout: 1),
    );

    expect(result.isUp, isFalse);
    expect(result.errorType, CheckErrorType.timeout);
  }, timeout: const Timeout(Duration(seconds: 20)));

  test('basic auth credentials are sent', () async {
    final monitor = _monitor(url: '$base/auth').copyWith(
      basicAuth: const BasicAuthCredentials(
        username: 'alice',
        password: 'secret',
      ),
    );

    final result = await engine.run(monitor);

    expect(result.isUp, isTrue);
    expect(result.statusCode, 200);
  });

  test('a TCP port check succeeds against a listening port', () async {
    final result = await engine.run(
      _monitor(url: base, type: MonitorType.tcpPort),
    );

    expect(result.isUp, isTrue);
  });

  test('a TCP port check fails against a closed port', () async {
    final result = await engine.run(
      _monitor(url: 'http://127.0.0.1:1', type: MonitorType.tcpPort),
    );

    expect(result.isUp, isFalse);
  });

  test('a DNS check resolves a real hostname', () async {
    final result = await engine.run(
      _monitor(url: 'http://localhost', type: MonitorType.dns),
    );

    expect(result.isUp, isTrue);
  });

  test('heartbeat reports clearly that the device cannot run it', () async {
    final result = await engine.run(
      _monitor(type: MonitorType.heartbeat),
    );

    expect(result.isUp, isFalse);
    expect(result.errorType, CheckErrorType.unsupported);
    expect(result.errorMessage, contains('server'));
  });

  test('retries stop as soon as a check succeeds', () async {
    final result = await engine.run(_monitor(url: '$base/ok'), retries: 3);

    expect(result.isUp, isTrue);
  });
}
