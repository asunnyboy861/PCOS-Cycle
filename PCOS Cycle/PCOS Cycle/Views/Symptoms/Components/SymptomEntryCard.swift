import SwiftUI

struct SymptomEntryCard: View {
    let entry: Symptom
    let onDelete: () -> Void
    var cycles: [CycleEntry] = []

    private var symptomType: SymptomType? { SymptomType(rawValue: entry.type ?? "") }

    private var cyclePhase: CycleCalculator.CyclePhase? {
        CycleCalculator.cyclePhase(for: entry.date ?? Date(), cycles: cycles)
    }

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(symptomType?.color.opacity(0.15) ?? Color.gray.opacity(0.15))
                    .frame(width: 44, height: 44)

                Image(systemName: symptomType?.icon ?? "questionmark")
                    .font(.body)
                    .foregroundColor(symptomType?.color ?? .secondary)
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(symptomType?.displayName ?? "Unknown")
                        .font(.subheadline.weight(.semibold))

                    if let phase = cyclePhase {
                        Text(phase.shortName)
                            .font(.caption2)
                            .foregroundColor(phase.color)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(phase.color.opacity(0.1))
                            .cornerRadius(4)
                    }

                    Spacer()

                    Text(entry.date?.formatted(date: .abbreviated, time: .omitted) ?? "")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                HStack(spacing: 8) {
                    SeverityStarView(severity: Int(entry.severity), starSize: 12)

                    Spacer()

                    Menu {
                        Button(role: .destructive, action: onDelete) {
                            Label("Delete", systemImage: "trash")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                if let notes = entry.notes, !notes.isEmpty {
                    Text(notes)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                        .padding(.top, 2)
                }
            }
        }
        .padding(14)
        .background(Color.themeCard)
        .cornerRadius(Theme.cornerRadius)
        .shadow(color: Color.black.opacity(0.04), radius: Theme.shadowRadius, x: 0, y: 1)
    }
}

#Preview {
    SymptomEntryCard(entry: {
        let ctx = PersistenceController.shared.container.viewContext
        let s = Symptom(context: ctx)
        s.id = UUID()
        s.type = "acne"
        s.severity = 3
        s.date = Date()
        return s
    }(), onDelete: {})
}