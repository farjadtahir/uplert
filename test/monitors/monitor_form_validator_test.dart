import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';
import 'package:uplert/features/monitors/presentation/monitor_form_validator.dart';

Monitor _draft({String url = 'https://Example.com'}) {
  final now = DateTime.utc(2026, 1, 1);
  return Monitor(
    id: 'm1',
    name: 'API',
    url: url,
    monitorType: MonitorType.https,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  group('normalizeMonitorUrl', () {
    test('prepends https and lowercases host', () {
      expect(
        normalizeMonitorUrl('Example.com/path', MonitorType.https),
        'https://example.com/path',
      );
    });
  });

  group('parseTags', () {
    test('dedupes and lowercases tags', () {
      expect(parseTags('Prod, API, prod'), ['prod', 'api']);
    });
  });

  group('validateMonitorForm', () {
    test('requires name and url on basics step', () {
      final result = validateMonitorForm(
        monitor: _draft(url: ''),
        validateAllSteps: false,
        step: 0,
      );
      expect(result.fieldErrors['url'], 'required');
    });

    test('passes valid draft on all steps', () {
      final result = validateMonitorForm(
        monitor: _draft(),
        validateAllSteps: true,
      );
      expect(result.isValid, isTrue);
    });

    test('rejects invalid check interval', () {
      final result = validateMonitorForm(
        monitor: _draft().copyWith(checkIntervalSeconds: 45),
        validateAllSteps: true,
      );
      expect(result.fieldErrors['checkIntervalSeconds'], 'invalid');
    });
  });
}
