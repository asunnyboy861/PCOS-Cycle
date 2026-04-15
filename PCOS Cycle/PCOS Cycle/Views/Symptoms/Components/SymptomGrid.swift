import SwiftUI

struct SymptomGrid: View {
    @Bindable var viewModel: SymptomViewModel
    @State private var selectedTypes: Set<SymptomType> = []
    @State private var severities: [SymptomType: Int] = [:]
    @State private var notes: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Select Symptoms")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

        ScrollView(.vertical, showsIndicators: false) {
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ForEach(SymptomType.allCases) { type in
                    SymptomTypeCell(
                        type: type,
                        isSelected: selectedTypes.contains(type),
                        severity: severities[type] ?? 0,
                        onTap: { toggleSelection(type) }
                    )
                }
            }
        }
        .frame(maxHeight: 320)

            if !selectedTypes.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Severity (1-5)")
                        .font(.subheadline.weight(.medium))

                    ForEach(Array(selectedTypes), id: \.self) { type in
                        HStack {
                            Image(systemName: type.icon)
                                .foregroundColor(type.color)
                            Text(type.shortName)
                                .font(.subheadline)
                            Spacer()
                            SeverityStarView(
                                severity: severities[type] ?? 1,
                                starSize: 18
                            )
                        }
                        .padding(8)
                        .background(Color.themeBackground)
                        .cornerRadius(8)
                    }
                }
            }

            TextField("Add notes...", text: $notes, axis: .vertical)
                .lineLimit(2...4)
                .textFieldStyle(.roundedBorder)

            Button(action: saveSymptoms) {
                Text("Save Symptoms")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: Theme.buttonHeight)
                    .background(selectedTypes.isEmpty ? Color.gray : Color.themeAccent)
                    .cornerRadius(12)
            }
            .disabled(selectedTypes.isEmpty)
            .animation(.easeInOut(duration: 0.2), value: selectedTypes.isEmpty)
        }
    }

    private func toggleSelection(_ type: SymptomType) {
        withAnimation(.easeInOut(duration: 0.15)) {
            if selectedTypes.contains(type) {
                selectedTypes.remove(type)
                severities.removeValue(forKey: type)
            } else {
                selectedTypes.insert(type)
                severities[type] = 3
            }
        }
    }

    private func saveSymptoms() {
        let count = selectedTypes.count
        for type in selectedTypes {
            viewModel.addSymptom(
                type: type,
                severity: Int16(severities[type] ?? 3),
                date: viewModel.selectedDate,
                notes: notes.isEmpty ? nil : notes
            )
        }
        ToastManager.shared.show("\(count) symptom\(count > 1 ? "s" : "") saved")
        selectedTypes.removeAll()
        severities.removeAll()
        notes = ""
    }
}

private struct SymptomTypeCell: View {
    let type: SymptomType
    let isSelected: Bool
    let severity: Int
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 6) {
                Image(systemName: type.icon)
                    .font(.title2)
                    .foregroundColor(isSelected ? .white : type.color)

                Text(type.shortName)
                    .font(.caption.weight(isSelected ? .semibold : .regular))
                    .foregroundColor(isSelected ? .white : .primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                if isSelected && severity > 0 {
                    HStack(spacing: 2) {
                        ForEach(1...5, id: \.self) { i in
                            Image(systemName: i <= severity ? "star.fill" : "star")
                                .font(.system(size: 8))
                                .foregroundColor(.white.opacity(i <= severity ? 1 : 0.5))
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(isSelected ? type.color : Color.themeCard)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .strokeBorder(isSelected ? type.color : Color.clear, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
    }
}