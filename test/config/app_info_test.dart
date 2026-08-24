import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/config/app_info.dart';

void main() {
  test('AppInfo exposes version and flavor from compile-time env', () {
    expect(AppInfo.version, isNotEmpty);
    expect(AppInfo.buildNumber, isNotEmpty);
    expect(AppInfo.versionLabel, contains('+'));
    expect(AppInfo.displayName, isNotEmpty);
    expect(AppInfo.flavor, isNotEmpty);
  });
}
