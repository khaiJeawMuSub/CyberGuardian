import SwiftUI

extension View {
    func cardStyle(background: Color, borderColor: Color, colorScheme: ColorScheme, shadowColor: Color) -> some View {
        self.background(
            RoundedRectangle(cornerRadius: 15)
                .fill(background)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .strokeBorder(borderColor.opacity(colorScheme == .dark ? 0.3 : 0.2), lineWidth: 1)
        )
        .shadow(color: shadowColor, radius: 10, x: 0, y: 5)
    }
}




