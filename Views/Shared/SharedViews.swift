import SwiftUI

struct AnimatedBackground: View {
    let colorScheme: ColorScheme
    @State private var animate = false
    
    var body: some View {
        ZStack {
            RadialGradient(
                gradient: Gradient(colors: [
                    Color.blue.opacity(colorScheme == .dark ? 0.2 : 0.3),
                    Color.purple.opacity(colorScheme == .dark ? 0.1 : 0.2),
                    colorScheme == .dark ? Color.black : Color.white
                ]), center: .topLeading, startRadius: animate ? 100 : 200, endRadius: 400
            )
            RadialGradient(gradient: Gradient(colors: [
                Color.orange.opacity(colorScheme == .dark ? 0.2 : 0.3),
                Color.pink.opacity(colorScheme == .dark ? 0.1 : 0.2),
                (colorScheme == .dark ? Color.black : Color.white).opacity(0)
            ]), center: .bottomTrailing, startRadius: animate ? 200 : 100, endRadius: 400)
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) {
                animate = true
            }
        }
    }
}

struct BounceButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .opacity(configuration.isPressed ? 0.9 : 1)
            .animation(.spring(), value: configuration.isPressed)
    }
}

struct SuccessBanner: View {
    let message: String
    @Binding var isShowing: Bool
    let type: BannerType
    
    enum BannerType {
        case success
        
        var color: Color {
            switch self {
            case .success: return .green
            }
        }
        
        var icon: String {
            switch self {
            case .success: return "checkmark.circle.fill"
            }
        }
    }
    
    var body: some View {
        if isShowing {
            VStack {
                HStack(spacing: 15) {
                    Image(systemName: type.icon)
                        .font(.system(size: 24))
                        .foregroundColor(.white)
                    Text(message)
                        .font(.headline)
                        .foregroundColor(.white)
                    Spacer()
                    Button(action: {
                        withAnimation(.easeOut) {
                            isShowing = false
                        }
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                    }
                }
                .padding()
                .background(type.color)
                .cornerRadius(10)
                .shadow(radius: 5)
                .padding()
                .transition(.move(edge: .top).combined(with: .opacity))
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    withAnimation {
                        isShowing = false
                    }
                }
            }
        }
    }
}

struct NavigationButton: View {
    let action: () -> Void
    let icon: String
    let text: String
    
    var body: some View {
        Button(action: action) {
            HStack {
                if text == "Next" {
                    Text(text)
                    Image(systemName: icon)
                } else {
                    Image(systemName: icon)
                    Text(text)
                }
            }
            .padding()
            .foregroundColor(.blue)
            .background(Color.blue.opacity(0.1))
            .cornerRadius(10)
        }
    }
}

struct SubTopicBlock: View {
    let code: String
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            Text(code)
                .font(.system(.body, design: .monospaced))
                .padding()
                .background(Color.black.opacity(0.05))
                .cornerRadius(8)
        }
    }
}

struct GemsCard: View {
    let gems: Int
    @State private var isSpinning = false
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Image(systemName: "diamond.fill")
                    .font(.system(size: 28))
                    .foregroundColor(.blue)
                    .rotationEffect(.degrees(isSpinning ? 360 : 0))
                Text("\(gems)")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
            }
            Text("Gems Collected")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.adaptiveBackground(lightColor: .white, darkColor: Color.gray.opacity(0.2)))
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.2), radius: 10, x: 0, y: 5)
        .onAppear {
            isSpinning = true
        }
    }
}

struct LearningProgressView: View {
    @EnvironmentObject var appState: AppState
    let totalTopics: Int
    let unlockedTopics: Int
    @State private var isSpinning = false
    @Environment(\.colorScheme) var colorScheme
    
    var progressPercentage: Int {
        Int(appState.progressPercentage)
    }
    
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Image(systemName: "star.fill")
                    .font(.system(size: 28))
                    .foregroundColor(.yellow)
                    .rotationEffect(.degrees(isSpinning ? 360 : 0))
                Text("\(progressPercentage)%")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.yellow)
            }
            Text("Progress")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.adaptiveBackground(lightColor: .white, darkColor: Color.gray.opacity(0.2)))
        .cornerRadius(15)
        .onAppear {
            isSpinning = true
        }
    }
}

struct ProgressTrackerView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Your Linux Journey")
                .font(.title2)
                .fontWeight(.bold)
            HStack {
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 20)
                        RoundedRectangle(cornerRadius: 10)
                            .fill(LinearGradient(gradient: Gradient(colors: [.blue, .purple]), startPoint: .leading, endPoint: .trailing))
                            .frame(width: geometry.size.width * (CGFloat(appState.progressPercentage) / 100), height: 20)
                            .animation(.spring(), value: appState.progressPercentage)
                    }
                }
                Text("\(appState.progressPercentage)%")
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
            }
            .padding(.vertical, 8)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.2), radius: 5)
    }
}

struct ProgressBar: View {
    let current: Int
    let total: Int
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Progress: \(current)/\(total)")
                .font(.caption)
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .frame(width: geometry.size.width, height: 8)
                        .opacity(0.3)
                        .foregroundColor(.gray)
                    
                    Rectangle()
                        .frame(width: geometry.size.width * CGFloat(current) / CGFloat(total), height: 8)
                        .foregroundColor(.blue)
                }
                .cornerRadius(4)
            }
            .frame(height: 8)
        }
    }
}

struct FeedbackView: View {
    let isCorrect: Bool
    let explanation: String
    let onContinue: () -> Void
    @Environment(\.colorScheme) var colorScheme
    
    var backgroundColor: Color {
        colorScheme == .light ? .white : Color(.systemGray6)
    }
    
    var body: some View {
        VStack {
            Spacer()
            VStack(spacing: 15) {
                Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.system(size: 50))
                    .foregroundColor(isCorrect ? .green : .red)
                Text(isCorrect ? "Correct!" : "Incorrect")
                    .font(.title)
                    .bold()
                    .foregroundColor(.primary)
                Text(explanation)
                    .multilineTextAlignment(.center)
                    .padding()
                    .foregroundColor(.primary)
                Button(action: onContinue) {
                    Text("Continue")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                }
            }
            .padding()
            .background(backgroundColor)
            .cornerRadius(20)
            .shadow(radius: 10)
            .padding()
        }
        .background(Color.black.opacity(0.3))
        .ignoresSafeArea()
    }
}
