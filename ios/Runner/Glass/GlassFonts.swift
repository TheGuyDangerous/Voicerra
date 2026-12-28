import CoreText
import Flutter
import UIKit

enum GlassFonts {
  private struct Family: Decodable {
    struct Font: Decodable { let asset: String }
    let family: String
    let fonts: [Font]
  }

  private static var found: [String: CTFontDescriptor] = [:]

  private static let files: [String: String] = {
    guard let url = url(of: "FontManifest.json"), let data = try? Data(contentsOf: url),
      let families = try? JSONDecoder().decode([Family].self, from: data)
    else { return [:] }
    let pairs = families.compactMap { family in
      family.fonts.first.map { (family.family, $0.asset) }
    }
    return Dictionary(pairs, uniquingKeysWith: { first, _ in first })
  }()

  static func descriptor(of family: String) -> CTFontDescriptor? {
    if let known = found[family] { return known }
    guard let file = files[family], let url = url(of: file),
      let all = CTFontManagerCreateFontDescriptorsFromURL(url as CFURL) as? [CTFontDescriptor]
    else { return nil }
    found[family] = all.first
    return all.first
  }

  private static func url(of asset: String) -> URL? {
    let name = asset.removingPercentEncoding ?? asset
    let key = FlutterDartProject.lookupKey(forAsset: name)
    return Bundle.main.url(forResource: key, withExtension: nil)
  }
}
