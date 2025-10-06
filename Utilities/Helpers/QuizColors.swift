import SwiftUI

struct QuizColors {
    let cardBackground: Color
    let overlayBackground: Color
    let shadowColor: Color
    let buttonBackground: Color
    
    static func forScheme(_ colorScheme: ColorScheme) -> QuizColors {
        colorScheme == .dark ? .dark : .light
    }
    static let dark = QuizColors(
        cardBackground: Color.gray.opacity(0.15),
        overlayBackground: Color.black.opacity(0.7),
        shadowColor: Color.white.opacity(0.1),
        buttonBackground: Color.blue.opacity(0.15)
    )
    static let light = QuizColors(
        cardBackground: Color.gray.opacity(0.08),
        overlayBackground: Color.black.opacity(0.4),
        shadowColor: Color.black.opacity(0.05),
        buttonBackground: Color.blue.opacity(0.08)
    )
}
