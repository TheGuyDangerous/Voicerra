import UIKit

@available(iOS 26.0, *)
final class GlassSurface: UIVisualEffectView, GlassPart {
  init() {
    super.init(effect: nil)
    isUserInteractionEnabled = false
  }

  required init?(coder: NSCoder) { nil }

  func show(_ look: GlassLook) {
    let glass = UIGlassEffect(style: .regular)
    glass.tintColor = look.color("color")
    effect = glass
    if let radius = look.number("radius") {
      cornerConfiguration = .corners(radius: .fixed(radius))
    } else {
      cornerConfiguration = .capsule()
    }
  }
}
