import SwiftUI

struct PredictionBanner: View {
    let prediction: CyclePrediction

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "calendar.badge.clock")
                .font(.title2)
                .foregroundColor(prediction.confidence.color)

            VStack(alignment: .leading, spacing: 2) {
                Text(predictionText)
                    .font(.subheadline.weight(.medium))

                Text(prediction.confidence.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(prediction.daysUntil)")
                    .font(.title.bold())
                    .foregroundColor(Color.themeAccent)
                Text("days")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding(12)
        .background(prediction.confidence.color.opacity(0.1))
        .cornerRadius(10)
    }

    private var predictionText: String {
        if prediction.daysUntil < 0 {
            return "Period may have started"
        } else if prediction.daysUntil == 0 {
            return "Period expected today"
        } else if prediction.daysUntil <= 5 {
            return "Period expected in \(prediction.daysUntil) days"
        } else {
            return "Next period: \(prediction.predictedStartDate.formatted(date: .abbreviated, time: .omitted))"
        }
    }
}

#Preview {
    PredictionBanner(prediction: CyclePrediction(
        predictedStartDate: Date().adding(days: 5),
        confidence: .high,
        daysUntil: 5,
        basedOnCycles: 4
    ))
    .padding()
}
