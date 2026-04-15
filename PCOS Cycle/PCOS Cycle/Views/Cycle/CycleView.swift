import SwiftUI
import CoreData

struct CycleView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var viewModel: CycleViewModel
    @State private var showingDeleteConfirmation = false
    @State private var cycleToDelete: CycleEntry?
    @State private var showingQuickSymptomSheet = false

    init() {
        let context = PersistenceController.shared.container.viewContext
        _viewModel = State(initialValue: CycleViewModel(context: context))
    }

    var body: some View {
        NavigationView {
            ScrollView(showsIndicators: false) {
                VStack(spacing: Theme.sectionSpacing) {
                    if let prediction = CycleCalculator.predictNextCycle(from: viewModel.cycles) {
                        PredictionBanner(prediction: prediction)
                            .fadeSlideIn(delay: 0)
                    }

                    if let phase = CycleCalculator.cyclePhase(for: Date(), cycles: viewModel.cycles) {
                        CyclePhaseInfoCard(phase: phase, dayOfCycle: calculateDayOfCycle(phase: phase))
                            .fadeSlideIn(delay: 0.05)
                    }

                    statsSection
                        .fadeSlideIn(delay: 0)

                    calendarSection
                        .fadeSlideIn(delay: 0.1)

                    actionButtonsSection
                        .fadeSlideIn(delay: 0.2)

                    historySection
                        .fadeSlideIn(delay: 0.3)
                }
                .padding(.horizontal, Theme.screenPadding)
            }
            .background(Color.themeBackground.ignoresSafeArea())
            .navigationTitle("Cycle")
            .sheet(isPresented: $viewModel.showingLogSheet, onDismiss: { viewModel.editingCycle = nil }) {
                LogPeriodSheet(viewModel: viewModel)
            }
            .sheet(isPresented: $showingQuickSymptomSheet) {
                QuickSymptomSheet()
            }
            .alert("Delete Period Entry?", isPresented: $showingDeleteConfirmation) {
                Button("Cancel", role: .cancel) {}
                Button("Delete", role: .destructive) {
                    if let entry = cycleToDelete { viewModel.deleteCycle(entry) }
                }
            } message: {
                Text("This will permanently delete this period record.")
            }
        }
    }

    private var statsSection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: 16) {
                Text("Overview")
                    .sectionHeaderStyle()

                HStack(alignment: .top, spacing: 12) {
                    StatCard(title: "Total Cycles", value: "\(viewModel.stats.totalCycles)", icon: "calendar", color: Color.themeTeal)
                    StatCard(title: "Avg Cycle", value: "\(viewModel.stats.averageCycleLength)d", icon: "arrow.clockwise", color: Color.themeOceanBlue)
                    StatCard(title: "Avg Period", value: "\(viewModel.stats.averagePeriodLength)d", icon: "drop.fill", color: Color.themeCoral)
                    StatCard(title: "Days Since Last", value: "\(viewModel.stats.daysSinceLastPeriod)", icon: "clock", color: Color.themeLavender)
                }
            }
        }
    }

    private var calendarSection: some View {
        CardContainer {
            VStack(spacing: 16) {
                HStack {
                    Button(action: { withAnimation(.easeInOut(duration: 0.2)) { viewModel.selectedDate = viewModel.selectedDate.adding(months: -1) } }) {
                        Image(systemName: "chevron.left").font(.body.weight(.semibold)).foregroundColor(Color.themeAccent)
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
                            Image(systemName: "chevron.right").font(.body.weight(.semibold)).foregroundColor(Color.themeAccent)
                        }
                    }
                }

                CalendarGridView(selectedDate: $viewModel.selectedDate, cycles: viewModel.cycles)

                HStack {
                    legendRow

                    Spacer()

                    if let regularity = CycleCalculator.calculateRegularity(from: viewModel.cycles) {
                        HStack(spacing: 4) {
                            Circle()
                                .fill(regularity.color)
                                .frame(width: 8, height: 8)
                            Text(regularity.description)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
        }
    }

    private var legendRow: some View {
        HStack(spacing: 20) {
            LegendItem(color: AnyShapeStyle(Color.themeCoral), label: "Start")
            LegendItem(color: AnyShapeStyle(Color.themeCoral.opacity(0.3)), label: "In Period")
            HStack(spacing: 4) {
                Circle().strokeBorder(Color.themeCoral.opacity(0.5), lineWidth: 1.5).frame(width: 10, height: 10)
                Text("End").font(.caption2).foregroundColor(.secondary)
            }
        }
        .padding(.top, 4)
    }

    private var actionButtonsSection: some View {
        QuickLogFAB(
            hasActivePeriod: viewModel.hasActivePeriod,
            onLogPeriodStart: { viewModel.logPeriodStart() },
            onLogPeriodEnd: { viewModel.logPeriodEnd() },
            onLogSymptom: { showingQuickSymptomSheet = true },
            onManualEntry: { viewModel.showingLogSheet = true }
        )
    }

    private var historySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeaderView(title: "History")

            if viewModel.cycles.isEmpty {
                EmptyStateView(icon: "doc.text", title: "No periods logged yet", subtitle: "Tap \"Log Period Start\" to begin tracking.")
                    .padding(.vertical, 24)
            } else {
                LazyVStack(spacing: 10) {
                    ForEach(viewModel.cycles.prefix(10)) { entry in
                        CycleEntryCard(entry: entry, onTap: {
                            viewModel.editingCycle = entry
                            viewModel.showingLogSheet = true
                        }, onDelete: {
                            cycleToDelete = entry
                            showingDeleteConfirmation = true
                        })
                    }
                }
            }
        }
    }
}

private struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
            Text(value)
                .font(.title2.bold())
                .minimumScaleFactor(0.7)
            Text(title)
                .font(.caption2)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}

private struct LegendItem: View {
    let color: AnyShapeStyle
    let label: String

    var body: some View {
        HStack(spacing: 4) {
            Circle().fill(color).frame(width: 10, height: 10)
            Text(label).font(.caption2).foregroundColor(.secondary)
        }
    }
}

struct QuickSymptomSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: SymptomViewModel

    init() {
        let context = PersistenceController.shared.container.viewContext
        _viewModel = State(initialValue: SymptomViewModel(context: context))
    }

    var body: some View {
        NavigationView {
            ScrollView {
                CardContainer {
                    SymptomGrid(viewModel: viewModel)
                }
                .padding()
            }
            .background(Color.themeBackground.ignoresSafeArea())
            .navigationTitle("Quick Symptom Log")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

extension CycleView {
    private func calculateDayOfCycle(phase: CycleCalculator.CyclePhase) -> Int {
        guard let containingCycle = viewModel.cycles.first(where: { $0.startDate != nil }),
              let startDate = containingCycle.startDate else { return 0 }
        return Calendar.current.dateComponents([.day], from: startDate, to: Date()).day ?? 0
    }
}

#Preview {
    CycleView()
}