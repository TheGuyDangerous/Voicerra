import Flutter
import UIKit

final class GlassFactory: NSObject, FlutterPlatformViewFactory {
  typealias Send = (Any?) -> Void
  typealias Make = (@escaping Send) -> GlassPart

  private let messenger: FlutterBinaryMessenger
  private let make: Make

  init(messenger: FlutterBinaryMessenger, make: @escaping Make) {
    self.messenger = messenger
    self.make = make
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

  func create(
    withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
  ) -> FlutterPlatformView {
    let channel = FlutterMethodChannel(
      name: "voicerra/glass/\(viewId)", binaryMessenger: messenger)
    let part = make { channel.invokeMethod("changed", arguments: $0) }
    return GlassPlatformView(part: part, channel: channel, look: GlassLook(args))
  }
}
