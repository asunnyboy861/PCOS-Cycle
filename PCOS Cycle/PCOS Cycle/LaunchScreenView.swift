import SwiftUI

struct LaunchScreenView: View {
    var body: some View {
        ZStack {
            Color.themeBackground
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Image(systemName: "heart.text.square.fill")
                    .font(.system(size: 72))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.themeTeal, Color.themeCoral],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                VStack(spacing: 6) {
                    Text("PCOS Cycle Tracker")
                        .font(.title.bold())
                        .foregroundColor(.primary)

                    Text("Your data. Your privacy. Your health.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

#Preview {
    LaunchScreenView()
}