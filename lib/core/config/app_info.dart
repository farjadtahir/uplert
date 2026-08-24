import 'env.dart';

/// App metadata surfaced in settings and native shells.
abstract final class AppInfo {
  static const version = '1.0.0';
  static const buildNumber = '1';

  static String get flavor => Env.appFlavor;

  static String get displayName => switch (Env.appFlavor) {
        'production' => 'Uplert',
        'staging' => 'Uplert Staging',
        _ => 'Uplert Dev',
      };

  static String get versionLabel => '$version+$buildNumber';
}
