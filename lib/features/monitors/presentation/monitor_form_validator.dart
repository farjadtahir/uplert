import '../../../core/domain/enums.dart';
import '../domain/monitor.dart';

class MonitorFormValidation {
  const MonitorFormValidation({this.fieldErrors = const {}});

  final Map<String, String> fieldErrors;

  bool get isValid => fieldErrors.isEmpty;
}

String normalizeMonitorUrl(String raw, MonitorType type) {
  var url = raw.trim();
  if (url.isEmpty) return url;

  final needsScheme = type == MonitorType.http ||
      type == MonitorType.https ||
      type == MonitorType.keyword;

  if (needsScheme && !url.contains('://')) {
    url = 'https://$url';
  }

  final uri = Uri.tryParse(url);
  if (uri == null || !uri.hasAuthority) return url;

  final host = uri.host.toLowerCase();
  return uri.replace(host: host).toString();
}

List<int> parseStatusCodes(String raw) {
  return raw
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .map(int.tryParse)
      .whereType<int>()
      .toList();
}

List<String> parseTags(String raw) {
  final seen = <String>{};
  final tags = <String>[];
  for (final part in raw.split(',')) {
    final tag = part.trim().toLowerCase();
    if (tag.isNotEmpty && seen.add(tag)) {
      tags.add(tag);
    }
  }
  return tags;
}

MonitorFormValidation validateMonitorForm({
  required Monitor monitor,
  required bool validateAllSteps,
  int? step,
}) {
  final errors = <String, String>{};

  void validateBasics() {
    if (monitor.name.trim().isEmpty) {
      errors['name'] = 'required';
    }
    final url = monitor.url.trim();
    if (url.isEmpty) {
      errors['url'] = 'required';
    } else {
      final uri = Uri.tryParse(normalizeMonitorUrl(url, monitor.monitorType));
      if (uri == null || !uri.hasAuthority) {
        errors['url'] = 'invalid';
      }
    }
    if (monitor.monitorType == MonitorType.keyword &&
        (monitor.keywordMustContain?.trim().isEmpty ?? true)) {
      errors['keywordMustContain'] = 'required';
    }
  }

  void validateSchedule() {
    if (!kAllowedCheckIntervals.contains(monitor.checkIntervalSeconds)) {
      errors['checkIntervalSeconds'] = 'invalid';
    }
    if (monitor.timeoutSeconds < 5 || monitor.timeoutSeconds > 120) {
      errors['timeoutSeconds'] = 'range';
    }
    if (monitor.retriesBeforeDown < 1 || monitor.retriesBeforeDown > 5) {
      errors['retriesBeforeDown'] = 'range';
    }
  }

  void validateAlerting() {
    if (monitor.degradedThresholdMs != null &&
        monitor.degradedThresholdMs! <= 0) {
      errors['degradedThresholdMs'] = 'invalid';
    }
  }

  void validateAdvanced() {
    if (monitor.expectedStatusCodes.isEmpty) {
      errors['expectedStatusCodes'] = 'required';
    } else if (monitor.expectedStatusCodes.any((c) => c < 100 || c > 599)) {
      errors['expectedStatusCodes'] = 'invalid';
    }
    if (monitor.sslExpiryWarningDays < 1 || monitor.sslExpiryWarningDays > 365) {
      errors['sslExpiryWarningDays'] = 'range';
    }
    if (monitor.domainExpiryWarningDays < 1 ||
        monitor.domainExpiryWarningDays > 365) {
      errors['domainExpiryWarningDays'] = 'range';
    }
  }

  if (validateAllSteps) {
    validateBasics();
    validateSchedule();
    validateAlerting();
    validateAdvanced();
  } else if (step != null) {
    switch (step) {
      case 0:
        validateBasics();
      case 1:
        validateSchedule();
      case 2:
        validateAlerting();
      case 3:
        validateAdvanced();
    }
  }

  return MonitorFormValidation(fieldErrors: errors);
}

String intervalLabel(int seconds) {
  if (seconds < 60) return '${seconds}s';
  if (seconds < 3600) return '${seconds ~/ 60}m';
  if (seconds < 86400) return '${seconds ~/ 3600}h';
  return '${seconds ~/ 86400}d';
}
