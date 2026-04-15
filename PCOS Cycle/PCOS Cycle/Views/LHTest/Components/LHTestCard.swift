import SwiftUI

struct LHTestCard: View {
    let entry: LHTestResult
    let onTap: () -> Void
    let onDelete: () -> Void

    private var resultType: LHTestResultType? { LHTestResultType(rawValue: entry.result ?? "") }

    var body: some View {
        HStack(spacing: 14) {
            if let data = entry.imageData, let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 56, height: 56)
                    .clipped()
                    .cornerRadius(10)
            } else {
                ZStack {
                    Circle()
                        .fill(resultType?.color.opacity(0.15) ?? Color.gray.opacity(0.15))
                        .frame(width: 56, height: 56)

                    Image(systemName: resultType?.icon ?? "drop")
                        .font(.title2)
                        .foregroundColor(resultType?.color ?? .secondary)
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Label(resultType?.displayName ?? "Unknown", systemImage: resultType?.icon ?? "drop")
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(resultType?.color ?? .primary)

                    Spacer()

                    Text(entry.testDate?.formatted(date: .abbreviated, time: .omitted) ?? "")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                if let notes = entry.notes, !notes.isEmpty {
                    Text(notes)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }

                HStack {
                    Spacer()

                    Menu {
                        Button(action: onTap) {
                            Label("View Details", systemImage: "eye")
                        }
                        Button(role: .destructive, action: onDelete) {
                            Label("Delete", systemImage: "trash")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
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
    LHTestCard(entry: {
        let ctx = PersistenceController.shared.container.viewContext
        let t = LHTestResult(context: ctx)
        t.id = UUID()
        t.result = "strongPositive"
        t.testDate = Date()
        t.notes = "Test note"
        return t
    }(), onTap: {}, onDelete: {})
}