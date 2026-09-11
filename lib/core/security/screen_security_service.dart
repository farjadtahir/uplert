import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Applies the screen-privacy settings to the native window.
///
/// On Android both settings map onto `FLAG_SECURE`, which blocks screenshots
/// and screen recording and blanks the recents-switcher thumbnail. On iOS only
/// the app-switcher setting can be honoured, by covering the window while the
/// app is inactive; iOS gives apps no way to block screenshots.
class ScreenSecurityService {
  const ScreenSecurityService({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel('uplert/screen_security');

  final MethodChannel _channel;

  Future<void> apply({
    required bool blockScreenshots,
    required bool obscureAppSwitcher,
  }) async {
    final enabled = blockScreenshots || obscureAppSwitcher;
    try {
      await _channel.invokeMethod<bool>('setSecure', {'enabled': enabled});
    } on MissingPluginException {
      // Desktop and test hosts have no implementation; nothing to secure.
    } catch (error) {
      debugPrint('Uplert: could not apply screen privacy ($error)');
    }
  }
}
