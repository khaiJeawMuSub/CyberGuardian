import SwiftUI


extension AppState {
    func hasCompletedLevel(_ levelId: UUID) -> Bool {
        completedLevels.contains(levelId)
    }
    
    func markLevelCompleted(_ levelId: UUID) {
        completedLevels.insert(levelId)    
        saveState()
    }
    
    func deductGems(_ amount: Int) {
        totalGems = max(0, totalGems - amount)
        saveState()
    }
    
    // Use AI to help solve the problem
    
    func addGems(_ amount: Int, forLevelId levelId: UUID) {
        if quizGemRewards[levelId] == nil {
            totalGems += amount
            quizGemRewards[levelId] = amount
            saveState()
        }
    }
}
