import SwiftUI
import CoreData
import os

@Observable
final class CycleViewModel {
    private static let logger = Logger(subsystem: "com.pcos.cycle", category: "CycleVM")

    var cycles: [CycleEntry] = []
    var selectedDate: Date = .now
    var showingLogSheet = false
    var editingCycle: CycleEntry?

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchCycles()
    }

    func fetchCycles() {
        let request: NSFetchRequest<CycleEntry> = CycleEntry.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \CycleEntry.startDate, ascending: false)]

        do {
            cycles = try context.fetch(request)
        } catch {
            Self.logger.error("Failed to fetch cycles: \(error.localizedDescription)")
        }
    }

    func addCycle(startDate: Date, endDate: Date?, notes: String?) {
        let newCycle = CycleEntry(context: context)
        newCycle.id = UUID()
        newCycle.startDate = startDate
        newCycle.endDate = endDate
        newCycle.notes = notes
        newCycle.createdAt = Date()

        if let end = endDate {
            newCycle.cycleLength = Int16(CycleCalculator.calculateCycleLength(from: startDate, to: end))
            newCycle.periodLength = Int16(CycleCalculator.calculatePeriodLength(from: startDate, to: end))
        } else {
            newCycle.periodLength = 1
        }

        PersistenceController.shared.save()
        fetchCycles()
    }

    func updateCycle(_ cycle: CycleEntry, startDate: Date, endDate: Date?, notes: String?) {
        cycle.startDate = startDate
        cycle.endDate = endDate
        cycle.notes = notes

        if let end = endDate {
            cycle.cycleLength = Int16(CycleCalculator.calculateCycleLength(from: startDate, to: end))
            cycle.periodLength = Int16(CycleCalculator.calculatePeriodLength(from: startDate, to: end))
        } else {
            cycle.periodLength = 1
        }

        PersistenceController.shared.save()
        fetchCycles()
    }

    func deleteCycle(_ cycle: CycleEntry) {
        context.delete(cycle)
        PersistenceController.shared.save()
        fetchCycles()
    }

    func logPeriodStart() {
        let today = selectedDate.startOfDay
        let existing = cycles.first(where: { $0.startDate?.startOfDay == today })

        if let existing {
            editingCycle = existing
            showingLogSheet = true
        } else {
            addCycle(startDate: today, endDate: nil, notes: nil)
        }
    }

    func logPeriodEnd() {
        guard let activeCycle = cycles.first(where: { $0.endDate == nil }) else { return }
        updateCycle(activeCycle, startDate: activeCycle.startDate ?? selectedDate, endDate: selectedDate.startOfDay, notes: activeCycle.notes)
    }

    var hasActivePeriod: Bool {
        cycles.contains(where: { $0.endDate == nil })
    }

    var activeCycle: CycleEntry? {
        cycles.first(where: { $0.endDate == nil })
    }

    var latestCompletedCycle: CycleEntry? {
        cycles.filter({ $0.endDate != nil }).first
    }

    var stats: CycleStats {
        let completedCycles = cycles.filter { $0.endDate != nil }
        return CycleStats(
            totalCycles: cycles.count,
            averageCycleLength: CycleCalculator.averageCycleLength(from: completedCycles),
            averagePeriodLength: CycleCalculator.averagePeriodLength(from: completedCycles),
            daysSinceLastPeriod: completedCycles.first.flatMap { CycleCalculator.daysSinceLastPeriod(from: $0.startDate ?? Date()) } ?? 0
        )
    }
}

struct CycleStats {
    let totalCycles: Int
    let averageCycleLength: Int
    let averagePeriodLength: Int
    let daysSinceLastPeriod: Int
}