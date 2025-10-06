import SwiftUI

/* use AI to helps improve the performance of your app by introducing better techniques for working with data and making your code more efficient.*/
struct TopicView: View {
    let topic: Topic
    let category: Category
    @EnvironmentObject var appState: AppState
    @State private var currentContentIndex: Int = 0
    @State private var showQuiz: Bool = false
    @State private var completedSections: Set<Int> = []
    @Environment(\.colorScheme) var colorScheme
    private struct TopicColorScheme {
        let cardBackground: Color
        let cardShadow: Color
        static var dark: TopicColorScheme {
            TopicColorScheme(
                cardBackground: Color.gray.opacity(0.15),
                cardShadow: Color.white.opacity(0.1)
            )
        }
        static var light: TopicColorScheme {
            TopicColorScheme(
                cardBackground: Color.white,
                cardShadow: Color.black.opacity(0.05)
            )
        }
    }
    private var colors: TopicColorScheme {
        colorScheme == .dark ? .dark : .light
    }
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ProgressBar(
                    current: completedSections.count,
                    total: topic.learningContent.count
                )
                .padding(.horizontal)
                if currentContentIndex < topic.learningContent.count {
                    let content = topic.learningContent[currentContentIndex]
                    VStack(alignment: .leading, spacing: 16) {
                        Text(content.title)
                            .font(.title2)
                            .bold()
                            .foregroundColor(.primary)
                            .padding(.horizontal)
                        Text(content.content)
                            .foregroundColor(.primary)
                            .padding()
                            .background(colors.cardBackground)
                            .cornerRadius(10)
                            .shadow(color: colors.cardShadow, radius: 5, x: 0, y: 2)
                        if !content.examples.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Examples")
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                    .padding(.horizontal)
                                ForEach(content.examples) { example in
                                    ExampleCardView(example: example)
                                }
                            }
                        }
                        HStack {
                            if currentContentIndex > 0 {
                                NavigationButton(action: previousSection,icon: "chevron.left", text: "Previous")
                            }
                            Spacer()
                            if currentContentIndex < topic.learningContent.count - 1 {
                                NavigationButton(
                                    action: nextSection,
                                    icon: "chevron.right",
                                    text: "Next"
                                )
                            }
                        }
                        .padding()
                        Button(action: { showQuiz = true }) {
                            HStack {
                                Image(systemName: "star.fill")
                                Text("Take Quiz")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                        }
                        .padding(.horizontal)
                        .disabled(!completedSections.contains(currentContentIndex))
                    }
                }
            }
            .padding(.vertical)
        }
        .navigationTitle(topic.title)
        .sheet(isPresented: $showQuiz) {
            if currentContentIndex < topic.learningContent.count {
                QuizView(quiz: topic.learningContent[currentContentIndex].quiz, nextTopicId: getNextTopicId())
                .environmentObject(appState)
            }
        }
        .onAppear {
            markCurrentSectionCompleted()
        }
    }
    private func nextSection() {
        if currentContentIndex < topic.learningContent.count - 1 {
            currentContentIndex += 1
            markCurrentSectionCompleted()
        }
    }
    private func previousSection() {
        if currentContentIndex > 0 {
            currentContentIndex -= 1
        }
    }
    private func markCurrentSectionCompleted() {
        completedSections.insert(currentContentIndex)
    }
    private func getNextTopicId() -> UUID? {
        if let currentIndex = category.topics.firstIndex(where: { $0.id == topic.id }),
           currentIndex + 1 < category.topics.count {
            return category.topics[currentIndex + 1].id
        }
        return nil
    }
}
