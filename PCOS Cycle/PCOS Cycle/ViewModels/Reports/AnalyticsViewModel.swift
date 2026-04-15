import SwiftUI
import CoreData
import os

@Observable
final class AnalyticsViewModel {
    private static let logger = Logger(subsystem: "com.pcos.cycle", category: "AnalyticsVM")

    var cycles: [CycleEntry] = []
    var symptoms: [Symptom] = []
    var lhTests: [LHTestResult] = []

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchAllData()
    }

    func fetchAllData() {
        let cycleRequest: NSFetchRequest<CycleEntry> = CycleEntry.fetchRequest()
        cycleRequest.sortDescriptors = [NSSortDescriptor(keyPath: \CycleEntry.startDate, ascending: false)]

        let symptomRequest: NSFetchRequest<Symptom> = Symptom.fetchRequest()
        symptomRequest.sortDescriptors = [NSSortDescriptor(keyPath: \Symptom.date, ascending: false)]

        let lhRequest: NSFetchRequest<LHTestResult> = LHTestResult.fetchRequest()
        lhRequest.sortDescriptors = [NSSortDescriptor(keyPath: \LHTestResult.testDate, ascending: false)]

        do {
            cycles = try context.fetch(cycleRequest)
            symptoms = try context.fetch(symptomRequest)
            lhTests = try context.fetch(lhRequest)
        } catch {
            Self.logger.error("Failed to fetch analytics data: \(error.localizedDescription)")
        }
    }

    var totalCyclesLogged: Int { cycles.count }
    var totalSymptomsLogged: Int { symptoms.count }
    var totalLHTestsLogged: Int { lhTests.count }

    var averageCycleLength: Int { CycleCalculator.averageCycleLength(from: cycles) }
    var averagePeriodLength: Int { CycleCalculator.averagePeriodLength(from: cycles) }

    var symptomBreakdown: [(type: SymptomType, count: Int, avgSeverity: Double)] {
        SymptomType.allCases.map { type in
            let filtered = symptoms.filter { $0.type == type.rawValue }
            let count = filtered.count
            let avgSeverity = filtered.isEmpty ? 0 : Double(filtered.reduce(0) { $0 + $1.severity }) / Double(count)
            return (type: type, count: count, avgSeverity: avgSeverity)
        }.filter { $0.count > 0 }.sorted { $0.count > $1.count }
    }

    var lhTestBreakdown: [(type: LHTestResultType, count: Int)] {
        LHTestResultType.allCases.map { type in
            (type: type, count: lhTests.filter { $0.result == type.rawValue }.count)
        }.filter { $0.count > 0 }
    }

    var mostFrequentSymptom: (type: SymptomType, count: Int, avgSeverity: Double)? {
        symptomBreakdown.first
    }

    var reportData: ReportData {
        ReportData(
            generatedDate: Date(),
            totalCycles: totalCyclesLogged,
            averageCycleLength: averageCycleLength,
            averagePeriodLength: averagePeriodLength,
            totalSymptoms: totalSymptomsLogged,
            symptomBreakdown: symptomBreakdown,
            totalLHTests: totalLHTestsLogged,
            lhTestBreakdown: lhTestBreakdown,
            cycles: cycles,
            cycleHistory: Array(cycles.prefix(10)),
            recentSymptoms: Array(symptoms.prefix(20)),
            recentLHTests: Array(lhTests.prefix(10)),
            lhTests: lhTests
        )
    }
}

struct ReportData {
    let generatedDate: Date
    let totalCycles: Int
    let averageCycleLength: Int
    let averagePeriodLength: Int
    let totalSymptoms: Int
    let symptomBreakdown: [(type: SymptomType, count: Int, avgSeverity: Double)]
    let totalLHTests: Int
    let lhTestBreakdown: [(type: LHTestResultType, count: Int)]
    let cycles: [CycleEntry]
    let cycleHistory: [CycleEntry]
    let recentSymptoms: [Symptom]
    let recentLHTests: [LHTestResult]
    let lhTests: [LHTestResult]
}