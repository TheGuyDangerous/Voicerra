import Flutter
import UIKit
import background_downloader

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    keepOutOfBackup("models")
    keepOutOfBackup("voices")
    forgetOldCloudKey()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    registerDeviceChannel(with: engineBridge.applicationRegistrar.messenger())
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "GlassParts") {
      GlassParts.register(with: registrar)
    }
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

  private func keepOutOfBackup(_ name: String) {
    let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
    var folder = support.appendingPathComponent(name, isDirectory: true)
    try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    try? folder.setResourceValues(values)
  }

  private func forgetOldCloudKey() {
    let query: [CFString: Any] = [
      kSecClass: kSecClassGenericPassword,
      kSecAttrService: "flutter_secure_storage_service",
      kSecAttrSynchronizable: kSecAttrSynchronizableAny,
    ]
    SecItemDelete(query as CFDictionary)
  }

  private func registerDeviceChannel(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "com.voicerra/device", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      case "freeBytes": result(self?.freeBytes)
      case "appIcon": result(UIApplication.shared.alternateIconName)
      case "setAppIcon": self?.setAppIcon(call.arguments as? String, result: result)
      case "encodeM4a": self?.encodeM4a(call, result: result)
      default: result(FlutterMethodNotImplemented)
      }
    }
  }

  private func setAppIcon(_ name: String?, result: @escaping FlutterResult) {
    UIApplication.shared.setAlternateIconName(name) { error in
      let failure = error.map {
        FlutterError(code: "icon", message: $0.localizedDescription, details: nil)
      }
      DispatchQueue.main.async { result(failure) }
    }
  }

  private func encodeM4a(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let files = call.arguments as? [String: String], let from = files["from"],
      let to = files["to"]
    else { return result(FlutterMethodNotImplemented) }
    DispatchQueue.global(qos: .userInitiated).async {
      var failure: FlutterError?
      do {
        try M4aEncoder.encode(from: from, to: to)
      } catch {
        failure = FlutterError(code: "encode", message: error.localizedDescription, details: nil)
      }
      DispatchQueue.main.async { result(failure) }
    }
  }

  private var freeBytes: Int64? {
    let home = URL(fileURLWithPath: NSHomeDirectory())
    let key = URLResourceKey.volumeAvailableCapacityForImportantUsageKey
    let values = try? home.resourceValues(forKeys: [key])
    return values?.volumeAvailableCapacityForImportantUsage
  }
}
