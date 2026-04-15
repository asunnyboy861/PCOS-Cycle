import Foundation
import SwiftUI

final class CycleCalculator {

    static func calculateCycleLength(from startDate: Date, to endDate: Date) -> Int {
        Calendar.current.dateComponents([.day], from: startDate.startOfDay, to: endDate.startOfDay).day ?? 0
    }

    static func calculatePeriodLength(from startDate: Date, to endDate: Date) -> Int {
        Calendar.current.dateComponents([.day], from: startDate.startOfDay, to: endDate.startOfDay).day ?? 0
    }

    static func daysSinceLastPeriod(from lastStartDate: Date, toDate date: Date = Date()) -> Int {
        Calendar.current.dateComponents([.day], from: lastStartDate.startOfDay, to: date.startOfDay).day ?? 0
    }

    static func averageCycleLength(from cycles: [CycleEntry]) -> Int {
        guard cycles.count >= 2 else { return 28 }
        let sortedCycles = cycles.sorted { ($0.startDate ?? Date()) < ($1.startDate ?? Date()) }
        var totalDays = 0
        var count = 0

        for i in 1..<sortedCycles.count {
            if let currentStart = sortedCycles[i].startDate,
               let prevEnd = sortedCycles[i - 1].endDate {
                let diff = calculateCycleLength(from: prevEnd, to: currentStart)
                totalDays += diff
                count += 1
            }
        }

        return count > 0 ? totalDays / count : 28
    }

    static func averagePeriodLength(from cycles: [CycleEntry]) -> Int {
        guard !cycles.isEmpty else { return 5 }
        let validLengths = cycles.compactMap { cycle -> Int? in
            guard let start = cycle.startDate, let end = cycle.endDate else { return nil }
            return calculatePeriodLength(from: start, to: end)
        }
        let sum = validLengths.reduce(0, +)
        return validLengths.isEmpty ? 5 : sum / validLengths.count
    }

    static func generateMonthDates(for baseDate: Date) -> [Date] {
        let calendar = Calendar.current
        let range = calendar.range(of: .day, in: .month, for: baseDate)!
        return range.compactMap { day -> Date? in
            calendar.date(bySetting: .day, value: day, of: baseDate)
        }
    }

    static func isDateInPeriod(_ date: Date, cycles: [CycleEntry]) -> Bool {
        let targetDay = date.startOfDay
        for cycle in cycles {
            guard let start = cycle.startDate?.startOfDay,
                  let end = cycle.endDate?.startOfDay else { continue }
            if targetDay >= start && targetDay <= end {
                return true
            }
        }
        return false
    }

    static func isDatePeriodStart(_ date: Date, cycles: [CycleEntry]) -> Bool {
        let targetDay = date.startOfDay
        for cycle in cycles {
            if let start = cycle.startDate?.startOfDay, start == targetDay {
                return true
            }
        }
        return false
    }

    static func isDatePeriodEnd(_ date: Date, cycles: [CycleEntry]) -> Bool {
        let targetDay = date.startOfDay
        for cycle in cycles {
            if let end = cycle.endDate?.startOfDay, end == targetDay {
                return true
            }
        }
        return false
    }

    static func periodStatus(for date: Date, cycles: [CycleEntry]) -> PeriodStatus? {
        let day = date.startOfDay
        for cycle in cycles {
            guard let start = cycle.startDate?.startOfDay else { continue }
            if day == start { return .periodStart(cycle) }
            if let end = cycle.endDate?.startOfDay {
                if day == end { return .periodEnd(cycle) }
                if day > start && day < end { return .inPeriod(cycle) }
            }
        }
        return nil
    }
}

enum PeriodStatus: Equatable {
    case periodStart(CycleEntry)
    case periodEnd(CycleEntry)
    case inPeriod(CycleEntry)

    var entry: CycleEntry {
        switch self {
        case .periodStart(let e), .periodEnd(let e), .inPeriod(let e): return e
        }
    }
}

extension CycleCalculator {

