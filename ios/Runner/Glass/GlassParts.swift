import Flutter
import UIKit

enum GlassParts {
  static func register(with registrar: FlutterPluginRegistrar) {
    let messenger = registrar.messenger()
    let channel = FlutterMethodChannel(name: "voicerra/glass", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak registrar] call, result in
      switch call.method {
      case "isAvailable":
        if #available(iOS 26.0, *) { result(true) } else { result(false) }
      case "alert":
        GlassAlert.show(
          GlassLook(call.arguments), over: registrar?.viewController, done: { result($0) })
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    if #available(iOS 26.0, *) { registerViews(with: registrar) }
  }

  @available(iOS 26.0, *)
  private static func registerViews(with registrar: FlutterPluginRegistrar) {
    let parts: [String: GlassFactory.Make] = [
      "backstop": { _ in GlassBackstop() },
      "button": GlassButton.init(send:),
      "edge": { _ in GlassEdge() },
      "segments": GlassSegments.init(send:),
      "surface": { _ in GlassSurface() },
      "tabs": GlassTabs.init(send:),
    ]
    for (name, make) in parts {
      let factory = GlassFactory(messenger: registrar.messenger(), make: make)
      registrar.register(factory, withId: "voicerra/glass_\(name)")
    }
  }
}
