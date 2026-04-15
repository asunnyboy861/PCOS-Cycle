import SwiftUI
import CoreData

struct SymptomView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var viewModel: SymptomViewModel
    @State private var showingDeleteConfirmation = false
    @State private var symptomToDelete: Symptom?

    init() {
        let context = PersistenceController.shared.container.viewContext
        _viewModel = State(initialValue: SymptomViewModel(context: context))
    }

    var body: some View {
        NavigationView {
            ScrollView(showsIndicators: false) {
                VStack(spacing: Theme.sectionSpacing) {
                    dateSelectorSection
                        .fadeSlideIn(delay: 0)

                    symptomLogSection
                        .fadeSlideIn(delay: 0.1)

                    historySection
                        .fadeSlideIn(delay: 0.2)
                }
                .padding(.horizontal, Theme.screenPadding)
            }
            .background(Color.themeBackground.ignoresSafeArea())
            .navigationTitle("Symptoms")
            .alert("Delete Symptom?", isPresented: $showingDeleteConfirmation) {
                Button("Cancel", role: .cancel) {}
                Button("Delete", role: .destructive) {
                    if let entry = symptomToDelete { viewModel.deleteSymptom(entry) }
                }
            } message: {
                Text("This will permanently delete this symptom record.")
            }
        }
    }

    private var dateSelectorSection: some View {
        CardContainer {
            VStack(spacing: 12) {
                HStack {
                    Button(action: { withAnimation(.easeInOut(duration: 0.2)) { viewModel.selectedDate = viewModel.selectedDate.adding(months: -1) } }) {
                        Image(systemName: "chevron.left")
                            .font(.body.weight(.semibold))
                            .foregroundColor(Color.themeAccent)
                    }

                    Spacer()

                    Text(viewModel.selectedDate.formatted(date: .long, time: .omitted))
                        .font(.headline.weight(.semibold))

                    Spacer()

                    HStack(spacing: 12) {
                        Button(action: { withAnimation(.easeInOut(duration: 0.2)) { viewModel.selectedDate = Date() } }) {
                            Text("Today")
                                .font(.caption.weight(.medium))
                                .foregroundColor(Color.themeAccent)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.themeAccent.opacity(0.1))
                                .cornerRadius(6)
                        }

                        Button(action: { withAnimation(.easeInOut(duration: 0.2)) { viewModel.selectedDate = viewModel.selectedDate.adding(months: 1) } }) {
                            Image(systemName: "chevron.right")
                                .font(.body.weight(.semibold))
                                .foregroundColor(Color.themeAccent)
                        }
                    }
                }

                CalendarGridView(
                    selectedDate: $viewModel.selectedDate,
                    cycles: [],
                    symptomDates: viewModel.symptoms.compactMap { $0.date }
                )

                let todaySymptoms = viewModel.symptomsForDate(viewModel.selectedDate)
                if !todaySymptoms.isEmpty {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(Color.themeAccent)
                        Text("\(todaySymptoms.count) symptom\(todaySymptoms.count == 1 ? "" : "s") on this day")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
    }

    private var symptomLogSection: some View {
        CardContainer {
            SymptomGrid(viewModel: viewModel)
        }
    }

    private var historySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(title: "Recent Symptoms")

            if viewModel.symptoms.isEmpty {
                EmptyStateView(icon: "heart.text.square", title: "No symptoms recorded yet", subtitle: "Use the form above to log your PCOS symptoms.")
                    .padding(.vertical, 24)
            } else {
                LazyVStack(spacing: 10) {
                    ForEach(viewModel.symptoms.prefix(20)) { entry in
                        SymptomEntryCard(entry: entry, onDelete: {
                            symptomToDelete = entry
                            showingDeleteConfirmation = true
                        }, cycles: viewModel.cycles)
                    }
                }
            }
        }
    }
}

#Preview {
    SymptomView()
}