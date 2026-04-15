import SwiftUI

struct OnboardingView: View {
    let onComplete: () -> Void
    @State private var currentPage = 0

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [backgroundColorForPage(currentPage), Color.themeBackground],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            TabView(selection: $currentPage) {
                OnboardingPage(
                    icon: "heart.text.square.fill",
                    title: "Track Your Cycle.\nYour Way.",
                    subtitle: "Built for PCOS. 100% private.\nNo predictions — just your real data.",
                    iconColor: Color.themeCoral,
                    backgroundColor: Color.themeCoral.opacity(0.1),
                    buttonText: "Get Started",
                    showSkip: true,
                    onButtonTapped: { withAnimation { currentPage = 1 } },
                    onSkip: onComplete
                )
                .tag(0)

                OnboardingPage(
                    icon: "lock.shield.fill",
                    title: "Your Data Stays\nOn Your Device.",
                    subtitle: "✓ No account required\n✓ No cloud storage\n✓ No data sharing\n✓ No network access",
                    iconColor: Color.themeOceanBlue,
                    backgroundColor: Color.themeOceanBlue.opacity(0.1),
                    buttonText: "Continue",
                    showSkip: true,
                    onButtonTapped: { withAnimation { currentPage = 2 } },
                    onSkip: onComplete
                )
                .tag(1)

                OnboardingPage(
                    icon: "cross.case.fill",
                    title: "Data Recording\nTool Only.",
                    subtitle: "This app does not provide medical advice,\ndiagnosis, or treatment recommendations.\nAlways consult a qualified healthcare provider.",
                    iconColor: Color.themeLavender,
                    backgroundColor: Color.themeLavender.opacity(0.1),
                    buttonText: "I Understand",
                    showSkip: true,
                    onButtonTapped: { withAnimation { currentPage = 3 } },
                    onSkip: onComplete
                )
                .tag(2)

                OnboardingPage(
                    icon: "calendar.badge.plus",
                    title: "Ready to Log\nYour First Period?",
                    subtitle: "",
                    iconColor: Color.themeSageGreen,
                    backgroundColor: Color.themeSageGreen.opacity(0.1),
                    primaryButtonText: "Log Now",
                    secondaryButtonText: "Maybe Later",
                    onPrimaryTapped: onComplete,
                    onSecondaryTapped: onComplete
                )
                .tag(3)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut(duration: 0.3), value: currentPage)

            VStack {
                Spacer()
                pageIndicator
                    .padding(.bottom, 120)
            }
        }
    }

    private var pageIndicator: some View {
        HStack(spacing: 8) {
            ForEach(0..<4, id: \.self) { index in
                Circle()
                    .fill(currentPage == index ? Color.themeAccent : Color.secondary.opacity(0.3))
                    .frame(width: 8, height: 8)
                    .animation(.easeInOut(duration: 0.2), value: currentPage)
            }
        }
    }

    private func backgroundColorForPage(_ page: Int) -> Color {
        switch page {
        case 0: return Color.themeCoral.opacity(0.05)
        case 1: return Color.themeOceanBlue.opacity(0.05)
        case 2: return Color.themeLavender.opacity(0.05)
        case 3: return Color.themeSageGreen.opacity(0.05)
        default: return Color.themeBackground
        }
    }
}

private struct OnboardingPage: View {
    let icon: String
    let title: String
    let subtitle: String
    var iconColor: Color = Color.themeAccent
    var backgroundColor: Color = Color.themeAccent.opacity(0.1)
    var buttonText: String?
    var primaryButtonText: String?
    var secondaryButtonText: String?
    var showSkip: Bool = false
    var onButtonTapped: (() -> Void)?
    var onPrimaryTapped: (() -> Void)?
    var onSecondaryTapped: (() -> Void)?
    var onSkip: (() -> Void)?

    var body: some View {
        VStack(spacing: 32) {
            if showSkip {
                HStack {
                    Spacer()
                    Button(action: { onSkip?() }) {
                        Text("Skip")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal, Theme.screenPadding)
                }
                .padding(.top, 20)
            }

            Spacer()

            ZStack {
                Circle()
                    .fill(backgroundColor)
                    .frame(width: 140, height: 140)

                Image(systemName: icon)
                    .font(.system(size: 56))
                    .foregroundStyle(iconColor)
            }

            Text(title)
                .font(.title.bold())
                .multilineTextAlignment(.center)
                .lineSpacing(6)

            if !subtitle.isEmpty {
                Text(subtitle)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(8)
            }

            Spacer()

            if let buttonText, let onButtonTapped {
                Button(action: onButtonTapped) {
                    Text(buttonText)
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: Theme.buttonHeight)
                        .background(iconColor)
                        .cornerRadius(12)
                }
                .padding(.horizontal, Theme.screenPadding)
            }

            if let primaryButtonText, let onPrimaryTapped {
                VStack(spacing: 12) {
                    Button(action: onPrimaryTapped) {
                        Text(primaryButtonText)
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: Theme.buttonHeight)
                            .background(iconColor)
                            .cornerRadius(12)
                    }

                    if let secondaryButtonText, let onSecondaryTapped {
                        Button(action: onSecondaryTapped) {
                            Text(secondaryButtonText)
                                .font(.subheadline)
                                .foregroundColor(iconColor)
                                .frame(maxWidth: .infinity)
                                .frame(height: Theme.buttonHeight)
                                .background(iconColor.opacity(0.1))
                                .cornerRadius(12)
                        }
                    }
                }
                .padding(.horizontal, Theme.screenPadding)
            }
        }
        .padding(.top, 60)
        .padding(.bottom, 40)
    }
}

#Preview {
    OnboardingView(onComplete: {})
}
