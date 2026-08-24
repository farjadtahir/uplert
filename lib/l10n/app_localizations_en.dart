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
      'Choose a 6-digit passcode to unlock Uplert on this device.';

  @override
  String get confirmPasscodeTitle => 'Confirm passcode';

  @override
  String get confirmPasscodeBody => 'Enter the same passcode again.';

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
  String get localOperator => 'Operator';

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
}
