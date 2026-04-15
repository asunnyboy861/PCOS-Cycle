import Foundation
import CoreData
import UIKit

final class DataExporter {

    enum ExportError: Error {
        case noData
        case encodingFailed
    }

    private static let isoFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withFullDate]
        return formatter
    }()

    static func exportCyclesToCSV(cycles: [CycleEntry]) -> String {
        var csv = "Start Date,End Date,Cycle Length,Period Length,Notes\n"

        for cycle in cycles {
            let startDate = cycle.startDate.map { isoFormatter.string(from: $0) } ?? ""
            let endDate = cycle.endDate.map { isoFormatter.string(from: $0) } ?? ""
            let cycleLength = "\(cycle.cycleLength)"
            let periodLength = "\(cycle.periodLength)"
            let notes = escapeCSV(cycle.notes ?? "")

            csv += "\(startDate),\(endDate),\(cycleLength),\(periodLength),\(notes)\n"
        }

        return csv
    }

    static func exportSymptomsToCSV(symptoms: [Symptom]) -> String {
        var csv = "Date,Type,Severity,Notes\n"

        for symptom in symptoms {
            let date = symptom.date.map { isoFormatter.string(from: $0) } ?? ""
            let type = symptom.type ?? ""
            let severity = "\(symptom.severity)"
            let notes = escapeCSV(symptom.notes ?? "")

            csv += "\(date),\(type),\(severity),\(notes)\n"
        }

        return csv
    }

    static func exportLHTestsToCSV(tests: [LHTestResult]) -> String {
        var csv = "Date,Result,Notes\n"

        for test in tests {
            let date = test.testDate.map { isoFormatter.string(from: $0) } ?? ""
            let result = test.result ?? ""
            let notes = escapeCSV(test.notes ?? "")

            csv += "\(date),\(result),\(notes)\n"
        }

        return csv
    }

    private static func escapeCSV(_ string: String) -> String {
        if string.contains(",") || string.contains("\"") || string.contains("\n") {
            return "\"\(string.replacingOccurrences(of: "\"", with: "\"\""))\""
        }
        return string
    }

    static func shareCSV(content: String, filename: String) {
        let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent("\(filename).csv")

        do {
            try content.write(to: tempURL, atomically: true, encoding: .utf8)
            let activityVC = UIActivityViewController(activityItems: [tempURL], applicationActivities: nil)

            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first,
               let rootVC = window.rootViewController {
                rootVC.present(activityVC, animated: true)
            }
        } catch {
            print("Failed to export CSV: \(error)")
        }
    }
}
