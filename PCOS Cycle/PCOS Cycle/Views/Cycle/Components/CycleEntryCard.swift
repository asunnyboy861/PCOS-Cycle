import SwiftUI

struct CycleEntryCard: View {
    let entry: CycleEntry
    let onTap: () -> Void
    let onDelete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 6) {
                        Image(systemName: "calendar.badge.plus")
                            .font(.caption)
                            .foregroundColor(Color.themeCoral)

                        Text(entry.startDate?.formatted(date: .abbreviated, time: .omitted) ?? "")
                            .font(.subheadline.weight(.semibold))
                    }

                    if let endDate = entry.endDate {
                        HStack(spacing: 6) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.caption)
                                .foregroundColor(.secondary)

                            Text(endDate.formatted(date: .abbreviated, time: .omitted))
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    } else {
                        HStack(spacing: 6) {
                            Image(systemName: "clock.fill")
                                .font(.caption)
                                .foregroundColor(Color.warningYellow)

                            Text("In Progress")
                                .font(.subheadline)
                                .foregroundColor(Color.warningYellow)
                        }
                    }
                }

                Spacer()

                Menu {
                    Button(action: onTap) {
                        Label("Edit", systemImage: "pencil")
                    }
                    Button(role: .destructive, action: onDelete) {
                        Label("Delete", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .font(.title3)
                        .foregroundColor(.secondary)
                }
            }

            HStack(spacing: 16) {
                StatBadge(label: "Length", value: "\(entry.periodLength)d")
                StatBadge(label: "Cycle", value: "\(entry.cycleLength)d")
            }

            if let notes = entry.notes, !notes.isEmpty {
                Divider()

                Text(notes)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(16)
        .background(Color.themeCard)
        .cornerRadius(Theme.cornerRadius)
        .shadow(color: Color.black.opacity(0.04), radius: Theme.shadowRadius, x: 0, y: 1)
    }
}

private struct StatBadge: View {
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.caption.weight(.bold))
                .foregroundColor(Color.themeAccent)
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
    }
}