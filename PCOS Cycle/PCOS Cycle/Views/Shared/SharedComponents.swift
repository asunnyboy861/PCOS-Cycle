import SwiftUI

struct CardContainer<Content: View>: View {
    let content: Content
    var cornerRadius: CGFloat = Theme.cornerRadius

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(Theme.cardPadding)
            .background(Color.themeCard)
            .cornerRadius(cornerRadius)
            .shadow(color: Color.black.opacity(0.05), radius: Theme.shadowRadius, x: 0, y: 1)
    }
}

struct FloatingActionButton: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                Text(title)
                    .font(.headline)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: Theme.buttonHeight)
            .background(color)
            .cornerRadius(cornerRadius / 2)
        }
        .buttonStyle(.plain)
    }

    private var cornerRadius: CGFloat { 12.0 }
}

struct EmptyStateView: View {
    let icon: String
    let title: String
    let subtitle: String?

    init(icon: String, title: String, subtitle: String? = nil) {
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
    }

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 48))
                .foregroundColor(.secondary.opacity(0.5))

            Text(title)
                .font(.headline)
                .foregroundColor(.secondary)

            if let subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
}

struct SeverityStarView: View {
    let severity: Int
    var maxStars: Int = 5
    var starSize: CGFloat = 14

    var body: some View {
        HStack(spacing: 2) {
            ForEach(1...maxStars, id: \.self) { index in
                Image(systemName: index <= severity ? "star.fill" : "star")
                    .font(.system(size: starSize))
                    .foregroundColor(index <= severity ? Color.warningYellow : Color.gray.opacity(0.3))
            }
        }
    }
}

struct SectionHeaderView: View {
    let title: String
    var showAllButton: Bool = false
    var onShowAll: (() -> Void)? = nil

    var body: some View {
        HStack {
            Text(title)
                .sectionHeaderStyle()
            Spacer()
            if showAllButton, let onShowAll {
                Button("See All") { onShowAll() }
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(Color.themeAccent)
            }
        }
    }
}