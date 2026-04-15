import SwiftUI

struct QuickLogFAB: View {
    let hasActivePeriod: Bool
    let onLogPeriodStart: () -> Void
    let onLogPeriodEnd: () -> Void
    let onLogSymptom: () -> Void
    let onManualEntry: () -> Void
    @State private var isExpanded = false

    var body: some View {
        VStack(spacing: 10) {
            if isExpanded {
                expandedOptions
                    .transition(.asymmetric(
                        insertion: .scale(scale: 0.8).combined(with: .opacity),
                        removal: .opacity
                    ))
            }

            primaryButton
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: isExpanded)
    }

    private var expandedOptions: some View {
        VStack(spacing: 8) {
            Button(action: {
                onLogSymptom()
                withAnimation(.spring(response: 0.3)) { isExpanded = false }
            }) {
                HStack(spacing: 8) {
                    Image(systemName: "heart.text.square")
                        .font(.system(size: 14, weight: .semibold))
                    Text("Log Symptom")
                        .font(.subheadline.weight(.medium))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(Color.themeLavender)
                .cornerRadius(10)
            }

            Button(action: {
                onManualEntry()
                withAnimation(.spring(response: 0.3)) { isExpanded = false }
            }) {
                HStack(spacing: 8) {
                    Image(systemName: "pencil.line")
                        .font(.system(size: 14, weight: .semibold))
                    Text("Manual Entry")
                        .font(.subheadline.weight(.medium))
                }
                .foregroundColor(Color.themeAccent)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(Color.themeAccent.opacity(0.08))
                .cornerRadius(10)
            }
        }
    }

    private var primaryButton: some View {
        Button(action: {
            if hasActivePeriod {
                onLogPeriodEnd()
            } else if isExpanded {
                onLogPeriodStart()
                withAnimation(.spring(response: 0.3)) { isExpanded = false }
            } else {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    isExpanded = true
                }
            }
        }) {
            HStack(spacing: 8) {
                Image(systemName: hasActivePeriod ? "checkmark.circle.fill" : (isExpanded ? "xmark" : "plus.circle.fill"))
                    .font(.system(size: 16, weight: .semibold))
                Text(hasActivePeriod ? "Log Period End" : (isExpanded ? "Cancel" : "Log Period Start"))
                    .font(.headline)
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: Theme.buttonHeight)
            .background(hasActivePeriod ? Color.themeSageGreen : Color.themeCoral)
            .cornerRadius(12)
        }
    }
}
