import SwiftUI

struct CyclePrediction {
    let predictedStartDate: Date
    let confidence: PredictionConfidence
    let daysUntil: Int
    let basedOnCycles: Int

    enum PredictionConfidence {
        case high
        case medium
        case low

        var description: String {
            switch self {
            case .high: return "Based on regular cycles"
            case .medium: return "Based on some variation"
            case .low: return "Cycles are irregular"
            }
        }

        var color: Color {
            switch self {
            case .high: return Color.successGreen
            case .medium: return Color.warningYellow
            case .low: return Color.errorRed
            }
        }
    }
}
