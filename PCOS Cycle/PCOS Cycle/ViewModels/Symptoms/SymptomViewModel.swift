import SwiftUI
import CoreData
import os

@Observable
final class SymptomViewModel {
    private static let logger = Logger(subsystem: "com.pcos.cycle", category: "SymptomVM")

    var symptoms: [Symptom] = []
    var cycles: [CycleEntry] = []
    var selectedDate: Date = .now
    var showingLogSheet = false

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchSymptoms()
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

    func fetchSymptoms() {
        let request: NSFetchRequest<Symptom> = Symptom.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Symptom.date, ascending: false)]

        do {
            symptoms = try context.fetch(request)
        } catch {
            Self.logger.error("Failed to fetch symptoms: \(error.localizedDescription)")
        }
    }

    func addSymptom(type: SymptomType, severity: Int16, date: Date, notes: String?) {
        let newSymptom = Symptom(context: context)
        newSymptom.id = UUID()
        newSymptom.type = type.rawValue
        newSymptom.severity = severity
        newSymptom.date = date
        newSymptom.notes = notes

        PersistenceController.shared.save()
        fetchSymptoms()
    }

    func updateSymptom(_ symptom: Symptom, type: SymptomType, severity: Int16, date: Date, notes: String?) {
        symptom.type = type.rawValue
        symptom.severity = severity
        symptom.date = date
        symptom.notes = notes

        PersistenceController.shared.save()
        fetchSymptoms()
    }

    func deleteSymptom(_ symptom: Symptom) {
        context.delete(symptom)
        PersistenceController.shared.save()
        fetchSymptoms()
    }

    func symptomsForDate(_ date: Date) -> [Symptom] {
        let targetDay = date.startOfDay
        return symptoms.filter { $0.date?.startOfDay == targetDay }
    }

    func symptomsForType(_ type: SymptomType) -> [Symptom] {
        symptoms.filter { $0.type == type.rawValue }
    }

    func latestSeverity(for type: SymptomType) -> Int? {
        symptomsForType(type).first.map { Int($0.severity) }
    }
}