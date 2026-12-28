import UIKit

final class GlassEdge: UIView, GlassPart {
  override class var layerClass: AnyClass { CAGradientLayer.self }

  init() {
    super.init(frame: .zero)
    isUserInteractionEnabled = false
    accessibilityElementsHidden = true
  }

  required init?(coder: NSCoder) { nil }

  func show(_ look: GlassLook) {
    guard let page = look.color("color"), let gradient = layer as? CAGradientLayer else { return }
    let isBottom = look.flag("isBottom")
    let solid = look.number("solid") ?? 0
    gradient.colors = [page, page, page.withAlphaComponent(0)].map(\.cgColor)
    gradient.locations = [0, NSNumber(value: solid), 1]
    gradient.startPoint = CGPoint(x: 0.5, y: isBottom ? 1 : 0)
    gradient.endPoint = CGPoint(x: 0.5, y: isBottom ? 0 : 1)
  }
}
