import Flutter
import UIKit
import background_downloader

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    registerDeviceChannel(with: engineBridge.applicationRegistrar.messenger())
  }

  override func application(
    _ application: UIApplication,
    handleEventsForBackgroundURLSession identifier: String,
    completionHandler: @escaping () -> Void
  ) {
    if BDPlugin.handleEventsForBackgroundURLSession(
      identifier: identifier, completionHandler: completionHandler)
    {
      return
    }
    super.application(
      application, handleEventsForBackgroundURLSession: identifier,
      completionHandler: completionHandler)
  }

  private func registerDeviceChannel(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "com.voicerra/device", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      if call.method == "freeBytes" {
        result(self?.freeBytes)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private var freeBytes: Int64? {
    let home = URL(fileURLWithPath: NSHomeDirectory())
    let key = URLResourceKey.volumeAvailableCapacityForImportantUsageKey
    let values = try? home.resourceValues(forKeys: [key])
    return values?.volumeAvailableCapacityForImportantUsage
  }
}
