import SwiftUI

struct HomeView: View {
    @StateObject private var appState = AppState()
    @StateObject private var categoriesStore = CategoriesStore()
    @State private var animateStars = false
    @State private var showScanner = false
    @State private var selectedTool: ToolType = .cryptoTools
    @State private var showToolView = false
    @Environment(\.colorScheme) var colorScheme
    @State private var showAchievementBanner = false
    enum ToolType: String, CaseIterable {
        case qrScanner = "QR Scanner"
        case cryptoTools = "Crypto Tools"
    }
    private struct CustomColorScheme {
        let statsBackground: Color
        let learningBackground: Color
        let toolsBackground: Color
        let challengeBackground: Color
        let cardShadow: Color
        static var dark: CustomColorScheme {
            CustomColorScheme(
                statsBackground: Color.purple.opacity(0.15),
                learningBackground: Color.orange.opacity(0.15),
                toolsBackground: Color.blue.opacity(0.15),
                challengeBackground: Color.green.opacity(0.15),
                cardShadow: Color.white.opacity(0.1)
            )
        }
        static var light: CustomColorScheme {
            CustomColorScheme(
                statsBackground: Color.purple.opacity(0.08),
                learningBackground: Color.orange.opacity(0.08),
                toolsBackground: Color.blue.opacity(0.08),
                challengeBackground: Color.green.opacity(0.08),
                cardShadow: Color.black.opacity(0.05)
            )
        }
    }
    private var colors: CustomColorScheme {
        return colorScheme == .dark ? .dark : .light
    }
    private var totalQuizzes: Int {
        categoriesStore.categories.reduce(0) { sum, category in
            if let standardCategory = category as? Category {
                return sum + standardCategory.topics.reduce(0) { topicSum, topic in
                    topicSum + topic.learningContent.reduce(0) { contentSum, content in
                        contentSum + content.quiz.questions.count
                    }
                }
            }
            return sum
        }
    }
    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedBackground(colorScheme: colorScheme)
                ScrollView {
                    VStack(spacing: 25) {
                        statsSection
                        learningPathSection
                    }
                    .padding()
                }
            }
            .navigationTitle("CyberGuardian")
            .sheet(isPresented: $showScanner) {
                QRScannerWithPhotosView(isPresented: $showScanner)
            }
            .sheet(isPresented: $showToolView) {
                if selectedTool == .cryptoTools {
                    NavigationView {
                        BakeCryptoView()
                            .navigationTitle("Crypto Tools")
                    }
                }
            }
            .navigationDestination(for: Category.self) { category in
                CategoryView(category: category)
                    .environmentObject(appState)
            }
            .navigationDestination(for: ChallengeCategory.self) { category in
                ChallengeCategoryView(category: category)
                    .environmentObject(appState)
            }
        }
        .onAppear {
            appState.updateTotalTopics(totalQuizzes)
            appState.loadState()
        }
    }

    private var statsSection: some View {
        HStack(spacing: 15) {
            GemsCard(gems: appState.totalGems)
                .cardStyle(background: colors.statsBackground,
                          borderColor: .purple,
                          colorScheme: colorScheme,
                          shadowColor: colors.cardShadow)

            LearningProgressView(
                totalTopics: totalQuizzes,
                unlockedTopics: appState.completedQuizzes.count
            )
            .environmentObject(appState)
            .cardStyle(background: colors.learningBackground,
                      borderColor: .orange,
                      colorScheme: colorScheme,
                      shadowColor: colors.cardShadow)
        }
        .padding(.top)
    }

    private var learningPathSection: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Learning Path")
                .font(.title2)
                .bold()
                .padding(.horizontal)

            let (standardCategories, challengeCategories) = categoriesStore.splitCategories()

            ForEach(standardCategories) { category in
                NavigationLink(value: category) {
                    EnhancedCategoryCard(category: category)
                        .cardStyle(background: colors.toolsBackground,
                                 borderColor: .blue,
                                 colorScheme: colorScheme,
                                 shadowColor: colors.cardShadow)
                }
            }
            VStack(spacing: 15) {
                Text("Tools")
                    .font(.title2)
                    .bold()
                    .padding(.horizontal)
                
                ForEach(ToolType.allCases, id: \.self) { tool in
                    Button(action: {
                        selectedTool = tool
                        if tool == .qrScanner {
                            showScanner = true
                        } else {
                            showToolView = true
                        }
                    }) {
                        HStack {
                            Image(systemName: tool == .qrScanner ? "qrcode.viewfinder" : "gear")
                                .font(.title2)
                            Text(tool.rawValue)
                                .font(.headline)
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                        .padding()
                        .foregroundColor(.primary)
                    }
                    .cardStyle(background: colors.toolsBackground,
                             borderColor: .blue,
                             colorScheme: colorScheme,
                             shadowColor: colors.cardShadow)
                }
            }

            if !challengeCategories.isEmpty {
                challengeSection(categories: challengeCategories)
            }
        }
        .padding(.horizontal)
    }

    private func challengeSection(categories: [ChallengeCategory]) -> some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Chllenge")
                .font(.title2)
                .bold()
                .padding(.horizontal)
                .padding(.top, 20)

            ForEach(categories) { category in
                NavigationLink(value: category) {
                    EnhancedCategoryCard(category: category)
                        .cardStyle(background: colors.challengeBackground,
                                 borderColor: .green,
                                 colorScheme: colorScheme,
                                 shadowColor: colors.cardShadow)
                }
            }
        }
    }
}
