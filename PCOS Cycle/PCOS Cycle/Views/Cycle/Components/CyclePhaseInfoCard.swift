import SwiftUI

struct CyclePhaseInfoCard: View {
    let phase: CycleCalculator.CyclePhase
    let dayOfCycle: Int

    var body: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: phase.icon)
                        .font(.title2)
                        .foregroundColor(phase.color)

                    Text(phase.displayName)
                        .font(.headline.weight(.semibold))
                        .foregroundColor(phase.color)

                    Spacer()

                    Text("Day \(dayOfCycle)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.secondary.opacity(0.1))
                        .cornerRadius(6)
                }

                Text(phaseDescription)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineSpacing(4)
            }
        }
    }

    private var phaseDescription: String {
        switch phase {
        case .menstrual:
            return "Your period is here. Rest, stay hydrated, and track any symptoms. Average duration is 3-7 days."
        case .follicular:
            return "Estrogen is rising as your body prepares an egg. Energy levels typically improve during this phase."
        case .ovulation:
            return "Peak fertility window. LH surge triggers ovulation. This is the best time for conception if trying."
        case .luteal:
            return "Progesterone dominates. PMS symptoms may appear. Cycle length variation is most common in this phase for PCOS."
        }
    }
}

#Preview {
    CyclePhaseInfoCard(phase: .follicular, dayOfCycle: 8)
}
