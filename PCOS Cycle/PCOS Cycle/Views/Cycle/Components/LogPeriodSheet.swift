import SwiftUI

struct LogPeriodSheet: View {
    @Bindable var viewModel: CycleViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var startDate: Date = .now.startOfDay
    @State private var endDate: Date?
    @State private var notes: String = ""

    private var isEditing: Bool { viewModel.editingCycle != nil }

    init(viewModel: CycleViewModel) {
        self.viewModel = viewModel
        if let cycle = viewModel.editingCycle {
            _startDate = State(initialValue: cycle.startDate ?? .now.startOfDay)
            _endDate = State(initialValue: cycle.endDate)
            _notes = State(initialValue: cycle.notes ?? "")
        }
    }

    var body: some View {
        NavigationView {
            Form {
                Section("Period Dates") {
                    DatePicker("Start Date", selection: $startDate, displayedComponents: .date)
                        .environment(\.locale, Locale(identifier: "en_US"))

                    Toggle("End Date Logged?", isOn: Binding(
                        get: { endDate != nil },
                        set: { newValue in endDate = newValue ? startDate.adding(days: 5) : nil }
                    ))

                    if let end = endDate {
                        DatePicker("End Date", selection: Binding(
                            get: { end },
                            set: { endDate = $0 }
                        ), displayedComponents: .date)
                            .environment(\.locale, Locale(identifier: "en_US"))
                    }
                }

                Section("Notes") {
                    TextField("Optional notes...", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle(isEditing ? "Edit Period" : "Log Period")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { saveAndDismiss() }
                        .fontWeight(.bold)
                }
            }
        }
    }

    func saveAndDismiss() {
        if let existing = viewModel.editingCycle {
            viewModel.updateCycle(existing, startDate: startDate, endDate: endDate, notes: notes.isEmpty ? nil : notes)
        } else {
            viewModel.addCycle(startDate: startDate, endDate: endDate, notes: notes.isEmpty ? nil : notes)
        }
        ToastManager.shared.show("Period logged successfully")
        dismiss()
    }
}