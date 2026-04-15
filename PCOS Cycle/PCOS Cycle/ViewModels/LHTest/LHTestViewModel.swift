import SwiftUI
import CoreData
import PhotosUI
import os

@Observable
final class LHTestViewModel {
    private static let logger = Logger(subsystem: "com.pcos.cycle", category: "LHTestVM")

    var lhTests: [LHTestResult] = []
    var selectedDate: Date = .now
    var showingLogSheet = false

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchLHTests()
    }

    func fetchLHTests() {
        let request: NSFetchRequest<LHTestResult> = LHTestResult.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \LHTestResult.testDate, ascending: false)]

        do {
            lhTests = try context.fetch(request)
        } catch {
            Self.logger.error("Failed to fetch LH tests: \(error.localizedDescription)")
        }
    }

    func addLHTest(result: LHTestResultType, testDate: Date, imageData: Data?, notes: String?) {
        let newTest = LHTestResult(context: context)
        newTest.id = UUID()
        newTest.result = result.rawValue
        newTest.testDate = testDate
        if let data = imageData { newTest.imageData = data }
        newTest.notes = notes

        PersistenceController.shared.save()
        fetchLHTests()
    }

    func updateLHTest(_ test: LHTestResult, result: LHTestResultType, testDate: Date, imageData: Data?, notes: String?) {
        test.result = result.rawValue
        test.testDate = testDate
        test.imageData = imageData
        test.notes = notes

        PersistenceController.shared.save()
        fetchLHTests()
    }

    func deleteLHTest(_ test: LHTestResult) {
        context.delete(test)
        PersistenceController.shared.save()
        fetchLHTests()
    }

    func lhTestsForDate(_ date: Date) -> [LHTestResult] {
        let targetDay = date.startOfDay
        return lhTests.filter { $0.testDate?.startOfDay == targetDay }
    }

    var recentPositiveCount: Int {
        lhTests.filter { $0.result == "strongPositive" || $0.result == "weakPositive" }.count
    }

    var totalTests: Int { lhTests.count }
}