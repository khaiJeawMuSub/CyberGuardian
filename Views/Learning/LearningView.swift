import SwiftUI

/*  used  AI to detect errors in code, where it can analyze parts of the app that may be crashing or not working properly, such as debugging UI or database-related areas. */

struct LearningView: View {
        let topic: Topic
        let nextTopicId: UUID?
        @Binding var progress: [UUID: Double]
        @EnvironmentObject var appState: AppState
        @State private var currentContentIndex = 0
        @State private var showQuiz = false
        @State private var completedSections = Set<Int>()
        @State private var revealedExamples = Set<Int>()
        var body: some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        Image(systemName: "book.fill")
                        Text("Section \(currentContentIndex + 1) of \(topic.learningContent.count)")
                            .font(.headline)
                    }
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    if currentContentIndex < topic.learningContent.count {
                        let content = topic.learningContent[currentContentIndex]
                        Text(content.title)
                            .font(.title2)
                            .bold()
                            .padding(.horizontal)
                        Text(content.content)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                            .padding(.horizontal)
                        if !content.examples.isEmpty {
                            ExamplesSection(
                                examples: content.examples,
                                revealedSections: $revealedExamples
                            )
                        }
                        VStack(spacing: 16) {
                            Button(action: { showQuiz = true }) {
                                HStack {
                                    Image(systemName: "star.fill")
                                    Text("Take Quiz")
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(completedSections.contains(currentContentIndex) ? Color.blue : Color.gray)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                            }
                            .disabled(!completedSections.contains(currentContentIndex))
                            .padding(.horizontal)
                            HStack {
                                if currentContentIndex > 0 {
                                    NavigationButton(action: previousSection, icon: "chevron.left", text: "Previous")
                                }
                                Spacer()
                                if currentContentIndex < topic.learningContent.count - 1 {
                                    NavigationButton(action: nextSection, icon: "chevron.right", text: "Next")
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }
            }
            .navigationTitle(topic.title)
            .sheet(isPresented: $showQuiz) {
                if currentContentIndex < topic.learningContent.count {
                    QuizView(quiz: topic.learningContent[currentContentIndex].quiz, nextTopicId: nextTopicId)
                    .environmentObject(appState)
                }
            }
            .onAppear {
                markCurrentSectionCompleted()
                updateProgress()
            }
        }
        private func nextSection() {
            if currentContentIndex < topic.learningContent.count - 1 {
                currentContentIndex += 1
                markCurrentSectionCompleted()
                updateProgress()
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
        private func updateProgress() {
            let currentProgress = Double(completedSections.count) / Double(topic.learningContent.count)
            progress[topic.id] = currentProgress
            
            let progressDict = Dictionary(
                uniqueKeysWithValues: progress.map { key, value in
                    (key.uuidString, value)
                }
            )
            UserDefaults.standard.set(progressDict, forKey: "topicProgress")
        }
    }


struct ExamplesSection: View {
    let examples: [Example]
    @Binding var revealedSections: Set<Int>
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Examples")
                .font(.title2)
                .padding(.horizontal)
            
            ForEach(Array(examples.enumerated()), id: \.element.id) { index, example in
                ExampleCard(
                    example: example,
                    isRevealed: revealedSections.contains(index)
                )
                .onTapGesture {
                    withAnimation(.spring()) {
                        if revealedSections.contains(index) {
                            revealedSections.remove(index)
                        } else {
                            revealedSections.insert(index)
                        }
                    }
                }
            }
        }
        .padding(.vertical)
    }
}