    static func predictNextCycle(from cycles: [CycleEntry]) -> CyclePrediction? {
        let completeCycles = cycles
            .filter { $0.endDate != nil }
            .sorted { ($0.startDate ?? .distantPast) > ($1.startDate ?? .distantPast) }

        guard completeCycles.count >= 2,
              let lastStartDate = completeCycles.first?.startDate else {
            return nil
        }

        let avgLength = averageCycleLength(from: Array(completeCycles.prefix(6)))
        let lengths = completeCycles.prefix(6).compactMap { Int($0.cycleLength) }
        let stdDev = standardDeviation(of: lengths)

        let predictedDate = Calendar.current.date(
            byAdding: .day,
            value: avgLength,
            to: lastStartDate
        ) ?? lastStartDate

        let daysUntil = Calendar.current.dateComponents(
            [.day],
            from: Date().startOfDay,
            to: predictedDate.startOfDay
        ).day ?? 0

        let confidence: CyclePrediction.PredictionConfidence
        if stdDev <= 3 {
            confidence = .high
        } else if stdDev <= 7 {
            confidence = .medium
        } else {
            confidence = .low
        }

        return CyclePrediction(
            predictedStartDate: predictedDate,
            confidence: confidence,
            daysUntil: daysUntil,
            basedOnCycles: min(completeCycles.count, 6)
        )
    }

    enum CycleRegularity {
        case regular
        case somewhatRegular
        case irregular

        var description: String {
            switch self {
            case .regular: return "Regular cycles"
            case .somewhatRegular: return "Somewhat regular"
            case .irregular: return "Irregular cycles"
            }
        }

        var color: Color {
            switch self {
            case .regular: return Color.successGreen
            case .somewhatRegular: return Color.warningYellow
            case .irregular: return Color.errorRed
            }
        }
    }

    static func calculateRegularity(from cycles: [CycleEntry]) -> CycleRegularity? {
        let completeCycles = cycles.filter { $0.endDate != nil }
        guard completeCycles.count >= 3 else { return nil }

        let lengths = completeCycles.prefix(6).compactMap { Int($0.cycleLength) }
        let stdDev = standardDeviation(of: lengths)

        if stdDev <= 3 {
            return .regular
        } else if stdDev <= 7 {
            return .somewhatRegular
        } else {
            return .irregular
        }
    }

    enum CyclePhase {
        case menstrual
        case follicular
        case ovulation
        case luteal

        var displayName: String {
            switch self {
            case .menstrual: return "Menstrual Phase"
            case .follicular: return "Follicular Phase"
            case .ovulation: return "Ovulation Phase"
            case .luteal: return "Luteal Phase"
            }
        }

        var shortName: String {
            switch self {
            case .menstrual: return "Period"
            case .follicular: return "Follicular"
            case .ovulation: return "Ovulation"
            case .luteal: return "Luteal"
            }
        }

        var color: Color {
            switch self {
            case .menstrual: return Color.themeCoral
            case .follicular: return Color.themeSageGreen
            case .ovulation: return Color.themeTeal
            case .luteal: return Color.themeLavender
            }
        }

        var icon: String {
            switch self {
            case .menstrual: return "drop.fill"
            case .follicular: return "leaf.fill"
            case .ovulation: return "sparkles"
            case .luteal: return "moon.fill"
            }
        }
    }

    static func cyclePhase(for date: Date, cycles: [CycleEntry]) -> CyclePhase? {
        guard let containingCycle = cycles.first(where: { cycle in
            guard let start = cycle.startDate else { return false }
            if let end = cycle.endDate {
                return date >= start && date <= end
            }
            return date >= start
        }), let startDate = containingCycle.startDate else {
            return nil
        }

        let dayOfCycle = Calendar.current.dateComponents([.day], from: startDate, to: date).day ?? 0

        if dayOfCycle <= 5 {
            return .menstrual
        } else if dayOfCycle <= 13 {
            return .follicular
        } else if dayOfCycle <= 16 {
            return .ovulation
        } else {
            return .luteal
        }
    }

    private static func standardDeviation(of values: [Int]) -> Double {
        guard !values.isEmpty else { return 0 }
        let mean = Double(values.reduce(0, +)) / Double(values.count)
        let variance = values.reduce(0.0) { $0 + pow(Double($1) - mean, 2) } / Double(values.count)
        return sqrt(variance)
    }
}