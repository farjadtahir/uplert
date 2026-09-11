import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Uplert'**
  String get appName;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navIncidents.
  ///
  /// In en, this message translates to:
  /// **'Incidents'**
  String get navIncidents;

  /// No description provided for @navAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get navAnalytics;

  /// No description provided for @navAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get navAlerts;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @statusUp.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get statusUp;

  /// No description provided for @statusDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get statusDown;

  /// No description provided for @statusDegraded.
  ///
  /// In en, this message translates to:
  /// **'Degraded'**
  String get statusDegraded;

  /// No description provided for @statusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statusPaused;

  /// No description provided for @statusMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get statusMaintenance;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// No description provided for @priorityCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get priorityCritical;

  /// No description provided for @priorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get priorityHigh;

  /// No description provided for @priorityNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get priorityNormal;

  /// No description provided for @priorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get priorityLow;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @pullToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh'**
  String get pullToRefresh;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated {time}'**
  String lastUpdated(String time);

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Showing cached data.'**
  String get offlineBanner;

  /// No description provided for @emptyMonitorsTitle.
  ///
  /// In en, this message translates to:
  /// **'No monitors yet'**
  String get emptyMonitorsTitle;

  /// No description provided for @emptyMonitorsBody.
  ///
  /// In en, this message translates to:
  /// **'Add your first monitor to start tracking uptime.'**
  String get emptyMonitorsBody;

  /// No description provided for @emptyMonitorsAction.
  ///
  /// In en, this message translates to:
  /// **'Add monitor'**
  String get emptyMonitorsAction;

  /// No description provided for @errorGenericTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorGenericTitle;

  /// No description provided for @errorGenericBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this data. Check your connection and try again.'**
  String get errorGenericBody;

  /// No description provided for @monitorsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No monitors} one{1 monitor} other{{count} monitors}}'**
  String monitorsCount(int count);

  /// No description provided for @availability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get availability;

  /// No description provided for @responseTime.
  ///
  /// In en, this message translates to:
  /// **'Response time'**
  String get responseTime;

  /// No description provided for @uptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get uptime;

  /// No description provided for @checkNow.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get checkNow;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @muteOneHour.
  ///
  /// In en, this message translates to:
  /// **'Mute 1 hour'**
  String get muteOneHour;

  /// No description provided for @acknowledge.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge'**
  String get acknowledge;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @totalMonitors.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalMonitors;

  /// No description provided for @mockModeBanner.
  ///
  /// In en, this message translates to:
  /// **'Mock data mode'**
  String get mockModeBanner;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Uplert'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Know the moment your sites go down.'**
  String get welcomeSubtitle;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @passcodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Incorrect passcode. Try again.'**
  String get passcodeFailed;

  /// No description provided for @passcodeMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passcodes do not match. Start over.'**
  String get passcodeMismatch;

  /// No description provided for @createPasscodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Create passcode'**
  String get createPasscodeTitle;

  /// No description provided for @createPasscodeBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a 4-digit passcode to unlock Uplert on this device.'**
  String get createPasscodeBody;

  /// No description provided for @confirmPasscodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm passcode'**
  String get confirmPasscodeTitle;

  /// No description provided for @confirmPasscodeBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the same passcode again.'**
  String get confirmPasscodeBody;

  /// No description provided for @passcodeStep.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String passcodeStep(int current, int total);

  /// No description provided for @startOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get startOver;

  /// No description provided for @enterPasscodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter passcode'**
  String get enterPasscodeTitle;

  /// No description provided for @enterPasscodeBody.
  ///
  /// In en, this message translates to:
  /// **'Unlock Uplert to view your monitors.'**
  String get enterPasscodeBody;

  /// No description provided for @biometricsPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable biometric unlock?'**
  String get biometricsPromptTitle;

  /// No description provided for @biometricsPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Use Face ID, Touch ID or fingerprint to unlock Uplert quickly.'**
  String get biometricsPromptBody;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @msUnit.
  ///
  /// In en, this message translates to:
  /// **'{value} ms'**
  String msUnit(int value);

  /// No description provided for @nextCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Next check in {time}'**
  String nextCheckIn(String time);

  /// No description provided for @noIncidentsTitle.
  ///
  /// In en, this message translates to:
  /// **'No incidents'**
  String get noIncidentsTitle;

  /// No description provided for @noIncidentsBody.
  ///
  /// In en, this message translates to:
  /// **'All clear. Incidents will appear here when monitors go down.'**
  String get noIncidentsBody;

  /// No description provided for @noAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'No alerts'**
  String get noAlertsTitle;

  /// No description provided for @noAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'Delivered alerts will show up in this inbox.'**
  String get noAlertsBody;

  /// No description provided for @analyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analyticsTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @dataAndSync.
  ///
  /// In en, this message translates to:
  /// **'Data & sync'**
  String get dataAndSync;

  /// No description provided for @integrations.
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get integrations;

  /// No description provided for @accountAndAbout.
  ///
  /// In en, this message translates to:
  /// **'Account & about'**
  String get accountAndAbout;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeMode;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @amoledBlack.
  ///
  /// In en, this message translates to:
  /// **'AMOLED true black'**
  String get amoledBlack;

  /// No description provided for @amoledBlackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use pure black backgrounds in dark mode'**
  String get amoledBlackSubtitle;

  /// No description provided for @listDensity.
  ///
  /// In en, this message translates to:
  /// **'List density'**
  String get listDensity;

  /// No description provided for @densityCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get densityCompact;

  /// No description provided for @densityComfortable.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get densityComfortable;

  /// No description provided for @comingInLaterPhase.
  ///
  /// In en, this message translates to:
  /// **'Available in a later phase'**
  String get comingInLaterPhase;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get comingSoon;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @localInstance.
  ///
  /// In en, this message translates to:
  /// **'Local self-hosted instance'**
  String get localInstance;

  /// No description provided for @localOperator.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get localOperator;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @displayNameHint.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get displayNameHint;

  /// No description provided for @editDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Edit display name'**
  String get editDisplayName;

  /// No description provided for @tapToEditDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Tap to change display name'**
  String get tapToEditDisplayName;

  /// No description provided for @displayNameUpdated.
  ///
  /// In en, this message translates to:
  /// **'Display name updated'**
  String get displayNameUpdated;

  /// No description provided for @passcodeProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected by device passcode'**
  String get passcodeProtected;

  /// No description provided for @refreshInterval.
  ///
  /// In en, this message translates to:
  /// **'Refresh every {seconds}s'**
  String refreshInterval(int seconds);

  /// No description provided for @versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(String version);

  /// No description provided for @buildEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get buildEnvironment;

  /// No description provided for @buildEnvironmentValue.
  ///
  /// In en, this message translates to:
  /// **'Build · {flavor}'**
  String buildEnvironmentValue(String flavor);

  /// No description provided for @monitorUsage.
  ///
  /// In en, this message translates to:
  /// **'{used} / {limit} monitors'**
  String monitorUsage(int used, int limit);

  /// No description provided for @signOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign out and return to the passcode screen?'**
  String get signOutConfirm;

  /// No description provided for @monitorsDownBanner.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 monitor currently down} other{{count} monitors currently down}}'**
  String monitorsDownBanner(int count);

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @clearAllData.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAllData;

  /// No description provided for @clearAllDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove all sites and reset preferences'**
  String get clearAllDataSubtitle;

  /// No description provided for @clearAllDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'This removes every monitor, alert, and incident, resets appearance preferences, and restores the display name to Administrator. Your passcode is kept.'**
  String get clearAllDataConfirm;

  /// No description provided for @clearAllDataDone.
  ///
  /// In en, this message translates to:
  /// **'App data cleared'**
  String get clearAllDataDone;

  /// No description provided for @deleteMonitorTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete site?'**
  String get deleteMonitorTitle;

  /// No description provided for @deleteMonitorConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove “{name}” and its history? This cannot be undone.'**
  String deleteMonitorConfirm(String name);

  /// No description provided for @monitorDeleted.
  ///
  /// In en, this message translates to:
  /// **'Site deleted'**
  String get monitorDeleted;

  /// No description provided for @leastReliable.
  ///
  /// In en, this message translates to:
  /// **'Least reliable'**
  String get leastReliable;

  /// No description provided for @dashboardOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get dashboardOverview;

  /// No description provided for @allSystemsOperational.
  ///
  /// In en, this message translates to:
  /// **'All systems operational'**
  String get allSystemsOperational;

  /// No description provided for @needsAttention.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 monitor needs attention} other{{count} monitors need attention}}'**
  String needsAttention(int count);

  /// No description provided for @monitorsSection.
  ///
  /// In en, this message translates to:
  /// **'Monitors'**
  String get monitorsSection;

  /// No description provided for @availability24h.
  ///
  /// In en, this message translates to:
  /// **'24-hour availability'**
  String get availability24h;

  /// No description provided for @lastChecked.
  ///
  /// In en, this message translates to:
  /// **'Last check'**
  String get lastChecked;

  /// No description provided for @uptime24h.
  ///
  /// In en, this message translates to:
  /// **'{value}% uptime · 24h'**
  String uptime24h(String value);

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(int count);

  /// No description provided for @monitorsDegradedBanner.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 monitor is degraded} other{{count} monitors are degraded}}'**
  String monitorsDegradedBanner(int count);

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @sortStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get sortStatus;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @sortResponseTime.
  ///
  /// In en, this message translates to:
  /// **'Response time'**
  String get sortResponseTime;

  /// No description provided for @sortUptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get sortUptime;

  /// No description provided for @sortPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get sortPriority;

  /// No description provided for @searchMonitors.
  ///
  /// In en, this message translates to:
  /// **'Search monitors'**
  String get searchMonitors;

  /// No description provided for @noChecksYet.
  ///
  /// In en, this message translates to:
  /// **'No checks in this period'**
  String get noChecksYet;

  /// No description provided for @statusTimeline.
  ///
  /// In en, this message translates to:
  /// **'Status timeline'**
  String get statusTimeline;

  /// No description provided for @recentChecks.
  ///
  /// In en, this message translates to:
  /// **'Recent checks'**
  String get recentChecks;

  /// No description provided for @sslCertificate.
  ///
  /// In en, this message translates to:
  /// **'SSL certificate'**
  String get sslCertificate;

  /// No description provided for @sslIssuer.
  ///
  /// In en, this message translates to:
  /// **'Issuer: {issuer}'**
  String sslIssuer(String issuer);

  /// No description provided for @sslExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String sslExpires(String date);

  /// No description provided for @sslDaysRemaining.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{1 day remaining} other{{days} days remaining}}'**
  String sslDaysRemaining(int days);

  /// No description provided for @addMonitorTitle.
  ///
  /// In en, this message translates to:
  /// **'Add monitor'**
  String get addMonitorTitle;

  /// No description provided for @editMonitorTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit monitor'**
  String get editMonitorTitle;

  /// No description provided for @formStepBasics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get formStepBasics;

  /// No description provided for @formStepSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get formStepSchedule;

  /// No description provided for @formStepAlerting.
  ///
  /// In en, this message translates to:
  /// **'Alerting'**
  String get formStepAlerting;

  /// No description provided for @formStepAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get formStepAdvanced;

  /// No description provided for @formSectionTarget.
  ///
  /// In en, this message translates to:
  /// **'What to monitor'**
  String get formSectionTarget;

  /// No description provided for @formSectionTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Give it a name and the address to check.'**
  String get formSectionTargetHint;

  /// No description provided for @formSectionOrganisation.
  ///
  /// In en, this message translates to:
  /// **'Organisation'**
  String get formSectionOrganisation;

  /// No description provided for @formStepCounter.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String formStepCounter(int current, int total);

  /// No description provided for @monitorName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get monitorName;

  /// No description provided for @monitorUrl.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get monitorUrl;

  /// No description provided for @monitorUrlHint.
  ///
  /// In en, this message translates to:
  /// **'example.com or https://example.com'**
  String get monitorUrlHint;

  /// No description provided for @monitorType.
  ///
  /// In en, this message translates to:
  /// **'Monitor type'**
  String get monitorType;

  /// No description provided for @monitorTypeKeyword.
  ///
  /// In en, this message translates to:
  /// **'Keyword'**
  String get monitorTypeKeyword;

  /// No description provided for @monitorTypeTcp.
  ///
  /// In en, this message translates to:
  /// **'TCP port'**
  String get monitorTypeTcp;

  /// No description provided for @monitorTypeSsl.
  ///
  /// In en, this message translates to:
  /// **'SSL expiry'**
  String get monitorTypeSsl;

  /// No description provided for @monitorTypeHeartbeat.
  ///
  /// In en, this message translates to:
  /// **'Heartbeat'**
  String get monitorTypeHeartbeat;

  /// No description provided for @httpMethod.
  ///
  /// In en, this message translates to:
  /// **'HTTP method'**
  String get httpMethod;

  /// No description provided for @keywordMustContain.
  ///
  /// In en, this message translates to:
  /// **'Keyword must contain'**
  String get keywordMustContain;

  /// No description provided for @keywordMustNotContain.
  ///
  /// In en, this message translates to:
  /// **'Keyword must not contain'**
  String get keywordMustNotContain;

  /// No description provided for @monitorGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get monitorGroup;

  /// No description provided for @monitorTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get monitorTags;

  /// No description provided for @monitorTagsHint.
  ///
  /// In en, this message translates to:
  /// **'production, api, critical'**
  String get monitorTagsHint;

  /// No description provided for @monitorNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get monitorNotes;

  /// No description provided for @checkInterval.
  ///
  /// In en, this message translates to:
  /// **'Check interval'**
  String get checkInterval;

  /// No description provided for @timeoutSeconds.
  ///
  /// In en, this message translates to:
  /// **'Timeout (seconds)'**
  String get timeoutSeconds;

  /// No description provided for @retriesBeforeDown.
  ///
  /// In en, this message translates to:
  /// **'Retries before down'**
  String get retriesBeforeDown;

  /// No description provided for @followRedirects.
  ///
  /// In en, this message translates to:
  /// **'Follow redirects'**
  String get followRedirects;

  /// No description provided for @followRedirectsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Follow HTTP 3xx responses'**
  String get followRedirectsSubtitle;

  /// No description provided for @verifySsl.
  ///
  /// In en, this message translates to:
  /// **'Verify SSL'**
  String get verifySsl;

  /// No description provided for @verifySslSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Validate TLS certificate chain'**
  String get verifySslSubtitle;

  /// No description provided for @startPausedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Do not run checks until resumed'**
  String get startPausedSubtitle;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @bypassQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Bypass quiet hours'**
  String get bypassQuietHours;

  /// No description provided for @bypassQuietHoursSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Deliver alerts even during quiet hours'**
  String get bypassQuietHoursSubtitle;

  /// No description provided for @repeatUntilAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Repeat until acknowledged'**
  String get repeatUntilAcknowledged;

  /// No description provided for @repeatUntilAcknowledgedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Re-notify while down until acknowledged'**
  String get repeatUntilAcknowledgedSubtitle;

  /// No description provided for @degradedThresholdMs.
  ///
  /// In en, this message translates to:
  /// **'Degraded threshold (ms)'**
  String get degradedThresholdMs;

  /// No description provided for @degradedThresholdHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — alert when response exceeds this'**
  String get degradedThresholdHint;

  /// No description provided for @expectedStatusCodes.
  ///
  /// In en, this message translates to:
  /// **'Expected status codes'**
  String get expectedStatusCodes;

  /// No description provided for @sslExpiryWarningDays.
  ///
  /// In en, this message translates to:
  /// **'SSL expiry warning (days)'**
  String get sslExpiryWarningDays;

  /// No description provided for @domainExpiryWarningDays.
  ///
  /// In en, this message translates to:
  /// **'Domain expiry warning (days)'**
  String get domainExpiryWarningDays;

  /// No description provided for @daysUnit.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get daysUnit;

  /// No description provided for @testCheck.
  ///
  /// In en, this message translates to:
  /// **'Test check'**
  String get testCheck;

  /// No description provided for @testCheckResult.
  ///
  /// In en, this message translates to:
  /// **'HTTP {code} · {ms} ms'**
  String testCheckResult(String code, int ms);

  /// No description provided for @monitorSaved.
  ///
  /// In en, this message translates to:
  /// **'Monitor saved'**
  String get monitorSaved;

  /// No description provided for @unsavedChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get unsavedChangesTitle;

  /// No description provided for @unsavedChangesBody.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Discard them and leave?'**
  String get unsavedChangesBody;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequired;

  /// No description provided for @validationInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid value'**
  String get validationInvalid;

  /// No description provided for @validationRange.
  ///
  /// In en, this message translates to:
  /// **'Value is out of range'**
  String get validationRange;

  /// No description provided for @notificationSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions, quiet hours, and test alerts'**
  String get notificationSettingsSubtitle;

  /// No description provided for @notificationPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get notificationPermissions;

  /// No description provided for @systemPermission.
  ///
  /// In en, this message translates to:
  /// **'System notification permission'**
  String get systemPermission;

  /// No description provided for @permissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Granted'**
  String get permissionGranted;

  /// No description provided for @permissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Denied — tap to request'**
  String get permissionDenied;

  /// No description provided for @permissionProvisional.
  ///
  /// In en, this message translates to:
  /// **'Provisional'**
  String get permissionProvisional;

  /// No description provided for @permissionUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get permissionUnknown;

  /// No description provided for @masterMute.
  ///
  /// In en, this message translates to:
  /// **'Master mute'**
  String get masterMute;

  /// No description provided for @masterMuteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Silence all notification banners'**
  String get masterMuteSubtitle;

  /// No description provided for @quietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get quietHours;

  /// No description provided for @quietHoursSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Suppress alerts during configured hours'**
  String get quietHoursSubtitle;

  /// No description provided for @testNotification.
  ///
  /// In en, this message translates to:
  /// **'Send test notification'**
  String get testNotification;

  /// No description provided for @testNotificationSent.
  ///
  /// In en, this message translates to:
  /// **'Test notification sent'**
  String get testNotificationSent;

  /// No description provided for @testNotificationHint.
  ///
  /// In en, this message translates to:
  /// **'Simulates an inbound push and records it in the alerts inbox.'**
  String get testNotificationHint;

  /// No description provided for @testNotificationHintLocal.
  ///
  /// In en, this message translates to:
  /// **'Delivers a local notification on this device and records it in the alerts inbox. FCM is not configured.'**
  String get testNotificationHintLocal;

  /// No description provided for @testNotificationHintFcm.
  ///
  /// In en, this message translates to:
  /// **'Delivers a local preview of an inbound FCM alert and records it in the alerts inbox.'**
  String get testNotificationHintFcm;

  /// No description provided for @notificationDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get notificationDelivery;

  /// No description provided for @notificationDeliveryLocal.
  ///
  /// In en, this message translates to:
  /// **'Local notifications'**
  String get notificationDeliveryLocal;

  /// No description provided for @notificationDeliveryLocalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts are shown on-device. Enable FCM when Firebase is configured.'**
  String get notificationDeliveryLocalSubtitle;

  /// No description provided for @notificationDeliveryFcm.
  ///
  /// In en, this message translates to:
  /// **'Push (FCM)'**
  String get notificationDeliveryFcm;

  /// No description provided for @notificationDeliveryFcmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remote push via Firebase with local presentation.'**
  String get notificationDeliveryFcmSubtitle;

  /// No description provided for @securitySettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Passcode, biometrics, auto-lock, and sessions'**
  String get securitySettingsSubtitle;

  /// No description provided for @passcodeSection.
  ///
  /// In en, this message translates to:
  /// **'Passcode'**
  String get passcodeSection;

  /// No description provided for @changePasscode.
  ///
  /// In en, this message translates to:
  /// **'Change passcode'**
  String get changePasscode;

  /// No description provided for @passcodeChanged.
  ///
  /// In en, this message translates to:
  /// **'Passcode updated'**
  String get passcodeChanged;

  /// No description provided for @enterCurrentPasscode.
  ///
  /// In en, this message translates to:
  /// **'Enter current passcode'**
  String get enterCurrentPasscode;

  /// No description provided for @passcodeLength.
  ///
  /// In en, this message translates to:
  /// **'Passcode length'**
  String get passcodeLength;

  /// No description provided for @passcodeLengthLabel.
  ///
  /// In en, this message translates to:
  /// **'{digits}-digit passcode'**
  String passcodeLengthLabel(int digits);

  /// No description provided for @changePasscodeToUpdateLength.
  ///
  /// In en, this message translates to:
  /// **'Change your passcode to switch length.'**
  String get changePasscodeToUpdateLength;

  /// No description provided for @biometricsSection.
  ///
  /// In en, this message translates to:
  /// **'Biometrics'**
  String get biometricsSection;

  /// No description provided for @biometricUnlock.
  ///
  /// In en, this message translates to:
  /// **'Biometric unlock'**
  String get biometricUnlock;

  /// No description provided for @biometricUnlockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use Face ID, Touch ID, or fingerprint'**
  String get biometricUnlockSubtitle;

  /// No description provided for @biometricUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get biometricUnavailable;

  /// No description provided for @useBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Unlock with biometrics'**
  String get useBiometrics;

  /// No description provided for @autoLock.
  ///
  /// In en, this message translates to:
  /// **'Auto-lock'**
  String get autoLock;

  /// No description provided for @autoLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Require passcode when returning to the app after it has been in the background.'**
  String get autoLockSubtitle;

  /// No description provided for @autoLockSelectedSummary.
  ///
  /// In en, this message translates to:
  /// **'Currently: {timing}'**
  String autoLockSelectedSummary(String timing);

  /// No description provided for @autoLockImmediately.
  ///
  /// In en, this message translates to:
  /// **'Immediate'**
  String get autoLockImmediately;

  /// No description provided for @autoLockImmediatelySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lock as soon as you leave the app'**
  String get autoLockImmediatelySubtitle;

  /// No description provided for @autoLockOneMinute.
  ///
  /// In en, this message translates to:
  /// **'1 minute'**
  String get autoLockOneMinute;

  /// No description provided for @autoLockOneMinuteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lock after 1 minute in the background'**
  String get autoLockOneMinuteSubtitle;

  /// No description provided for @autoLockFiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'5 minutes'**
  String get autoLockFiveMinutes;

  /// No description provided for @autoLockFiveMinutesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lock after 5 minutes in the background'**
  String get autoLockFiveMinutesSubtitle;

  /// No description provided for @autoLockFifteenMinutes.
  ///
  /// In en, this message translates to:
  /// **'15 minutes'**
  String get autoLockFifteenMinutes;

  /// No description provided for @autoLockFifteenMinutesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lock after 15 minutes in the background'**
  String get autoLockFifteenMinutesSubtitle;

  /// No description provided for @autoLockNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get autoLockNever;

  /// No description provided for @autoLockNeverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stay signed in until you sign out manually'**
  String get autoLockNeverSubtitle;

  /// No description provided for @privacySection.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacySection;

  /// No description provided for @obscureAppSwitcher.
  ///
  /// In en, this message translates to:
  /// **'Hide in app switcher'**
  String get obscureAppSwitcher;

  /// No description provided for @obscureAppSwitcherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Blur content when app is backgrounded'**
  String get obscureAppSwitcherSubtitle;

  /// No description provided for @blockScreenshots.
  ///
  /// In en, this message translates to:
  /// **'Block screenshots'**
  String get blockScreenshots;

  /// No description provided for @blockScreenshotsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prevent screenshots on Android'**
  String get blockScreenshotsSubtitle;

  /// No description provided for @wipeAfterTenFailures.
  ///
  /// In en, this message translates to:
  /// **'Wipe after 10 failures'**
  String get wipeAfterTenFailures;

  /// No description provided for @wipeAfterTenFailuresSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clear passcode after repeated failed attempts'**
  String get wipeAfterTenFailuresSubtitle;

  /// No description provided for @certificatePinning.
  ///
  /// In en, this message translates to:
  /// **'Certificate pinning'**
  String get certificatePinning;

  /// No description provided for @certificatePinningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pin TLS certificates for self-hosted API'**
  String get certificatePinningSubtitle;

  /// No description provided for @activeSessions.
  ///
  /// In en, this message translates to:
  /// **'Active sessions'**
  String get activeSessions;

  /// No description provided for @signOutEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Sign out everywhere'**
  String get signOutEverywhere;

  /// No description provided for @signOutEverywhereSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke all registered devices'**
  String get signOutEverywhereSubtitle;

  /// No description provided for @lockoutMessage.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in {seconds}s.'**
  String lockoutMessage(int seconds);

  /// No description provided for @dataWipedMessage.
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts. Passcode was reset.'**
  String get dataWipedMessage;

  /// No description provided for @incidentStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get incidentStatusOpen;

  /// No description provided for @incidentStatusAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get incidentStatusAcknowledged;

  /// No description provided for @incidentStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get incidentStatusResolved;

  /// No description provided for @incidentTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get incidentTimeline;

  /// No description provided for @incidentStarted.
  ///
  /// In en, this message translates to:
  /// **'Incident started'**
  String get incidentStarted;

  /// No description provided for @incidentAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get incidentAcknowledged;

  /// No description provided for @incidentResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get incidentResolved;

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count}s'**
  String durationSeconds(int count);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String durationMinutes(int count);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String durationHours(int count);

  /// No description provided for @incidentDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration: {duration}'**
  String incidentDurationLabel(String duration);

  /// No description provided for @affectedRegions.
  ///
  /// In en, this message translates to:
  /// **'Affected regions'**
  String get affectedRegions;

  /// No description provided for @viewMonitor.
  ///
  /// In en, this message translates to:
  /// **'View monitor'**
  String get viewMonitor;

  /// No description provided for @rootCauseNote.
  ///
  /// In en, this message translates to:
  /// **'Root cause note'**
  String get rootCauseNote;

  /// No description provided for @resolve.
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get resolve;

  /// No description provided for @analyticsRange24h.
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get analyticsRange24h;

  /// No description provided for @analyticsRange7d.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get analyticsRange7d;

  /// No description provided for @analyticsRange30d.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get analyticsRange30d;

  /// No description provided for @analyticsAvailabilitySection.
  ///
  /// In en, this message translates to:
  /// **'Monitor status'**
  String get analyticsAvailabilitySection;

  /// No description provided for @analyticsUptimeByMonitor.
  ///
  /// In en, this message translates to:
  /// **'Uptime by monitor'**
  String get analyticsUptimeByMonitor;

  /// No description provided for @analyticsIncidentFrequency.
  ///
  /// In en, this message translates to:
  /// **'Incident frequency'**
  String get analyticsIncidentFrequency;

  /// No description provided for @analyticsSlowestMonitors.
  ///
  /// In en, this message translates to:
  /// **'Slowest monitors'**
  String get analyticsSlowestMonitors;

  /// No description provided for @alertFilterUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get alertFilterUnread;

  /// No description provided for @alertTypeWentDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get alertTypeWentDown;

  /// No description provided for @alertTypeRecovered.
  ///
  /// In en, this message translates to:
  /// **'Recovered'**
  String get alertTypeRecovered;

  /// No description provided for @alertTypeDegraded.
  ///
  /// In en, this message translates to:
  /// **'Degraded'**
  String get alertTypeDegraded;

  /// No description provided for @alertTypeSsl.
  ///
  /// In en, this message translates to:
  /// **'SSL expiring'**
  String get alertTypeSsl;

  /// No description provided for @alertTypeSslInvalid.
  ///
  /// In en, this message translates to:
  /// **'SSL invalid'**
  String get alertTypeSslInvalid;

  /// No description provided for @alertTypeDomain.
  ///
  /// In en, this message translates to:
  /// **'Domain expiring'**
  String get alertTypeDomain;

  /// No description provided for @alertTypeKeyword.
  ///
  /// In en, this message translates to:
  /// **'Keyword missing'**
  String get alertTypeKeyword;

  /// No description provided for @alertTypeStatusCode.
  ///
  /// In en, this message translates to:
  /// **'Unexpected status'**
  String get alertTypeStatusCode;

  /// No description provided for @alertTypeCheckError.
  ///
  /// In en, this message translates to:
  /// **'Check error'**
  String get alertTypeCheckError;

  /// No description provided for @alertTypeMaintenanceStart.
  ///
  /// In en, this message translates to:
  /// **'Maintenance started'**
  String get alertTypeMaintenanceStart;

  /// No description provided for @alertTypeMaintenanceEnd.
  ///
  /// In en, this message translates to:
  /// **'Maintenance ended'**
  String get alertTypeMaintenanceEnd;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @responseTimeChartSummary.
  ///
  /// In en, this message translates to:
  /// **'Response time chart with {count} checks, latest {latestMs} milliseconds'**
  String responseTimeChartSummary(int count, int latestMs);

  /// No description provided for @passcodeDigitEntered.
  ///
  /// In en, this message translates to:
  /// **'Digit entered'**
  String get passcodeDigitEntered;

  /// No description provided for @passcodeDigitEmpty.
  ///
  /// In en, this message translates to:
  /// **'Digit empty'**
  String get passcodeDigitEmpty;

  /// No description provided for @passcodeDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get passcodeDelete;

  /// No description provided for @passcodeDigit.
  ///
  /// In en, this message translates to:
  /// **'Digit {digit}'**
  String passcodeDigit(String digit);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
