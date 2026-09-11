import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'env.dart';

/// App metadata surfaced in settings and native shells.
///
/// Version and build number come from the installed package, so Settings always
/// reflects the binary the user is actually running.
abstract final class AppInfo {
  static PackageInfo? _packageInfo;

  /// Reads package metadata. Safe to call more than once; a platform failure
  /// leaves the placeholders in place instead of blocking app start-up.
  static Future<void> initialize() async {
    try {
      _packageInfo = await PackageInfo.fromPlatform();
    } catch (error) {
      debugPrint('Uplert: could not read package info ($error)');
    }
  }

  static String get version => _packageInfo?.version ?? 'unknown';
  static String get buildNumber => _packageInfo?.buildNumber ?? '0';

  static String get flavor => Env.appFlavor;

  static String get displayName => switch (Env.appFlavor) {
        'production' => 'Uplert',
        'staging' => 'Uplert Staging',
        _ => 'Uplert Dev',
      };

  static String get versionLabel => '$version+$buildNumber';
}
