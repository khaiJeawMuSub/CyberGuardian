import SwiftUI

extension Color{
    static func adaptiveBackground(lightColor: Color = .white, darkColor: Color = Color(UIColor.systemBackground)) -> Color {
        return Color(UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? darkColor.uiColor() : lightColor.uiColor()
        })
    }
    func uiColor() -> UIColor {
        return UIColor(self)
    }
}

