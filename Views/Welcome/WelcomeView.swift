import SwiftUI

struct WelcomeView: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var currentStep = 0
    @AppStorage("hasCompletedWelcomeView") private var hasCompletedWelcomeView = false
    
    private struct ThemeColors {
        let background: Color
        let highlight: Color
        static var darkMode: ThemeColors {
            ThemeColors(
                background: Color.black.opacity(0.3),
                highlight: Color.white.opacity(0.9)
            )
        }
        static var lightMode: ThemeColors {
            ThemeColors(
                background: Color.white.opacity(0.6),
                highlight: Color.black.opacity(0.8)
            )
        }
    }
    
    private var colors: ThemeColors {
        colorScheme == .dark ? .darkMode : .lightMode
    }
    
    private let tutorialSteps = [
        TutorialStep(
            title: "Welcome to CyberGuardian!",
            description: "Explore the secrets of cybersecurity and level up your skills!",
            imageName: "lock.fill",
            color: .blue
        ),
        TutorialStep(
            title: "Interactive Learning!",
            description: "Solve challenges, learn hacking techniques, and protect your digital world!",
            imageName: "keyboard.fill",
            color: .green
        ),
        TutorialStep(
            title: "Earn Rewards!",
            description: "Collect badges, track progress, and become a cybersecurity expert!",
            imageName: "medal.fill",
            color: .orange
        )
    ]
    
    var body: some View {
        ZStack {
            AnimatedBackground(colorScheme: colorScheme)
            VStack(spacing: 25) {
                TabView(selection: $currentStep) {
                    ForEach(0..<tutorialSteps.count, id: \ .self) { index in
                        TutorialStepView(
                            step: tutorialSteps[index],
                            isActive: currentStep == index,
                            colorScheme: colorScheme
                        )
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
                
                VStack(spacing: 10) {
                    Button(action: {
                        withAnimation(.easeInOut) {
                            if currentStep < tutorialSteps.count - 1 {
                                currentStep += 1
                            } else {
                                finishOnboarding()
                            }
                        }
                    }) {
                        Text(currentStep < tutorialSteps.count - 1 ? "Next Step" : "Start Now!")
                            .fontWeight(.bold)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(tutorialSteps[currentStep].color.opacity(0.9))
                            .foregroundColor(.white)
                            .cornerRadius(20)
                            .shadow(radius: 3)
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    if currentStep < tutorialSteps.count - 1 {
                        Button(action: finishOnboarding) {
                            Text("Skip Tutorial")
                                .foregroundColor(.gray)
                                .underline()
                        }
                    }
                }
                .padding(.horizontal, 25)
            }
            .padding(.bottom, 40)
        }
    }
    
    private func finishOnboarding() {
        withAnimation {
            hasCompletedWelcomeView = true
        }
    }
}

struct TutorialStepView: View {
    let step: TutorialStep
    let isActive: Bool
    let colorScheme: ColorScheme
    
    @State private var iconBounce = false
    @State private var textFadeIn = false
    
    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(step.color.opacity(colorScheme == .dark ? 0.25 : 0.15))
                    .frame(width: 140, height: 140)
                    .scaleEffect(iconBounce ? 1.05 : 0.95)
                    .animation(
                        Animation.easeInOut(duration: 1.2)
                            .repeatForever(autoreverses: true),
                        value: iconBounce
                    )
                Image(systemName: step.imageName)
                    .font(.system(size: 55))
                    .foregroundColor(step.color)
                    .rotationEffect(.degrees(iconBounce ? 10 : -10))
                    .animation(
                        Animation.easeInOut(duration: 0.8)
                            .repeatForever(autoreverses: true),
                        value: iconBounce
                    )
            }
            .padding(.top, 30)
            
            VStack(spacing: 10) {
                Text(step.title)
                    .font(.title3)
                    .fontWeight(.bold)
                    .opacity(textFadeIn ? 1 : 0)
                    .animation(Animation.easeOut(duration: 0.8).delay(0.2), value: textFadeIn)
                Text(step.description)
                    .font(.body)
                    .foregroundColor(colorScheme == .dark ? .gray : .black)
                    .multilineTextAlignment(.center)
                    .opacity(textFadeIn ? 1 : 0)
                    .animation(Animation.easeOut(duration: 0.8).delay(0.4), value: textFadeIn)
            }
        }
        .padding()
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                if isActive {
                    iconBounce = true
                    textFadeIn = true
                }
            }
        }
    }
}

