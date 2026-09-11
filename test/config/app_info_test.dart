import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:uplert/core/config/app_info.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('AppInfo reports the installed package version', () async {
    PackageInfo.setMockInitialValues(
      appName: 'Uplert',
      packageName: 'com.uplert.uplert',
      version: '2.3.4',
      buildNumber: '99',
      buildSignature: '',
    );
    await AppInfo.initialize();
    expect(AppInfo.version, '2.3.4');
    expect(AppInfo.buildNumber, '99');
    expect(AppInfo.versionLabel, '2.3.4+99');
  });

  test('AppInfo tolerates a second initialize call', () async {
    PackageInfo.setMockInitialValues(
      appName: 'Uplert',
      packageName: 'com.uplert.uplert',
      version: '1.0.3',
      buildNumber: '4',
      buildSignature: '',
    );
    await AppInfo.initialize();
    expect(AppInfo.versionLabel, '1.0.3+4');
  });
}
