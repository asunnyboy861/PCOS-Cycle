import SwiftUI
import Charts

struct SymptomFrequencyChart: View {
    let symptomBreakdown: [(type: SymptomType, count: Int, avgSeverity: Double)]

    var body: some View {
        if symptomBreakdown.isEmpty {
            EmptyChartState(message: "No symptoms recorded")
        } else {
            Chart(Array(symptomBreakdown.prefix(8).enumerated()), id: \.offset) { index, item in
                BarMark(
                    x: .value("Symptom", item.type.shortName),
                    y: .value("Count", item.count)
                )
                .foregroundStyle(item.type.color.gradient)
                .cornerRadius(4)
            }
            .chartXAxis {
                AxisMarks { _ in
                    AxisGridLine()
                    AxisValueLabel()
                        .font(.caption2)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading)
            }
            .frame(height: 200)
        }
    }
}

private struct EmptyChartState: View {
    let message: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "chart.bar.xaxis")
                .font(.largeTitle)
                .foregroundColor(.secondary.opacity(0.5))
            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(height: 200)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    SymptomFrequencyChart(symptomBreakdown: [])
        .padding()
}
