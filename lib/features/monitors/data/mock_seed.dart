import 'dart:math';

import 'package:flutter/foundation.dart';

import 'package:uuid/uuid.dart';

import '../../../core/domain/enums.dart';
import '../../alerts/domain/alert_history_item.dart';
import '../../alerts/domain/notification_profile.dart';
import '../../auth/domain/auth_session.dart';
import '../../incidents/domain/incident.dart';
import '../../settings/domain/device_token.dart';
import '../../settings/domain/user_settings.dart';
import '../domain/check_result.dart';
import '../domain/monitor.dart';
import '../domain/monitor_group.dart';
import '../domain/ssl_info.dart';

/// In-memory seed used by all mock repositories. Generates realistic monitors,
/// checks, incidents and alerts so the UI can be developed without a backend.
class MockSeed {
  MockSeed({
    int monitorCount = 48,
    DateTime? now,
    Map<String, dynamic>? snapshot,
  }) : now = now ?? DateTime.now().toUtc() {
    _build(monitorCount: monitorCount);
    if (snapshot != null) restoreSnapshot(snapshot);
  }

  /// Bump when the saved shape changes incompatibly.
  static const snapshotVersion = 1;

  final DateTime now;
  final _uuid = const Uuid();
  final _random = Random(42);

  late AuthSession session;
  late List<MonitorGroup> groups;
  late List<Monitor> monitors;
  late Map<String, List<CheckResult>> checksByMonitor;
  late Map<String, SslInfo> sslByMonitor;
  late List<Incident> incidents;
  late List<AlertHistoryItem> alerts;
  late List<NotificationProfile> profiles;
  late UserSettings settings;
  late List<DeviceToken> sessions;

  /// Per-monitor mute windows, keyed by monitor id.
  final Map<String, DateTime> mutedUntil = {};

