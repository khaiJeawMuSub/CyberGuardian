import SwiftUI

struct AnswerButton: View {
    let text: String
    let isSelected: Bool
    let showResult: Bool
    let isCorrect: Bool
    let action: () -> Void
    @Environment(\.colorScheme) var colorScheme
    private struct ButtonColorScheme {
        let background: Color
        let border: Color
        let shadow: Color
        static var dark: ButtonColorScheme {
            ButtonColorScheme(
                background: Color.gray.opacity(0.15),
                border: Color.gray.opacity(0.3),
                shadow: Color.white.opacity(0.1)
            )
        }
        static var light: ButtonColorScheme {
            ButtonColorScheme(
                background: Color.white,
                border: Color.gray.opacity(0.2),
                shadow: Color.black.opacity(0.05)
            )
        }
    }
    private var colors: ButtonColorScheme {
        return colorScheme == .dark ? .dark : .light
    }
    private var backgroundColor: Color {
        if showResult {
            return isCorrect ? Color.green.opacity(0.15) : Color.red.opacity(0.15)
        }
        return isSelected ? (colorScheme == .dark ? Color.blue.opacity(0.15) : Color.blue.opacity(0.08)) : colors.background
    }
    private var borderColor: Color {
        if showResult {
            return isCorrect ? Color.green.opacity(0.3) : Color.red.opacity(0.3)
        }
        return isSelected ? Color.blue.opacity(0.3) : colors.border
    }
    private var textColor: Color {
        if showResult {
            return isCorrect ? .green : .red
        }
        return isSelected ? .blue : (colorScheme == .dark ? .white : .primary)
    }
    var body: some View {
        Button(action: action) {
            Text(text)
                .foregroundColor(textColor)
                .padding()
                .frame(maxWidth: .infinity)
                .background(backgroundColor)
                .cornerRadius(15)
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .strokeBorder(borderColor, lineWidth: 1)
                )
                .shadow(color: colors.shadow, radius: 10, x: 0, y: 5)
        }
    }
}

struct ContinueButton: View {
    let onContinue: () -> Void
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        Button(action: onContinue) {
            Text("Continue")
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .cornerRadius(15)
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .strokeBorder(Color.green.opacity(0.2), lineWidth: 1)
                )
                .shadow(color: QuizColors.forScheme(colorScheme).shadowColor, radius: 10, x: 0, y: 5)
        }
        .padding(.horizontal)
        .padding(.bottom)
    }
}

struct GemsEarnedBadge:View {
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        HStack {
            Image(systemName: "diamond.fill")
                .foregroundColor(.blue)
            Text("+10 Gems")
                .foregroundColor(.blue)
                .fontWeight(.bold)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 20)
        .background(QuizColors.forScheme(colorScheme).buttonBackground)
        .cornerRadius(10)
        .overlay(RoundedRectangle(cornerRadius: 10)
                .strokeBorder(Color.blue.opacity(0.2), lineWidth: 1)
        )
    }
}

struct HintButton: View {
    let hint: Hint
    let isUnlocked: Bool
    let action: () -> Void
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isUnlocked ? Color.blue.opacity(0.1) : Color.gray.opacity(0.2))
                        .frame(width: 36, height: 36)
                    Image(systemName: isUnlocked ? "lightbulb.fill" : "lightbulb")
                        .foregroundColor(isUnlocked ? .blue : .gray)
                }
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(isUnlocked ? "Hint Unlocked" : "Locked Hint")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(isUnlocked ? .blue : .primary)
                        Spacer()
                        if !isUnlocked {
                            HStack(spacing: 4) {
                                Circle()
                                    .fill(Color.blue)
                                    .frame(width: 16, height: 16)
                                Text("\(hint.gemCost)")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.blue)
                                Image(systemName: "lock.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    if isUnlocked {
                        Text(hint.content)
                            .font(.system(size: 14))
                            .foregroundColor(.blue)
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isUnlocked ? Color.blue.opacity(0.05) : Color.gray.opacity(0.05))
            )
            if !isUnlocked {
                Button(action: action) {
                    Text("Unlock Hint")
                        .font(.system(size: 14, weight: .medium))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    isUnlocked ? Color.blue.opacity(0.2) : Color.gray.opacity(0.2),
                    lineWidth: 1
                )
        )
    }
}
