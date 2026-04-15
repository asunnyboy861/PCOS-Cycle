import SwiftUI

@Observable
final class ToastManager {
    static let shared = ToastManager()

    var currentMessage: ToastMessage?
    private var dismissTask: Task<Void, Never>?

    func show(_ message: String, type: ToastType = .success, duration: Double = 2.0) {
        dismissTask?.cancel()

        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            currentMessage = ToastMessage(message: message, type: type)
        }

        dismissTask = Task { @MainActor in
            try? await Task.sleep(for: .seconds(duration))
            guard !Task.isCancelled else { return }
            withAnimation(.easeOut(duration: 0.2)) {
                currentMessage = nil
            }
        }
    }

    func dismiss() {
        dismissTask?.cancel()
        withAnimation(.easeOut(duration: 0.2)) {
            currentMessage = nil
        }
    }

    func showError(_ error: String) {
        show(error, type: .error, duration: 3.0)
    }
}

struct ToastMessage: Equatable, Identifiable {
    let id = UUID()
    let message: String
    let type: ToastType
}

enum ToastType {
    case success
    case info
    case warning
    case error

    var icon: String {
        switch self {
        case .success: return "checkmark.circle.fill"
        case .info: return "info.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .error: return "xmark.circle.fill"
        }
    }

    var backgroundColor: Color {
        switch self {
        case .success: return Color(red: 0.20, green: 0.78, blue: 0.35)
        case .info: return Color(red: 0.23, green: 0.49, blue: 0.89)
        case .warning: return Color(red: 0.95, green: 0.75, blue: 0.20)
        case .error: return Color(red: 0.90, green: 0.25, blue: 0.25)
        }
    }
}
