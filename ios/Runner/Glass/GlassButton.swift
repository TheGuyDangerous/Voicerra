import UIKit

@available(iOS 26.0, *)
final class GlassButton: UIButton, GlassPart {
  private var icon: Int?

  init(send: @escaping GlassFactory.Send) {
    super.init(frame: .zero)
    addAction(UIAction { _ in send(nil) }, for: .primaryActionTriggered)
    showsLargeContentViewer = true
    addInteraction(UILargeContentViewerInteraction())
  }

  required init?(coder: NSCoder) { nil }

  func show(_ look: GlassLook) {
    let next = look.part("icon")?.whole("code")
    let changed = icon != nil && icon != next && window != nil
    icon = next
    let update = { [self] in configuration = configuration(for: look) }
    if changed {
      UIView.transition(
        with: self, duration: 0.2, options: .transitionCrossDissolve, animations: update)
    } else {
      update()
    }
    accessibilityLabel = look.text("label")
    largeContentTitle = look.text("label")
  }

  private func configuration(for look: GlassLook) -> UIButton.Configuration {
    var shown: UIButton.Configuration = look.flag("isProminent") ? .prominentGlass() : .glass()
    let color = look.color("color") ?? .label
    shown.image = image(for: look)?.withTintColor(color, renderingMode: .alwaysOriginal)
    shown.preferredSymbolConfigurationForImage = .init(pointSize: 17, weight: .medium)
    shown.cornerStyle = .capsule
    shown.contentInsets = .zero
    return shown
  }

  private func image(for look: GlassLook) -> UIImage? {
    if let symbol = look.text("symbol") { return UIImage(systemName: symbol) }
    return look.part("icon").flatMap { GlassIcon.image($0, size: look.number("size") ?? 24) }
  }
}
