import SwiftUI

struct ToastOverlayView: View {
    @State private var manager = ToastManager.shared

    var body: some View {
        if let toast = manager.currentMessage {
            VStack {
                HStack(spacing: 12) {
                    Image(systemName: toast.type.icon)
                        .font(.body.weight(.semibold))
                        .foregroundColor(.white)

                    Text(toast.message)
                        .font(.callout.weight(.medium))
                        .foregroundColor(.white)
                        .lineLimit(2)

                    Spacer(minLength: 0)

                    Button(action: { manager.dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(toast.type.backgroundColor)
                .cornerRadius(Theme.cornerRadius)
                .shadow(color: Color.black.opacity(0.15), radius: 8, y: 4)
                .padding(.horizontal, Theme.screenPadding)
                .padding(.top, 4)
                .transition(.asymmetric(
                    insertion: .move(edge: .top).combined(with: .opacity),
                    removal: .opacity
                ))

                Spacer()
            }
        }
    }
}
