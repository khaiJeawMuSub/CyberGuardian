import SwiftUI
import AVFoundation
import PhotosUI

class AppState: ObservableObject {
    @Published var unlockedTopics: Set<UUID> = []
    @Published var completedQuizzes: Set<UUID> = []
    @Published var completedLevels: Set<UUID> = []
    @Published var totalGems: Int = 0
    @Published var quizGemRewards: [UUID: Int] = [:]
    @Published var unlockedHints: [UUID: Set<UUID>] = [:]
    private var rewardedQuestions: [UUID: Set<UUID>] = [:]
    private var totalTopics: Int = 0
    
    init() {
        loadState()
    }
    
    func updateTotalTopics(_ count: Int) {
        totalTopics = count
        UserDefaults.standard.set(count, forKey: "totalTopics")
    }
    
    var progressPercentage: Double {
        guard totalTopics > 0 else { return 0 }
        return (Double(completedQuizzes.count) / Double(totalTopics)) * 100
    }
    
    func saveState() {
        let defaults = UserDefaults.standard
        if let unlockedData = try? JSONEncoder().encode(Array(unlockedTopics)) {
            defaults.set(unlockedData, forKey: "unlockedTopics")
        }
        if let completedData = try? JSONEncoder().encode(Array(completedQuizzes)) {
            defaults.set(completedData, forKey: "completedQuizzes")
        }
        if let completedLevelsData = try? JSONEncoder().encode(Array(completedLevels)) {
            defaults.set(completedLevelsData, forKey: "completedLevels")
        }
        if let rewardsData = try? JSONEncoder().encode(quizGemRewards) {
            defaults.set(rewardsData, forKey: "quizGemRewards")
        }
        if let questionsData = try? JSONEncoder().encode(rewardedQuestions) {
            defaults.set(questionsData, forKey: "rewardedQuestions")
        }
        
        defaults.set(totalGems, forKey: "totalGems")
        defaults.set(totalTopics, forKey: "totalTopics")
        defaults.synchronize()
    }
    
    func loadState() {
        let defaults = UserDefaults.standard
        totalGems = defaults.integer(forKey: "totalGems")
        if let data = defaults.data(forKey: "quizGemRewards"),
           let rewards = try? JSONDecoder().decode([UUID: Int].self, from: data) {
            quizGemRewards = rewards
        }
        if let data = defaults.data(forKey: "unlockedTopics"),
           let unlocked = try? JSONDecoder().decode([UUID].self, from: data) {
            unlockedTopics = Set(unlocked)
        }
        if let data = defaults.data(forKey: "completedQuizzes"),
           let completed = try? JSONDecoder().decode([UUID].self, from: data) {
            completedQuizzes = Set(completed)
        }
        if let data = defaults.data(forKey: "completedLevels"),
           let completed = try? JSONDecoder().decode([UUID].self, from: data) {
            completedLevels = Set(completed)
        }
    }
    
    func hasQuestionBeenRewarded(quizId: UUID, questionId: UUID) -> Bool {
        return rewardedQuestions[quizId]?.contains(questionId) ?? false
    }
    
    func markQuestionRewarded(quizId: UUID, questionId: UUID) {
        if rewardedQuestions[quizId] == nil {
            rewardedQuestions[quizId] = []
        }
        rewardedQuestions[quizId]?.insert(questionId)
        saveState()
    }
    
    func addGems(_ amount: Int, forQuizId quizId: UUID) {
        totalGems += amount
        let currentReward = quizGemRewards[quizId] ?? 0
        quizGemRewards[quizId] = currentReward + amount
        saveState()
    }
    
    func hasCompletedQuiz(_ quizId: UUID) -> Bool {
        return completedQuizzes.contains(quizId)
    }
    
    func markQuizCompleted(_ quizId: UUID) {
        completedQuizzes.insert(quizId)
        saveState()
    }
    
    func unlockTopic(_ topicId: UUID) {
        unlockedTopics.insert(topicId)
        saveState()
    }
    
    func completeLevel(_ levelId: UUID) {
        completedLevels.insert(levelId)
        saveState()
    }
    func getGemsEarned(forQuizId quizId: UUID) -> Int {
        return quizGemRewards[quizId] ?? 0
    }
}

class ToolProgress: ObservableObject {
    @Published var totalTools: Int
    @Published var currentToolIndex: Int
    @Published var completedTools: Set<String>
    
    init(totalTools: Int) {
        self.totalTools = totalTools
        self.currentToolIndex = 0
        self.completedTools = []
    }
    
    func markToolAsCompleted(_ toolId: String) {
        completedTools.insert(toolId)
    }
}

@MainActor
class PermissionManager: ObservableObject {
    @Published private(set) var cameraPermission: AVAuthorizationStatus = .notDetermined
    @Published private(set) var photoPermission: PHAuthorizationStatus = .notDetermined
    
    func checkPermissions() {
        cameraPermission = AVCaptureDevice.authorizationStatus(for: .video)
        photoPermission = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    }
    
    func requestCameraPermission() async -> Bool {
        let granted = await AVCaptureDevice.requestAccess(for: .video)
        await MainActor.run {
            cameraPermission = granted ? .authorized : .denied
        }
        return granted
    }
    
    func requestPhotoPermission() async -> Bool {
        let status = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
        await MainActor.run {
            photoPermission = status
        }
        return status == .authorized
    }
}
