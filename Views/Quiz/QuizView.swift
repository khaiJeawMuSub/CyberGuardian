import SwiftUI

struct QuizView: View {
    let quiz: Quiz
    let nextTopicId: UUID?
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    @State private var currentQuestionIndex = 0
    @State private var selectedAnswer: Int?
    @State private var gemsEarned = 0
    @State private var showFeedback = false
    @State private var isCorrect = false
    @State private var isCompleted = false
    @State private var correctAnswers = 0
    @State private var showExitAlert = false
    
    
    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                QuizProgressHeader(
                    currentQuestion: currentQuestionIndex,
                    totalQuestions: quiz.questions.count,
                    onExit: { showExitAlert = true }
                )
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        if currentQuestionIndex < quiz.questions.count {
                            let question = quiz.questions[currentQuestionIndex]
                            QuizQuestionCard(question: question.question)
                            ForEach(Array(question.options.enumerated()), id: \.offset) { index, option in
                                AnswerButton(
                                    text: option,
                                    isSelected: selectedAnswer == index,
                                    showResult: showFeedback,
                                    isCorrect: index == question.correctAnswer
                                ) {
                                    if !showFeedback {
                                        selectedAnswer = index
                                    }
                                }
                            }
                        }
                    }
                    .padding()
                }
                
                if !showFeedback {
                    QuizSubmitButton(
                        isEnabled: selectedAnswer != nil,
                        action: handleAnswer
                    )
                }
            }
            
            if showFeedback {
                QuizFeedbackOverlay(
                    isCorrect: isCorrect,
                    explanation: quiz.questions[currentQuestionIndex].explanation,
                    hasEarnedGems: !appState.hasQuestionBeenRewarded(
                        quizId: quiz.id,
                        questionId: quiz.questions[currentQuestionIndex].id
                    ),
                    onContinue: nextQuestion
                )
            }
        }
        .navigationBarBackButtonHidden(true)
        .alert("Exit Quiz?", isPresented: $showExitAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Exit", role: .destructive) {
                dismiss()
            }
        } message: {
            Text("Your progress in this quiz will be lost.")
        }
    }
    
    private func handleAnswer() {
        guard let selectedAnswer = selectedAnswer,
              currentQuestionIndex < quiz.questions.count else {
            return
        }
        
        let question = quiz.questions[currentQuestionIndex]
        isCorrect = selectedAnswer == question.correctAnswer
        
        if isCorrect {
            correctAnswers += 1
            // เพิ่ม Gems ทันทีที่ตอบถูก
            gemsEarned += 10
            appState.addGems(10, forQuizId: quiz.id)
        }
        
        withAnimation {
            showFeedback = true
        }
    }
    
    private func nextQuestion() {
        withAnimation {
            showFeedback = false
        }
        selectedAnswer = nil
        
        if currentQuestionIndex + 1 < quiz.questions.count {
            currentQuestionIndex += 1
        } else {
            handleQuizCompletion()
        }
    }
    
    private func handleQuizCompletion() {
        let passingScore = Double(correctAnswers) / Double(quiz.questions.count) >= 0.5
        
        if passingScore {
            // เพิ่ม Gems เมื่อทำ Quiz ผ่าน
            let baseGems = 50
            gemsEarned += baseGems
            appState.addGems(baseGems, forQuizId: quiz.id)
            appState.markQuizCompleted(quiz.id)
            
            if let nextTopicId = nextTopicId {
                appState.unlockTopic(nextTopicId)
            }
        }
        
        appState.saveState()
        isCompleted = true
        dismiss()
    }
}

struct QuizQuestionCard: View {
    let question: String
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 30)
            Text(question)
                .font(.title3)
                .fontWeight(.bold)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(QuizColors.forScheme(colorScheme).cardBackground)
                .cornerRadius(15)
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .strokeBorder(Color.blue.opacity(0.2), lineWidth: 1)
                )
                .shadow(
                    color: QuizColors.forScheme(colorScheme).shadowColor,
                    radius: 10,
                    x: 0,
                    y: 5
                )
                .padding(.top, 20)
        }
    }
}

struct QuizSubmitButton: View {
    let isEnabled: Bool
    let action: () -> Void
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        Button(action: action) {
            Text("Submit Answer")
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    isEnabled ? Color.blue : Color.gray.opacity(0.5)
                )
                .cornerRadius(15)
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .strokeBorder(Color.blue.opacity(0.2), lineWidth: 1)
                )
                .shadow(
                    color: QuizColors.forScheme(colorScheme).shadowColor,
                    radius: 10,
                    x: 0,
                    y: 5
                )
                .padding(.horizontal)
        }
        .disabled(!isEnabled)
    }
}

struct QuizFeedbackOverlay: View {
    let isCorrect: Bool
    let explanation: String
    let hasEarnedGems: Bool
    let onContinue: () -> Void
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        ZStack {
            QuizColors.forScheme(colorScheme).overlayBackground
                .ignoresSafeArea()
                .transition(.opacity)
            
            VStack {
                Spacer()
                VStack(spacing: 15) {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .font(.system(size: 50))
                        .foregroundColor(isCorrect ? .green : .red)
                        .padding(.top)
                    
                    Text(isCorrect ? "Correct!" : "Incorrect")
                        .font(.title)
                        .bold()
                    
                    Text(explanation)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    if isCorrect && hasEarnedGems {
                        GemsEarnedBadge()
                    }
                    
                    ContinueButton(onContinue: onContinue)
                }
                .padding()
                .background(colorScheme == .dark ? Color.black.opacity(0.8) : .white)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(Color.gray.opacity(0.2), lineWidth: 1)
                )
                .shadow(
                    color: QuizColors.forScheme(colorScheme).shadowColor,
                    radius: 15,
                    x: 0,
                    y: 10
                )
                .padding()
            }
        }
    }
}

struct QuizProgressHeader: View {
    let currentQuestion: Int
    let totalQuestions: Int
    let onExit: () -> Void
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack {
            Text("Question \(currentQuestion + 1) of \(totalQuestions)")
                .font(.headline)
            Spacer()
            Button(action: onExit) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundColor(.gray)
                    .font(.title2)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(QuizColors.forScheme(colorScheme).cardBackground)
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .strokeBorder(Color.gray.opacity(0.2), lineWidth: 1)
        )
        .shadow(
            color: QuizColors.forScheme(colorScheme).shadowColor,
            radius: 8,
            x: 0,
            y: 4
        )
        .padding(.horizontal, 16)
        .padding(.top, 40)
    }
}
