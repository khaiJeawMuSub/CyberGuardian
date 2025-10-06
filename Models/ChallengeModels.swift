import SwiftUI

protocol CategoryType: Identifiable, Hashable, Sendable {
    var id: UUID { get }
    var title: String { get }
    var image: String { get }
    var description: String { get }
    var color: Color { get }
}

struct ChallengeCategory: CategoryType {
    let id = UUID()
    let title: String
    let image: String
    let description: String
    let color: Color
    let levels: [ChallengeLevel]
}

struct ChallengeLevel: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let image: String
    let question: String
    let expectedAnswer: String
    let hints: [Hint]
    let difficulty: Difficulty
    let gemReward: Int
    
    var imageName:Image {
        Image(image)
    }
}


struct Hint: Identifiable, Hashable {
    let id = UUID()
    let content: String
    let gemCost: Int
}