  void _build({required int monitorCount}) {
    session = AuthSession(
      user: AuthUser(
        id: 'user_demo',
        email: 'demo@uplert.app',
        name: 'Administrator',
        plan: 'pro',
        monitorLimit: 500,
        monitorUsage: monitorCount,
      ),
      tokens: AuthTokens(
        accessToken: 'mock_access_token',
        refreshToken: 'mock_refresh_token',
        expiresAt: now.add(const Duration(hours: 12)),
      ),
      serverUrl: null,
    );

    profiles = [
      const NotificationProfile(
        id: 'np_default',
        name: 'Default',
        channels: [NotificationChannelType.push, NotificationChannelType.email],
        reNotifyIntervalMinutes: 15,
        maxRepeats: 4,
      ),
      const NotificationProfile(
        id: 'np_critical',
        name: 'Critical path',
        channels: [
          NotificationChannelType.push,
          NotificationChannelType.sms,
          NotificationChannelType.slack,
        ],
        escalationRules: [
          EscalationRule(
            afterMinutes: 5,
            channels: [NotificationChannelType.sms],
          ),
          EscalationRule(
            afterMinutes: 15,
            channels: [NotificationChannelType.webhook],
          ),
        ],
        reNotifyIntervalMinutes: 5,
        maxRepeats: 12,
      ),
    ];

    groups = [
      MonitorGroup(
        id: 'grp_prod',
        name: 'Production',
        colour: 0xFF0F6E56,
        icon: 'cloud',
        monitorIds: [],
      ),
      MonitorGroup(
        id: 'grp_staging',
        name: 'Staging',
        colour: 0xFF1565C0,
        icon: 'science',
        monitorIds: [],
      ),
      MonitorGroup(
        id: 'grp_internal',
        name: 'Internal',
        colour: 0xFF6A1B9A,
        icon: 'apartment',
        monitorIds: [],
      ),
    ];

    const hosts = [
      ('Checkout API', 'https://api.checkout.example.com/health'),
      ('Marketing site', 'https://www.example.com'),
      ('Status page', 'https://status.example.com'),
      ('Auth service', 'https://auth.example.com/ready'),
      ('CDN edge', 'https://cdn.example.com/ping'),
      ('Docs portal', 'https://docs.example.com'),
      ('Billing webhooks', 'https://hooks.billing.example.com'),
      ('Search cluster', 'https://search.example.com/health'),
      ('Admin console', 'https://admin.example.com'),
      ('Partner API', 'https://partners.example.com/v1/health'),
    ];

    monitors = [];
    checksByMonitor = {};
    sslByMonitor = {};

    for (var i = 0; i < monitorCount; i++) {
      final host = hosts[i % hosts.length];
      final group = groups[i % groups.length];
      final id = 'mon_${(i + 1).toString().padLeft(3, '0')}';
      final statusRoll = _random.nextDouble();
      final status = i == 0
          ? MonitorStatus.down
          : i == 1
              ? MonitorStatus.degraded
              : i % 17 == 0
                  ? MonitorStatus.paused
                  : statusRoll > 0.92
                      ? MonitorStatus.down
                      : statusRoll > 0.85
                          ? MonitorStatus.degraded
                          : MonitorStatus.up;

      final priority = switch (i % 11) {
        0 => MonitorPriority.critical,
        1 || 2 => MonitorPriority.high,
        9 || 10 => MonitorPriority.low,
        _ => MonitorPriority.normal,
      };

      final responseMs = status == MonitorStatus.down
          ? null
          : status == MonitorStatus.degraded
              ? 900 + _random.nextInt(600)
              : 40 + _random.nextInt(180);

      final lastChecked = now.subtract(Duration(seconds: 20 + _random.nextInt(90)));
      final interval = [60, 300, 900][i % 3];

      final monitor = Monitor(
        id: id,
        name: '${host.$1} ${i ~/ hosts.length == 0 ? '' : '#${i ~/ hosts.length + 1}'}'
            .trim(),
        url: host.$2,
        monitorType: i % 8 == 0 ? MonitorType.sslExpiry : MonitorType.https,
        expectedStatusCodes: const [200],
        checkIntervalSeconds: interval,
        retriesBeforeDown: priority == MonitorPriority.critical ? 1 : 2,
        priority: priority,
        groupId: group.id,
        tags: [
          if (i % 2 == 0) 'customer-facing',
          if (i % 3 == 0) 'api',
          if (i % 5 == 0) 'eu',
        ],
        isPaused: status == MonitorStatus.paused,
        createdAt: now.subtract(Duration(days: 30 + i)),
        updatedAt: lastChecked,
        notificationProfileId:
            priority == MonitorPriority.critical ? 'np_critical' : 'np_default',
        soundId: switch (priority) {
          MonitorPriority.critical => 'siren',
          MonitorPriority.high => 'alarm',
          MonitorPriority.normal => 'chime',
          MonitorPriority.low => 'subtle_tick',
        },
        bypassQuietHours: priority == MonitorPriority.critical,
        degradedThresholdMs: 800,
        currentStatus: status,
        lastResponseTimeMs: responseMs,
        lastCheckedAt: lastChecked,
        nextCheckAt: lastChecked.add(Duration(seconds: interval)),
        uptimePercent24h: status == MonitorStatus.down
            ? 97.2 + _random.nextDouble()
            : status == MonitorStatus.degraded
                ? 99.1 + _random.nextDouble() * 0.4
                : 99.7 + _random.nextDouble() * 0.29,
      );
      monitors.add(monitor);

      checksByMonitor[id] = _generateChecks(
        monitorId: id,
        status: status,
        baselineMs: responseMs ?? 120,
        sampleCount: monitorCount > 100 ? 24 : 96,
      );

      if (monitor.monitorType == MonitorType.sslExpiry ||
          monitor.url.startsWith('https')) {
        sslByMonitor[id] = SslInfo(
          monitorId: id,
          issuer: "Let's Encrypt",
          subject: 'CN=${Uri.parse(monitor.url).host}',
          validFrom: now.subtract(const Duration(days: 40)),
          validTo: now.add(Duration(days: 20 + (i % 60))),
          daysRemaining: 20 + (i % 60),
          isValid: true,
        );
      }
    }

    groups = [
      for (final g in groups)
        g.copyWith(
          monitorIds: monitors
              .where((m) => m.groupId == g.id)
              .map((m) => m.id)
              .toList(),
        ),
    ];

    incidents = [];
    for (final m in monitors.where(
      (m) =>
          m.currentStatus == MonitorStatus.down ||
          m.currentStatus == MonitorStatus.degraded ||
          _random.nextDouble() > 0.85,
    )) {
      final started = now.subtract(Duration(minutes: 10 + _random.nextInt(4000)));
      final isOpen = m.currentStatus == MonitorStatus.down ||
          m.currentStatus == MonitorStatus.degraded;
      incidents.add(
        Incident(
          id: 'inc_${_uuid.v4().substring(0, 8)}',
          monitorId: m.id,
          monitorName: m.name,
          startedAt: started,
          resolvedAt: isOpen ? null : started.add(Duration(minutes: 5 + _random.nextInt(90))),
          durationSeconds: isOpen
              ? now.difference(started).inSeconds
              : 300 + _random.nextInt(5400),
          cause: m.currentStatus == MonitorStatus.degraded
              ? 'Response time above degraded threshold'
              : 'Unexpected status code 503',
          severity: switch (m.priority) {
            MonitorPriority.critical => IncidentSeverity.critical,
            MonitorPriority.high => IncidentSeverity.high,
            MonitorPriority.normal => IncidentSeverity.normal,
            MonitorPriority.low => IncidentSeverity.low,
          },
          status: isOpen
              ? (m.id == 'mon_001'
                  ? IncidentStatus.open
                  : IncidentStatus.acknowledged)
              : IncidentStatus.resolved,
          acknowledgedBy: m.id == 'mon_001' ? null : 'demo@uplert.app',
          acknowledgedAt: m.id == 'mon_001'
              ? null
              : started.add(const Duration(minutes: 3)),
          affectedRegions: const ['eu-west-1', 'us-east-1'],
        ),
      );
    }

    alerts = [
      for (final incident in incidents.take(20))
        AlertHistoryItem(
          id: 'alert_${_uuid.v4().substring(0, 8)}',
          type: incident.resolvedAt == null
              ? AlertType.wentDown
              : AlertType.recovered,
          monitorId: incident.monitorId,
          incidentId: incident.id,
          deliveredAt: incident.startedAt.add(const Duration(seconds: 15)),
          isRead: _random.nextBool(),
          title: incident.resolvedAt == null
              ? '${incident.monitorName} is down'
              : '${incident.monitorName} recovered',
          body: incident.cause,
          monitorName: incident.monitorName,
        ),
    ];

    settings = const UserSettings();
    sessions = [
      DeviceToken(
        id: 'dev_this',
        token: 'fcm_mock_token_this_device',
        platform: 'ios',
        deviceName: 'Demo iPhone',
        registeredAt: now.subtract(const Duration(days: 14)),
        lastSeenAt: now,
      ),
      DeviceToken(
        id: 'dev_other',
        token: 'fcm_mock_token_other',
        platform: 'android',
        deviceName: 'Pixel 8',
        registeredAt: now.subtract(const Duration(days: 40)),
        lastSeenAt: now.subtract(const Duration(days: 2)),
      ),
    ];
  }

