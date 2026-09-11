import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  /// Covers the app's content while it is off-screen, so the snapshot iOS
  /// takes for the app switcher shows nothing readable.
  private var privacyOverlay: UIView?
  private var obscureAppSwitcher = false

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: "uplert/screen_security",
      binaryMessenger: engineBridge.binaryMessenger
    )
    channel.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      // iOS gives apps no way to block screenshots. Obscuring the app-switcher
      // snapshot is the part that can be honoured.
      case "setSecure":
        let args = call.arguments as? [String: Any]
        self?.obscureAppSwitcher = args?["enabled"] as? Bool ?? false
        result(true)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  override func applicationWillResignActive(_ application: UIApplication) {
    super.applicationWillResignActive(application)
    guard obscureAppSwitcher, privacyOverlay == nil, let window = window else { return }

    let overlay = UIView(frame: window.bounds)
    overlay.backgroundColor = UIColor(red: 0.06, green: 0.29, blue: 0.25, alpha: 1.0)
    overlay.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    window.addSubview(overlay)
    privacyOverlay = overlay
  }

  override func applicationDidBecomeActive(_ application: UIApplication) {
    super.applicationDidBecomeActive(application)
    privacyOverlay?.removeFromSuperview()
    privacyOverlay = nil
  }
}
