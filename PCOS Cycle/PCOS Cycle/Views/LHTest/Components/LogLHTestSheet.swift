import SwiftUI

struct LogLHTestSheet: View {
    @Bindable var viewModel: LHTestViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var selectedResult: LHTestResultType = .negative
    @State private var testDate: Date = .now.startOfDay
    @State private var imageData: Data?
    @State private var notes: String = ""

    var body: some View {
        NavigationView {
            Form {
                Section("Test Result") {
                    Picker("Result Type", selection: $selectedResult) {
                        ForEach(LHTestResultType.allCases) { type in
                            HStack {
                                Image(systemName: type.icon).foregroundColor(type.color)
                                Text(type.displayName)
                            }.tag(type)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Test Date") {
                    DatePicker("Date", selection: $testDate, displayedComponents: .date)
                        .environment(\.locale, Locale(identifier: "en_US"))
                }

                Section("Photo (Optional)") {
                    PhotoPickerView(selectedImageData: $imageData)
                }

                Section("Notes") {
                    TextField("Optional notes...", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Log LH Test")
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

    private func saveAndDismiss() {
        viewModel.addLHTest(
            result: selectedResult,
            testDate: testDate,
            imageData: imageData,
            notes: notes.isEmpty ? nil : notes
        )
        ToastManager.shared.show("LH test saved")
        dismiss()
    }
}