import UIKit

final class GlassBackstop: UIView, GlassPart {
  init() {
    super.init(frame: .zero)
    isUserInteractionEnabled = false
    accessibilityElementsHidden = true
  }

  required init?(coder: NSCoder) { nil }

  func show(_ look: GlassLook) {}
}
