import UIKit

final class GlassSegments: UISegmentedControl, GlassPart {
  private var titles: [String] = []

  init(send: @escaping GlassFactory.Send) {
    super.init(frame: .zero)
    addAction(
      UIAction { action in send((action.sender as? UISegmentedControl)?.selectedSegmentIndex) },
      for: .valueChanged)
  }

  required init?(coder: NSCoder) { nil }

  func show(_ look: GlassLook) {
    let newTitles = look.texts("titles")
    if newTitles != titles {
      titles = newTitles
      removeAllSegments()
      for (index, title) in titles.enumerated() {
        insertSegment(withTitle: title, at: index, animated: false)
      }
    }
    let font = UIFont.systemFont(ofSize: look.number("size") ?? 13, weight: .medium)
    setTitleTextAttributes([.font: font], for: .normal)
    selectedSegmentIndex = look.whole("selected") ?? UISegmentedControl.noSegment
    isEnabled = look.flag("isEnabled")
  }
}
