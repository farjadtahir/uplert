// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Uplert';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navIncidents => 'Incidents';

  @override
  String get navAnalytics => 'Analytics';

  @override
  String get navAlerts => 'Alerts';

  @override
  String get navSettings => 'Settings';

  @override
  String get statusUp => 'Up';

  @override
  String get statusDown => 'Down';

  @override
  String get statusDegraded => 'Degraded';

  @override
  String get statusPaused => 'Paused';

  @override
  String get statusMaintenance => 'Maintenance';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get priorityCritical => 'Critical';

  @override
  String get priorityHigh => 'High';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityLow => 'Low';

  @override
  String get signOut => 'Sign out';

  @override
  String get continueLabel => 'Continue';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get search => 'Search';

  @override
  String get filterAll => 'All';

  @override
  String get pullToRefresh => 'Pull to refresh';

  @override
  String lastUpdated(String time) {
    return 'Last updated $time';
  }

  @override
  String get offlineBanner => 'You\'re offline. Showing cached data.';

  @override
  String get emptyMonitorsTitle => 'No monitors yet';

  @override
  String get emptyMonitorsBody =>
      'Add your first monitor to start tracking uptime.';

  @override
  String get emptyMonitorsAction => 'Add monitor';

  @override
  String get errorGenericTitle => 'Something went wrong';

  @override
  String get errorGenericBody =>
      'We couldn\'t load this data. Check your connection and try again.';

  @override
  String monitorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monitors',
      one: '1 monitor',
      zero: 'No monitors',
    );
    return '$_temp0';
  }

  @override
  String get availability => 'Availability';

  @override
  String get responseTime => 'Response time';

  @override
  String get uptime => 'Uptime';

  @override
  String get checkNow => 'Check now';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get muteOneHour => 'Mute 1 hour';

  @override
  String get acknowledge => 'Acknowledge';

  @override
  String get view => 'View';

  @override
  String get totalMonitors => 'Total';

  @override
  String get mockModeBanner => 'Mock data mode';

  @override
  String get welcomeTitle => 'Uplert';

  @override
  String get welcomeSubtitle => 'Know the moment your sites go down.';

  @override
  String get getStarted => 'Get started';

  @override
  String get passcodeFailed => 'Incorrect passcode. Try again.';

  @override
  String get passcodeMismatch => 'Passcodes do not match. Start over.';

  @override
  String get createPasscodeTitle => 'Create passcode';

  @override
  String get createPasscodeBody =>
      'Choose a 4-digit passcode to unlock Uplert on this device.';

  @override
  String get confirmPasscodeTitle => 'Confirm passcode';

  @override
  String get confirmPasscodeBody => 'Enter the same passcode again.';

  @override
  String passcodeStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get startOver => 'Start over';

  @override
  String get enterPasscodeTitle => 'Enter passcode';

  @override
  String get enterPasscodeBody => 'Unlock Uplert to view your monitors.';

  @override
  String get biometricsPromptTitle => 'Enable biometric unlock?';

  @override
  String get biometricsPromptBody =>
      'Use Face ID, Touch ID or fingerprint to unlock Uplert quickly.';

  @override
  String get enable => 'Enable';

  @override
  String get notNow => 'Not now';

  @override
  String msUnit(int value) {
    return '$value ms';
  }

  @override
  String nextCheckIn(String time) {
    return 'Next check in $time';
  }

  @override
  String get noIncidentsTitle => 'No incidents';

  @override
  String get noIncidentsBody =>
      'All clear. Incidents will appear here when monitors go down.';

  @override
  String get noAlertsTitle => 'No alerts';

  @override
  String get noAlertsBody => 'Delivered alerts will show up in this inbox.';

  @override
  String get analyticsTitle => 'Analytics';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get notifications => 'Notifications';

  @override
  String get security => 'Security';

  @override
  String get dataAndSync => 'Data & sync';

  @override
  String get integrations => 'Integrations';

  @override
  String get accountAndAbout => 'Account & about';

  @override
  String get themeMode => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get amoledBlack => 'AMOLED true black';

  @override
  String get amoledBlackSubtitle => 'Use pure black backgrounds in dark mode';

  @override
  String get listDensity => 'List density';

  @override
  String get densityCompact => 'Compact';

  @override
  String get densityComfortable => 'Comfortable';

  @override
  String get comingInLaterPhase => 'Available in a later phase';

  @override
  String get comingSoon => 'Soon';

  @override
  String get settingsGeneral => 'General';

  @override
  String get localInstance => 'Local self-hosted instance';

  @override
  String get localOperator => 'Administrator';

  @override
  String get displayName => 'Display name';

  @override
  String get displayNameHint => 'Administrator';

  @override
  String get editDisplayName => 'Edit display name';

  @override
  String get tapToEditDisplayName => 'Tap to change display name';

  @override
  String get displayNameUpdated => 'Display name updated';

  @override
  String get passcodeProtected => 'Protected by device passcode';

  @override
  String refreshInterval(int seconds) {
    return 'Refresh every ${seconds}s';
  }

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get buildEnvironment => 'Environment';

  @override
  String buildEnvironmentValue(String flavor) {
    return 'Build · $flavor';
  }

  @override
  String monitorUsage(int used, int limit) {
    return '$used / $limit monitors';
  }

  @override
  String get signOutConfirm => 'Sign out and return to the passcode screen?';

  @override
  String monitorsDownBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monitors currently down',
      one: '1 monitor currently down',
    );
    return '$_temp0';
  }

  @override
  String get clearAll => 'Clear all';

  @override
  String get clearAllData => 'Clear all';

  @override
  String get clearAllDataSubtitle => 'Remove all sites and reset preferences';

  @override
  String get clearAllDataConfirm =>
      'This removes every monitor, alert, and incident, resets appearance preferences, and restores the display name to Administrator. Your passcode is kept.';

  @override
  String get clearAllDataDone => 'App data cleared';

  @override
  String get deleteMonitorTitle => 'Delete site?';

  @override
  String deleteMonitorConfirm(String name) {
    return 'Remove “$name” and its history? This cannot be undone.';
  }

  @override
  String get monitorDeleted => 'Site deleted';

  @override
  String get leastReliable => 'Least reliable';

  @override
  String get dashboardOverview => 'Overview';

  @override
  String get allSystemsOperational => 'All systems operational';

  @override
  String needsAttention(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monitors need attention',
      one: '1 monitor needs attention',
    );
    return '$_temp0';
  }

  @override
  String get monitorsSection => 'Monitors';

  @override
  String get availability24h => '24-hour availability';

  @override
  String get lastChecked => 'Last check';

  @override
  String uptime24h(String value) {
    return '$value% uptime · 24h';
  }

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String monitorsDegradedBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monitors are degraded',
      one: '1 monitor is degraded',
    );
    return '$_temp0';
  }

  @override
  String get sortBy => 'Sort by';

  @override
  String get sortStatus => 'Status';

  @override
  String get sortName => 'Name';

  @override
  String get sortResponseTime => 'Response time';

  @override
  String get sortUptime => 'Uptime';

  @override
  String get sortPriority => 'Priority';

  @override
  String get searchMonitors => 'Search monitors';

  @override
  String get noChecksYet => 'No checks in this period';

  @override
  String get statusTimeline => 'Status timeline';

  @override
  String get recentChecks => 'Recent checks';

  @override
  String get sslCertificate => 'SSL certificate';

  @override
  String sslIssuer(String issuer) {
    return 'Issuer: $issuer';
  }

  @override
  String sslExpires(String date) {
    return 'Expires $date';
  }

  @override
  String sslDaysRemaining(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days remaining',
      one: '1 day remaining',
    );
    return '$_temp0';
  }

  @override
  String get addMonitorTitle => 'Add monitor';

  @override
  String get editMonitorTitle => 'Edit monitor';

  @override
  String get formStepBasics => 'Basics';

  @override
  String get formStepSchedule => 'Schedule';

  @override
  String get formStepAlerting => 'Alerting';

  @override
  String get formStepAdvanced => 'Advanced';

  @override
  String get formSectionTarget => 'What to monitor';

  @override
  String get formSectionTargetHint =>
      'Give it a name and the address to check.';

  @override
  String get formSectionOrganisation => 'Organisation';

  @override
  String formStepCounter(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get monitorName => 'Name';

  @override
  String get monitorUrl => 'URL';

  @override
  String get monitorUrlHint => 'example.com or https://example.com';

  @override
  String get monitorType => 'Monitor type';

  @override
  String get monitorTypeKeyword => 'Keyword';

  @override
  String get monitorTypeTcp => 'TCP port';

  @override
  String get monitorTypeSsl => 'SSL expiry';

  @override
  String get monitorTypeHeartbeat => 'Heartbeat';

  @override
  String get httpMethod => 'HTTP method';

  @override
  String get keywordMustContain => 'Keyword must contain';

  @override
  String get keywordMustNotContain => 'Keyword must not contain';

  @override
  String get monitorGroup => 'Group';

  @override
  String get monitorTags => 'Tags';

  @override
  String get monitorTagsHint => 'production, api, critical';

  @override
  String get monitorNotes => 'Notes';

  @override
  String get checkInterval => 'Check interval';

  @override
  String get timeoutSeconds => 'Timeout (seconds)';

  @override
  String get retriesBeforeDown => 'Retries before down';

  @override
  String get followRedirects => 'Follow redirects';

  @override
  String get followRedirectsSubtitle => 'Follow HTTP 3xx responses';

  @override
  String get verifySsl => 'Verify SSL';

  @override
  String get verifySslSubtitle => 'Validate TLS certificate chain';

  @override
  String get startPausedSubtitle => 'Do not run checks until resumed';

  @override
  String get priority => 'Priority';

  @override
  String get bypassQuietHours => 'Bypass quiet hours';

  @override
  String get bypassQuietHoursSubtitle =>
      'Deliver alerts even during quiet hours';

  @override
  String get repeatUntilAcknowledged => 'Repeat until acknowledged';

  @override
  String get repeatUntilAcknowledgedSubtitle =>
      'Re-notify while down until acknowledged';

  @override
  String get degradedThresholdMs => 'Degraded threshold (ms)';

  @override
  String get degradedThresholdHint =>
      'Optional — alert when response exceeds this';

  @override
  String get expectedStatusCodes => 'Expected status codes';

  @override
  String get sslExpiryWarningDays => 'SSL expiry warning (days)';

  @override
  String get domainExpiryWarningDays => 'Domain expiry warning (days)';

  @override
  String get daysUnit => 'days';

  @override
  String get testCheck => 'Test check';

  @override
  String testCheckResult(String code, int ms) {
    return 'HTTP $code · $ms ms';
  }

  @override
  String get monitorSaved => 'Monitor saved';

  @override
  String get unsavedChangesTitle => 'Discard changes?';

  @override
  String get unsavedChangesBody =>
      'You have unsaved changes. Discard them and leave?';

  @override
  String get discard => 'Discard';

  @override
  String get back => 'Back';

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationInvalid => 'Enter a valid value';

  @override
  String get validationRange => 'Value is out of range';

  @override
  String get notificationSettingsSubtitle =>
      'Permissions, quiet hours, and test alerts';

  @override
  String get notificationPermissions => 'Permissions';

  @override
  String get systemPermission => 'System notification permission';

  @override
  String get permissionGranted => 'Granted';

  @override
  String get permissionDenied => 'Denied — tap to request';

  @override
  String get permissionProvisional => 'Provisional';

  @override
  String get permissionUnknown => 'Unknown';

  @override
  String get masterMute => 'Master mute';

  @override
  String get masterMuteSubtitle => 'Silence all notification banners';

  @override
  String get quietHours => 'Quiet hours';

  @override
  String get quietHoursSubtitle => 'Suppress alerts during configured hours';

  @override
  String get testNotification => 'Send test notification';

  @override
  String get testNotificationSent => 'Test notification sent';

  @override
  String get testNotificationHint =>
      'Simulates an inbound push and records it in the alerts inbox.';

  @override
  String get testNotificationHintLocal =>
      'Delivers a local notification on this device and records it in the alerts inbox. FCM is not configured.';

  @override
  String get testNotificationHintFcm =>
      'Delivers a local preview of an inbound FCM alert and records it in the alerts inbox.';

  @override
  String get notificationDelivery => 'Delivery';

  @override
  String get notificationDeliveryLocal => 'Local notifications';

  @override
  String get notificationDeliveryLocalSubtitle =>
      'Alerts are shown on-device. Enable FCM when Firebase is configured.';

  @override
  String get notificationDeliveryFcm => 'Push (FCM)';

  @override
  String get notificationDeliveryFcmSubtitle =>
      'Remote push via Firebase with local presentation.';

  @override
  String get securitySettingsSubtitle =>
      'Passcode, biometrics, auto-lock, and sessions';

  @override
  String get passcodeSection => 'Passcode';

  @override
  String get changePasscode => 'Change passcode';

  @override
  String get passcodeChanged => 'Passcode updated';

  @override
  String get enterCurrentPasscode => 'Enter current passcode';

  @override
  String get passcodeLength => 'Passcode length';

  @override
  String passcodeLengthLabel(int digits) {
    return '$digits-digit passcode';
  }

  @override
  String get changePasscodeToUpdateLength =>
      'Change your passcode to switch length.';

  @override
  String get biometricsSection => 'Biometrics';

  @override
  String get biometricUnlock => 'Biometric unlock';

  @override
  String get biometricUnlockSubtitle => 'Use Face ID, Touch ID, or fingerprint';

  @override
  String get biometricUnavailable => 'Not available on this device';

  @override
  String get useBiometrics => 'Unlock with biometrics';

  @override
  String get autoLock => 'Auto-lock';

  @override
  String get autoLockSubtitle =>
      'Require passcode when returning to the app after it has been in the background.';

  @override
  String autoLockSelectedSummary(String timing) {
    return 'Currently: $timing';
  }

  @override
  String get autoLockImmediately => 'Immediate';

  @override
  String get autoLockImmediatelySubtitle => 'Lock as soon as you leave the app';

  @override
  String get autoLockOneMinute => '1 minute';

  @override
  String get autoLockOneMinuteSubtitle =>
      'Lock after 1 minute in the background';

  @override
  String get autoLockFiveMinutes => '5 minutes';

  @override
  String get autoLockFiveMinutesSubtitle =>
      'Lock after 5 minutes in the background';

  @override
  String get autoLockFifteenMinutes => '15 minutes';

  @override
  String get autoLockFifteenMinutesSubtitle =>
      'Lock after 15 minutes in the background';

  @override
  String get autoLockNever => 'Never';

  @override
  String get autoLockNeverSubtitle =>
      'Stay signed in until you sign out manually';

  @override
  String get privacySection => 'Privacy';

  @override
  String get obscureAppSwitcher => 'Hide in app switcher';

  @override
  String get obscureAppSwitcherSubtitle =>
      'Blur content when app is backgrounded';

  @override
  String get blockScreenshots => 'Block screenshots';

  @override
  String get blockScreenshotsSubtitle => 'Prevent screenshots on Android';

  @override
  String get wipeAfterTenFailures => 'Wipe after 10 failures';

  @override
  String get wipeAfterTenFailuresSubtitle =>
      'Clear passcode after repeated failed attempts';

  @override
  String get certificatePinning => 'Certificate pinning';

  @override
  String get certificatePinningSubtitle =>
      'Pin TLS certificates for self-hosted API';

  @override
  String get activeSessions => 'Active sessions';

  @override
  String get signOutEverywhere => 'Sign out everywhere';

  @override
  String get signOutEverywhereSubtitle => 'Revoke all registered devices';

  @override
  String lockoutMessage(int seconds) {
    return 'Too many attempts. Try again in ${seconds}s.';
  }

  @override
  String get dataWipedMessage =>
      'Too many failed attempts. Passcode was reset.';

  @override
  String get incidentStatusOpen => 'Open';

  @override
  String get incidentStatusAcknowledged => 'Acknowledged';

  @override
  String get incidentStatusResolved => 'Resolved';

  @override
  String get incidentTimeline => 'Timeline';

  @override
  String get incidentStarted => 'Incident started';

  @override
  String get incidentAcknowledged => 'Acknowledged';

  @override
  String get incidentResolved => 'Resolved';

  @override
  String durationSeconds(int count) {
    return '${count}s';
  }

  @override
  String durationMinutes(int count) {
    return '${count}m';
  }

  @override
  String durationHours(int count) {
    return '${count}h';
  }

  @override
  String incidentDurationLabel(String duration) {
    return 'Duration: $duration';
  }

  @override
  String get affectedRegions => 'Affected regions';

  @override
  String get viewMonitor => 'View monitor';

  @override
  String get rootCauseNote => 'Root cause note';

  @override
  String get resolve => 'Resolve';

  @override
  String get analyticsRange24h => '24 hours';

  @override
  String get analyticsRange7d => '7 days';

  @override
  String get analyticsRange30d => '30 days';

  @override
  String get analyticsAvailabilitySection => 'Monitor status';

  @override
  String get analyticsUptimeByMonitor => 'Uptime by monitor';

  @override
  String get analyticsIncidentFrequency => 'Incident frequency';

  @override
  String get analyticsSlowestMonitors => 'Slowest monitors';

  @override
  String get alertFilterUnread => 'Unread';

  @override
  String get alertTypeWentDown => 'Down';

  @override
  String get alertTypeRecovered => 'Recovered';

  @override
  String get alertTypeDegraded => 'Degraded';

  @override
  String get alertTypeSsl => 'SSL expiring';

  @override
  String get alertTypeSslInvalid => 'SSL invalid';

  @override
  String get alertTypeDomain => 'Domain expiring';

  @override
  String get alertTypeKeyword => 'Keyword missing';

  @override
  String get alertTypeStatusCode => 'Unexpected status';

  @override
  String get alertTypeCheckError => 'Check error';

  @override
  String get alertTypeMaintenanceStart => 'Maintenance started';

  @override
  String get alertTypeMaintenanceEnd => 'Maintenance ended';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String responseTimeChartSummary(int count, int latestMs) {
    return 'Response time chart with $count checks, latest $latestMs milliseconds';
  }

  @override
  String get passcodeDigitEntered => 'Digit entered';

  @override
  String get passcodeDigitEmpty => 'Digit empty';

  @override
  String get passcodeDelete => 'Delete';

  @override
  String passcodeDigit(String digit) {
    return 'Digit $digit';
  }
}
