import SwiftUI


struct Category: CategoryType {
    let id = UUID()
    let title: String
    let image: String
    let description: String
    let color: Color
    let topics: [Topic]
    
    init(title: String, image: String, description: String, color: Color, topics: [Topic]) {
        self.title = title
        self.image = image
        self.description = description
        self.color = color
        self.topics = topics
    }
}

struct Topic: Identifiable, Hashable, Sendable {
    let id: UUID
    let title: String
    let difficulty: Difficulty
    let learningContent: [LearningContent]
    init(title: String, difficulty: Difficulty, learningContent: [LearningContent]) {
        self.id = UUID() 
        self.title = title
        self.difficulty = difficulty
        self.learningContent = learningContent
    }
}

enum Difficulty: String{
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case advanced = "Advanced"
}

struct LearningContent: Identifiable, Hashable{
    let id = UUID()
    let title: String
    let content: String
    let examples: [Example]
    let quiz: Quiz
}

struct Example: Identifiable, Hashable{
    let id = UUID()
    let title: String
    let description: String
    let subTopic: String?
}

struct Quiz: Identifiable, Hashable {
    let id = UUID()
    let questions: [QuizQuestion]
}

struct QuizQuestion: Identifiable, Hashable {
    let id = UUID()
    let question: String
    let options: [String]
    let correctAnswer: Int
    let explanation: String
}
