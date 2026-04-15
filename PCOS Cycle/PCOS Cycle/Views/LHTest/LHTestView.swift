import SwiftUI
import CoreData

struct LHTestView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var viewModel: LHTestViewModel
    @State private var showingDeleteConfirmation = false
    @State private var testToDelete: LHTestResult?
    @State private var showingDetailSheet = false
    @State private var selectedTest: LHTestResult?

    init() {
        let context = PersistenceController.shared.container.viewContext
        _viewModel = State(initialValue: LHTestViewModel(context: context))
    }

    var body: some View {
        NavigationView {
            ScrollView(showsIndicators: false) {
                VStack(spacing: Theme.sectionSpacing) {
                    statsSection
                        .fadeSlideIn(delay: 0)

                    actionButtonSection
                        .fadeSlideIn(delay: 0.1)

                    historySection
                        .fadeSlideIn(delay: 0.2)
                }
                .padding(.horizontal, Theme.screenPadding)
            }
            .background(Color.themeBackground.ignoresSafeArea())
            .navigationTitle("LH Test")
            .sheet(isPresented: $viewModel.showingLogSheet) {
                LogLHTestSheet(viewModel: viewModel)
            }
            .sheet(isPresented: $showingDetailSheet) {
                if let test = selectedTest { LHTestDetailView(test: test) }
            }
            .alert("Delete LH Test?", isPresented: $showingDeleteConfirmation) {
                Button("Cancel", role: .cancel) {}
                Button("Delete", role: .destructive) {
                    if let entry = testToDelete { viewModel.deleteLHTest(entry) }
                }
            } message: {
                Text("This will permanently delete this test record.")
            }
        }
    }

    private var statsSection: some View {
        CardContainer {
            HStack(spacing: 16) {
                StatItem(value: "\(viewModel.totalTests)", label: "Total Tests", icon: "drop.fill", color: Color.themeOceanBlue)
                StatItem(value: "\(viewModel.recentPositiveCount)", label: "Positive", icon: "checkmark.circle.fill", color: Color.themeCoral)
                Spacer()
            }
        }
    }

    private var actionButtonSection: some View {
        FloatingActionButton(
            title: "Log New LH Test",
            icon: "plus.circle.fill",
            color: Color.themeOceanBlue,
            action: { viewModel.showingLogSheet = true }
        )
    }

    private var historySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(title: "Test History")

            if viewModel.lhTests.isEmpty {
                EmptyStateView(icon: "drop.fill", title: "No tests recorded yet", subtitle: "Tap \"Log New LH Test\" to record your first test result.")
                    .padding(.vertical, 24)
            } else {
                LazyVStack(spacing: 10) {
                    ForEach(viewModel.lhTests.prefix(20)) { entry in
                        LHTestCard(entry: entry, onTap: {
                            selectedTest = entry
                            showingDetailSheet = true
                        }, onDelete: {
                            testToDelete = entry
                            showingDeleteConfirmation = true
                        })
                    }
                }
            }
        }
    }
}

private struct StatItem: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)

            VStack(alignment: .leading, spacing: 2) {
                Text(value)
                    .font(.title3.bold())
                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

struct LHTestDetailView: View {
    let test: LHTestResult
    @Environment(\.dismiss) private var dismiss

    private var resultType: LHTestResultType? { LHTestResultType(rawValue: test.result ?? "") }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    if let data = test.imageData, let image = UIImage(data: data) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 300)
                            .cornerRadius(12)
                            .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
                    }

                    CardContainer {
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                Label(resultType?.displayName ?? "Unknown", systemImage: resultType?.icon ?? "drop")
                                    .font(.headline.weight(.semibold))
                                    .foregroundColor(resultType?.color ?? .primary)

                                Spacer()

                                Text(test.testDate?.formatted(date: .long, time: .omitted) ?? "")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }

                            if let notes = test.notes, !notes.isEmpty {
                                Divider()
                                Text(notes)
                                    .font(.body)
                                    .lineSpacing(6)
                            }
                        }
                    }
                }
                .padding(Theme.screenPadding)
            }
            .background(Color.themeBackground.ignoresSafeArea())
            .navigationTitle("Test Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    LHTestView()
}