import SwiftUI

extension View {
    func cardStyle() -> some View {
        self
            .padding(Theme.cardPadding)
            .background(Color.themeCard)
            .cornerRadius(Theme.cornerRadius)
            .shadow(color: Color.black.opacity(0.05), radius: Theme.shadowRadius, x: 0, y: 1)
    }

    func sectionHeaderStyle() -> some View {
        self
            .font(.caption)
            .fontWeight(.bold)
            .foregroundColor(.secondary)
            .textCase(.uppercase)
    }

    func fadeSlideIn(delay: Double = 0) -> some View {
        modifier(FadeSlideModifier(delay: delay))
    }
}

struct FadeSlideModifier: ViewModifier {
    let delay: Double
    @State private var isVisible: Bool

    init(delay: Double) {
        self.delay = delay
        _isVisible = State(initialValue: false)
    }

    func body(content: Content) -> some View {
        content
            .opacity(isVisible ? 1 : 0)
            .offset(y: isVisible ? 0 : 12)
            .onAppear {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.8).delay(delay)) {
                    isVisible = true
                }
            }
    }
}