  List<CheckResult> _generateChecks({
    required String monitorId,
    required MonitorStatus status,
    required int baselineMs,
    int sampleCount = 96,
  }) {
    final results = <CheckResult>[];
    for (var i = 0; i < sampleCount; i++) {
      final ts = now.subtract(Duration(minutes: 15 * i));
      final isDownWindow = status == MonitorStatus.down && i < 6;
      final isDegradedWindow = status == MonitorStatus.degraded && i < 8;
      final jitter = _random.nextInt(40) - 20;
      results.add(
        CheckResult(
          id: 'chk_${monitorId}_$i',
          monitorId: monitorId,
          timestamp: ts,
          isUp: !isDownWindow,
          statusCode: isDownWindow ? 503 : 200,
          responseTimeMs: isDownWindow ? null : (baselineMs + jitter).clamp(10, 5000),
          region: i.isEven ? 'eu-west-1' : 'us-east-1',
          errorType: isDownWindow ? 'http_error' : null,
          errorMessage: isDownWindow ? 'Service Unavailable' : null,
          isDegraded: isDegradedWindow,
        ),
      );
    }
    return results;
  }

  DashboardSnapshot snapshot() {
    final up = monitors.where((m) => m.currentStatus == MonitorStatus.up).length;
    final down =
        monitors.where((m) => m.currentStatus == MonitorStatus.down).length;
    final degraded =
        monitors.where((m) => m.currentStatus == MonitorStatus.degraded).length;
    final paused =
        monitors.where((m) => m.currentStatus == MonitorStatus.paused).length;
    final availability = monitors.isEmpty
        ? 100.0
        : monitors.map((m) => m.uptimePercent24h).reduce((a, b) => a + b) /
            monitors.length;
    return DashboardSnapshot(
      total: monitors.length,
      up: up,
      down: down,
      degraded: degraded,
      paused: paused,
      availabilityPercent: availability,
      generatedAt: now,
    );
  }

  /// The user-owned slice of this seed, as JSON.
  ///
  /// Simulated telemetry (check results, SSL info, incidents, alert history) is
  /// deliberately left out: it is generated, not entered by the user, and it
  /// would grow without bound.
  Map<String, dynamic> toSnapshot() {
    return {
      'version': snapshotVersion,
      'savedAt': DateTime.now().toUtc().toIso8601String(),
      'monitors': [for (final monitor in monitors) monitor.toJson()],
      'groups': [for (final group in groups) group.toJson()],
      'settings': settings.toJson(),
      'notificationProfiles': [for (final p in profiles) p.toJson()],
      // Checks are performed on this device, so their results are real data
      // worth keeping. Capped per monitor by kMaxStoredChecksPerMonitor.
      'mutedUntil': {
        for (final entry in mutedUntil.entries)
          entry.key: entry.value.toIso8601String(),
      },
      'checks': {
        for (final entry in checksByMonitor.entries)
          entry.key: [for (final check in entry.value) check.toJson()],
      },
    };
  }

