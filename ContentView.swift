import SwiftUI
import AVFoundation
// Main Structure
struct ContentView: View {
    @AppStorage("hasCompletedWelcomeView") private var hasCompletedWelcomeView = false
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        NavigationStack {
            if hasCompletedWelcomeView {
                HomeView()
                    .navigationDestination(for: ChallengeCategory.self) { category in
                        ChallengeCategoryView(category: category)
                    }
            } else {
                WelcomeView()
            }
        }
        .environmentObject(appState)
    }
}
