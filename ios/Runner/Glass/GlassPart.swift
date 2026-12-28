import UIKit

protocol GlassPart: UIView {
  func show(_ look: GlassLook)
}

struct GlassLook {
  let values: [String: Any]

  init(_ arguments: Any?) {
    values = arguments as? [String: Any] ?? [:]
  }

  func flag(_ name: String) -> Bool { values[name] as? Bool ?? false }

  func text(_ name: String) -> String? { values[name] as? String }

  func texts(_ name: String) -> [String] { values[name] as? [String] ?? [] }

  func number(_ name: String) -> Double? { (values[name] as? NSNumber)?.doubleValue }

  func whole(_ name: String) -> Int? { (values[name] as? NSNumber)?.intValue }

  func part(_ name: String) -> GlassLook? { values[name].map(GlassLook.init) }

  func parts(_ name: String) -> [GlassLook] {
    (values[name] as? [Any] ?? []).map(GlassLook.init)
  }

  func color(_ name: String) -> UIColor? { color(from: values[name]) }

  private func color(from value: Any?) -> UIColor? {
    guard let argb = (value as? NSNumber)?.intValue else { return nil }
    func channel(_ shift: Int) -> CGFloat { CGFloat((argb >> shift) & 0xff) / 255 }
    return UIColor(
      red: channel(16), green: channel(8), blue: channel(0), alpha: channel(24))
  }
}