  /// Replaces the user-owned slice with a previously saved [snapshot].
  ///
  /// Every section is decoded independently and a section that fails to parse
  /// is skipped, so a partially damaged file still restores what it can.
  void restoreSnapshot(Map<String, dynamic> snapshot) {
    final version = snapshot['version'];
    // A file written by a newer build may use a shape this one cannot read.
    if (version is! int || version > snapshotVersion) return;

    final restoredMonitors = _decodeList(snapshot['monitors'], Monitor.fromJson);
    if (restoredMonitors != null) {
      monitors = restoredMonitors;
      // Generated history belongs to monitors that no longer exist.
      final ids = {for (final monitor in monitors) monitor.id};
      sslByMonitor.removeWhere((id, _) => !ids.contains(id));
      incidents.removeWhere((i) => !ids.contains(i.monitorId));
      alerts.removeWhere((a) => !ids.contains(a.monitorId));
      session = session.copyWith(
        user: session.user.copyWith(monitorUsage: monitors.length),
      );
    }

    final rawMuted = snapshot['mutedUntil'];
    if (rawMuted is Map) {
      mutedUntil.clear();
      for (final entry in rawMuted.entries) {
        final key = entry.key;
        final value = entry.value;
        if (key is! String || value is! String) continue;
        final parsed = DateTime.tryParse(value);
        if (parsed != null) mutedUntil[key] = parsed;
      }
    }

    final rawChecks = snapshot['checks'];
    if (rawChecks is Map) {
      final restoredChecks = <String, List<CheckResult>>{};
      for (final entry in rawChecks.entries) {
        final key = entry.key;
        if (key is! String) continue;
        final decoded = _decodeList(entry.value, CheckResult.fromJson);
        if (decoded != null && decoded.isNotEmpty) restoredChecks[key] = decoded;
      }
      checksByMonitor
        ..clear()
        ..addAll(restoredChecks);
    }

    final restoredGroups = _decodeList(snapshot['groups'], MonitorGroup.fromJson);
    if (restoredGroups != null) groups = restoredGroups;

    final restoredProfiles =
        _decodeList(snapshot['notificationProfiles'], NotificationProfile.fromJson);
    if (restoredProfiles != null) profiles = restoredProfiles;

    // Whatever ended up in either section, history for a monitor that is gone
    // is dead weight.
    final liveIds = {for (final monitor in monitors) monitor.id};
    checksByMonitor.removeWhere((id, _) => !liveIds.contains(id));
    mutedUntil.removeWhere((id, _) => !liveIds.contains(id));

    final rawSettings = snapshot['settings'];
    if (rawSettings is Map<String, dynamic>) {
      try {
        settings = UserSettings.fromJson(rawSettings);
      } catch (error) {
        debugPrint('Uplert: skipped unreadable saved settings ($error)');
      }
    }
  }

  static List<T>? _decodeList<T>(
    Object? raw,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (raw is! List) return null;
    final out = <T>[];
    for (final entry in raw) {
      if (entry is! Map<String, dynamic>) continue;
      try {
        out.add(fromJson(entry));
      } catch (error) {
        debugPrint('Uplert: skipped unreadable saved $T ($error)');
      }
    }
    return out;
  }

  /// Clears monitors and related history while keeping auth/security defaults.
  void clearAllData({String displayName = 'Administrator'}) {
    monitors.clear();
    mutedUntil.clear();
    checksByMonitor.clear();
    sslByMonitor.clear();
    incidents.clear();
    alerts.clear();
    groups = [
      for (final group in groups) group.copyWith(monitorIds: const <String>[]),
    ];

    final keepPasscode = settings.passcodeEnabled;
    final keepLength = settings.passcodeLength;
    final keepBio = settings.biometricUnlockEnabled;
    final keepAutoLock = settings.autoLockTiming;
    final keepWipe = settings.wipeAfterTenFailedAttempts;
    final keepObscure = settings.obscureAppSwitcher;
    final keepScreenshots = settings.blockScreenshotsAndroid;
    final keepPinning = settings.certificatePinningEnabled;

    settings = UserSettings(
      passcodeEnabled: keepPasscode,
      passcodeLength: keepLength,
      biometricUnlockEnabled: keepBio,
      autoLockTiming: keepAutoLock,
      wipeAfterTenFailedAttempts: keepWipe,
      obscureAppSwitcher: keepObscure,
      blockScreenshotsAndroid: keepScreenshots,
      certificatePinningEnabled: keepPinning,
    );

    session = session.copyWith(
      user: session.user.copyWith(
        name: displayName,
        monitorUsage: 0,
      ),
    );
  }
}

class DashboardSnapshot {
  const DashboardSnapshot({
    required this.total,
    required this.up,
    required this.down,
    required this.degraded,
    required this.paused,
    required this.availabilityPercent,
    required this.generatedAt,
  });

  final int total;
  final int up;
  final int down;
  final int degraded;
  final int paused;
  final double availabilityPercent;
  final DateTime generatedAt;
}
