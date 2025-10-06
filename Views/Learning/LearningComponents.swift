import SwiftUI

struct EnhancedCategoryCard: View {
    let category: any CategoryType
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 15) {
                ZStack {
                    Circle()
                        .fill(category.color.opacity(0.2))
                        .frame(width: 50, height: 50)
                    Image(systemName: category.image)
                        .font(.system(size: 24))
                        .foregroundColor(category.color)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(category.title)
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    Text(category.description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
                    .font(.system(size: 14, weight: .semibold))
            }
        }
        .padding()
        .background(Color.adaptiveBackground(
            lightColor: .white,
            darkColor: Color.gray.opacity(0.2)
        ))
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

struct ExampleCard: View {
    let example: Example
    let isRevealed: Bool
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(example.title)
                    .font(.headline)
                Spacer()
                Image(systemName: isRevealed ? "chevron.up" : "chevron.down")
                    .foregroundColor(.blue)
            }
            if isRevealed {
                Text(example.description)
                    .font(.body)
                if let subTopic = example.subTopic {
                    SubTopicBlock(code: subTopic)
                }
            }
        }
        .padding()
        .background(colorScheme == .dark ? Color.gray.opacity(0.3) : Color.gray.opacity(0.1))
        .cornerRadius(10)
        .padding(.horizontal)
    }
}

struct ExampleCardView: View {
    let example: Example
    @State private var isExpanded = false
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Button(action: { withAnimation { isExpanded.toggle() } }) {
                HStack {
                    Text(example.title)
                        .font(.headline)
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                }
            }
            .foregroundColor(.primary)
            if isExpanded {
                Text(example.description)
                    .padding(.vertical, 5)
                if let subTopic = example.subTopic {
                    Text(subTopic)
                        .font(.system(.body, design: .monospaced))
                        .padding()
                        .background(colorScheme == .dark ? Color.gray.opacity(0.3) : Color.gray.opacity(0.1))
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(colorScheme == .dark ? Color.gray.opacity(0.2) : Color.white)
        .cornerRadius(10)
        .shadow(radius: 2)
        .padding(.horizontal)
    }
}


struct TopicCard: View {
    let topic: Topic
    let isUnlocked: Bool
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        HStack {
            Image(systemName: isUnlocked ? "checkmark.circle.fill" : "lock.fill")
                .foregroundColor(isUnlocked ? .green : .gray)
            VStack(alignment: .leading) {
                Text(topic.title)
                    .font(.headline)
                    .foregroundColor(isUnlocked ? .primary : .gray)
                Text(topic.difficulty.rawValue)
                    .font(.caption)
                    .foregroundColor(difficultyColor(topic.difficulty))
            }
            Spacer()
            if isUnlocked {
                Image(systemName: "chevron.right")
                    .foregroundColor(.blue)
            }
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

