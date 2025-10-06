import SwiftUI

struct ChallengeCategoryView: View {
    let category: ChallengeCategory
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(Array(zip(category.levels.indices, category.levels)), id: \.1.id) { index, level in
                    NavigationLink(
                        destination: ChallengeLevelView(level: level)
                            .environmentObject(appState)
                    ) {
                        ChallengeLevelCard(
                            level: level,
                            isUnlocked: shouldLevelBeUnlocked(at: index)
                        )
                    }
                    .disabled(!shouldLevelBeUnlocked(at: index))
                }
            }
            .padding()
        }
        .navigationTitle(category.title)
    }

    
    private func shouldLevelBeUnlocked(at index: Int) -> Bool {
        if index == 0 { return true }
        let previousLevel = category.levels[index - 1]
        return appState.hasCompletedLevel(previousLevel.id)
    }
}

struct ChallengeLevelCard: View {
    let level: ChallengeLevel
    let isUnlocked: Bool
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(level.title)
                    .font(.headline)
                    .foregroundColor(isUnlocked ? .primary : .gray)
                HStack {
                    Text(level.difficulty.rawValue)
                        .font(.caption)
                        .foregroundColor(difficultyColor(level.difficulty))
                    Spacer()
                    HStack {
                        Image(systemName: "diamond.fill")
                            .foregroundColor(.blue)
                        Text("\(level.gemReward)")
                            .foregroundColor(.blue)
                    }
                }
            }
            Spacer()
            Image(systemName: isUnlocked ? "chevron.right" : "lock.fill")
                .foregroundColor(isUnlocked ? .blue : .gray)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(isUnlocked
                    ? (colorScheme == .dark ? Color.gray.opacity(0.2) : Color.white) : Color.gray.opacity(0.1))
                .shadow(color: .gray.opacity(0.3), radius: 4, x: 0, y: 2)
        )
    }
    private func difficultyColor(_ difficulty: Difficulty) -> Color {
        switch difficulty {
        case .beginner: return .green
        case .intermediate: return .orange
        case .advanced: return .red
        }
    }
}

struct ChallengeLevelView: View {
    let level: ChallengeLevel
    @EnvironmentObject var appState: AppState
    @State private var userAnswer = ""
    @State private var showHintAlert = false
    @State private var selectedHintIndex: Int?
    @State private var usedHints: Set<UUID> = []
    @State private var showFeedback = false
    @State private var isCorrect = false
    @State private var showGemAlert = false
    @State private var requiredGems = 0
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Challenge")
                            .font(.title2)
                            .bold()
                        VStack(spacing: 16) {
                            if !level.image.isEmpty {
                                Image(level.image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(maxHeight: 200)
                                    .cornerRadius(12)
                                    .shadow(radius: 4)
                            }
                            Text(level.question)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(10)
                        }
                    }
                    .padding()
                    
                    VStack(spacing: 15) {
                        TextField("Enter your answer", text: $userAnswer)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding()
                            .disabled(showFeedback)
                        
                        Button(showFeedback ? "Continue" : "Submit Answer") {
                            if showFeedback {
                                if isCorrect {
                                    dismiss()
                                } else {
                                    showFeedback = false
                                    userAnswer = ""
                                }
                            } else {
                                checkAnswer()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(userAnswer.isEmpty && !showFeedback)
                    }
                    .padding()
                    
                    if !showFeedback {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Hints Available")
                                .font(.headline)
                            ForEach(Array(level.hints.enumerated()), id: \.element.id) { index, hint in
                                HintButton(
                                    hint: hint,
                                    isUnlocked: usedHints.contains(hint.id),
                                    action: {
                                        selectedHintIndex = index
                                        if appState.totalGems >= hint.gemCost {
                                            showHintAlert = true
                                        } else {
                                            requiredGems = hint.gemCost - appState.totalGems
                                            showGemAlert = true
                                        }
                                    }
                                )
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle(level.title)
            .alert("Use Hint?", isPresented: $showHintAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Use (\(level.hints[selectedHintIndex ?? 0].gemCost) Gems)") {
                    useHint()
                }
            } message: {
                if let selectedHintIndex {
                    Text("This hint will cost \(level.hints[selectedHintIndex].gemCost) Gems. Would you like to use it?")
                }
            }
            .alert("Not Enough Gems", isPresented: $showGemAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("You need \(requiredGems) more Gems to use this hint.")
            }
            
            if showFeedback {
                FeedbackView(
                    isCorrect: isCorrect,
                    explanation: isCorrect ? "Great job! You've earned \(level.gemReward) gems!" : "That's not quite right. Try again!",
                    onContinue: {
                        if isCorrect {
                            dismiss()
                        } else {
                            showFeedback = false
                            userAnswer = ""
                        }
                    }
                )
            }
        }
    }
    
    private func checkAnswer() {
        isCorrect = userAnswer.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) == level.expectedAnswer.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        if isCorrect {
            appState.completeLevel(level.id)
            appState.addGems(level.gemReward, forLevelId: level.id)
        }
        showFeedback = true
    }
    
    private func useHint() {
        guard let selectedHintIndex else { return }
        let hint = level.hints[selectedHintIndex]
        if appState.totalGems >= hint.gemCost {
            appState.deductGems(hint.gemCost)
            usedHints.insert(hint.id)
        }
    }
}
