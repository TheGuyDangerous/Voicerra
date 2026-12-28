import UIKit

enum GlassAlert {
  static func show(
    _ look: GlassLook, over page: UIViewController?, done: @escaping (Int?) -> Void
  ) {
    guard let page = page?.topPage else { return done(nil) }
    let alert = UIAlertController(
      title: look.text("title"), message: look.text("text"), preferredStyle: .alert)
    for (index, action) in look.parts("actions").enumerated() {
      alert.addAction(
        UIAlertAction(title: action.text("title"), style: style(of: action)) { _ in done(index) })
    }
    alert.overrideUserInterfaceStyle = look.flag("isDark") ? .dark : .light
    alert.view.tintColor = look.color("tint")
    page.present(alert, animated: true)
  }

  private static func style(of action: GlassLook) -> UIAlertAction.Style {
    if action.flag("isDestructive") { return .destructive }
    return action.flag("isCancel") ? .cancel : .default
  }
}

extension UIViewController {
  var topPage: UIViewController {
    guard let next = presentedViewController, !next.isBeingDismissed else { return self }
    return next.topPage
  }
}
