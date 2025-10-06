import SwiftUI

// Get advice from AI to improve efficiency

extension CategoriesStore {
    func splitCategories() -> (standard: [Category], challenge: [ChallengeCategory]) {
        categories.reduce(into: (standard: [Category](), challenge: [ChallengeCategory]())) { result, category in
            if let standardCategory = category as? Category {
                result.standard.append(standardCategory)
            } else if let challengeCategory = category as? ChallengeCategory {
                result.challenge.append(challengeCategory)
            }
        }
    }
}
