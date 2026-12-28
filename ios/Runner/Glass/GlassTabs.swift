import UIKit

final class GlassTabs: UIView, UITabBarDelegate, GlassPart {
  private static let margin: CGFloat = 15
  private let bar = UITabBar()
  private let send: GlassFactory.Send
  private var titles: [String] = []

  init(send: @escaping GlassFactory.Send) {
    self.send = send
    super.init(frame: .zero)
    if #available(iOS 17, *) { bar.traitOverrides.horizontalSizeClass = .compact }
    bar.tintColor = .label
    bar.delegate = self
    addSubview(bar)
  }

  required init?(coder: NSCoder) { nil }

  override func layoutSubviews() {
    super.layoutSubviews()
    bar.frame = bounds.insetBy(dx: -Self.margin, dy: 0)
  }

  func show(_ look: GlassLook) {
    bar.semanticContentAttribute = semanticContentAttribute
    let tabs = look.parts("tabs")
    let newTitles = tabs.map { $0.text("title") ?? "" }
    if newTitles != titles {
      titles = newTitles
      bar.items = tabs.enumerated().map { index, tab in item(tab, tag: index) }
    }
    let selected = bar.items?.first { $0.tag == look.whole("selected") }
    if bar.selectedItem != selected { bar.selectedItem = selected }
  }

  private func item(_ tab: GlassLook, tag: Int) -> UITabBarItem {
    let image = tab.part("icon").flatMap { GlassIcon.image($0, size: 28) }
    let item = UITabBarItem(title: nil, image: image, tag: tag)
    item.accessibilityLabel = tab.text("title")
    return item
  }

  func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) { send(item.tag) }
}
