import Flutter
import UIKit

final class GlassPlatformView: NSObject, FlutterPlatformView {
  private let part: GlassPart
  private let channel: FlutterMethodChannel

  init(part: GlassPart, channel: FlutterMethodChannel, look: GlassLook) {
    self.part = part
    self.channel = channel
    super.init()
    show(look)
    channel.setMethodCallHandler { [weak self] call, result in
      self?.show(GlassLook(call.arguments))
      result(nil)
    }
  }

  deinit {
    channel.setMethodCallHandler(nil)
  }

  func view() -> UIView { part }

  private func show(_ look: GlassLook) {
    part.overrideUserInterfaceStyle = look.flag("isDark") ? .dark : .light
    part.semanticContentAttribute =
      look.flag("isRightToLeft") ? .forceRightToLeft : .forceLeftToRight
    part.tintColor = look.color("tint")
    part.show(look)
  }
}
