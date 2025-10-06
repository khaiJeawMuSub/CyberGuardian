import SwiftUI

struct WelcomePage: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let imageName: String
    let color: Color
}

struct TutorialStep {
    let title: String
    let description: String
    let imageName: String
    let color: Color
}
