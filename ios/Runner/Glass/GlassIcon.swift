import CoreText
import UIKit

enum GlassIcon {
  static func image(_ look: GlassLook, size: CGFloat) -> UIImage? {
    guard let code = look.whole("code"), let family = look.text("family"),
      let descriptor = GlassFonts.descriptor(of: family)
    else { return nil }
    let font = CTFontCreateWithFontDescriptor(descriptor, size, nil)
    guard let shape = shape(code, in: font) else { return nil }
    let box = shape.boundingBoxOfPath
    return UIGraphicsImageRenderer(size: CGSize(width: size, height: size)).image { drawing in
      let context = drawing.cgContext
      context.translateBy(x: size / 2, y: size / 2)
      context.scaleBy(x: 1, y: -1)
      context.translateBy(x: -box.midX, y: -box.midY)
      context.addPath(shape)
      context.fillPath()
    }.withRenderingMode(.alwaysTemplate)
  }

  private static func shape(_ code: Int, in font: CTFont) -> CGPath? {
    guard let letter = UnicodeScalar(code) else { return nil }
    let letters = Array(String(Character(letter)).utf16)
    var glyphs = [CGGlyph](repeating: 0, count: letters.count)
    guard CTFontGetGlyphsForCharacters(font, letters, &glyphs, letters.count) else { return nil }
    return CTFontCreatePathForGlyph(font, glyphs[0], nil)
  }
}
