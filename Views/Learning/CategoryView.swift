import SwiftUI

struct CategoryView: View {
    let category: Category
    @EnvironmentObject private var appState: AppState
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(Array(zip(category.topics.indices, category.topics)), id: \.1.id) { index, topic in
                    NavigationLink(
                        destination: TopicView(topic: topic, category: category)
                    ) {
                        TopicCard(
                            topic: topic,
                            isUnlocked: shouldTopicBeUnlocked(topic, at: index)
                        )
                    }
                    .disabled(!shouldTopicBeUnlocked(topic, at: index))
                }
            }
            .padding()
        }
        .navigationTitle(category.title)
    }
    
    private func shouldTopicBeUnlocked(_ topic: Topic, at index: Int) -> Bool {
        if index == 0 {
            return true
        }
        
        let previousTopic = category.topics[index - 1]
        return appState.completedQuizzes.contains(previousTopic.id) || appState.unlockedTopics.contains(topic.id)
    }
}
